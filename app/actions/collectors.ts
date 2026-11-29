"use server";

import { revalidatePath } from "next/cache";
import { redirect } from "next/navigation";
import {
  clearImpersonatorSession,
  getImpersonatorSession,
  setImpersonatorSession,
} from "@/lib/auth/impersonation";
import { getCurrentProfile } from "@/lib/auth/get-current-profile";
import type { AppRoleCode } from "@/lib/auth/profile";
import { COLLECTION_DAYS, type CollectionDay } from "@/lib/lending/types";
import { createAdminClient } from "@/lib/supabase/admin";
import { createClient } from "@/lib/supabase/server";

const LENDING_WRITE_ROLES = new Set<AppRoleCode>(["super_admin", "admin", "manager"]);

export type CollectorActionResult = {
  error: string | null;
  success?: string | null;
};

export type SaveCollectorInput = {
  collectorId: string;
  fullName: string;
  mobile: string;
  email: string;
  area: string;
  collectionDay: CollectionDay | "";
  isActive: boolean;
  /** Super Admin only: temporary login email for collector portal access. */
  loginEmail?: string;
  /** Super Admin only: temporary password for collector portal access. */
  loginPassword?: string;
};

export type CreateCollectorInput = {
  fullName: string;
  mobile: string;
  email: string;
  area: string;
  collectionDay: CollectionDay | "";
  isActive: boolean;
};

async function assertCanManageCollectors() {
  const profile = await getCurrentProfile();
  if (!profile.isActive || !profile.roleCode || !LENDING_WRITE_ROLES.has(profile.roleCode)) {
    return { ok: false as const, error: "You do not have permission to edit collectors." };
  }
  return { ok: true as const, profile };
}

function parseCollectionDay(raw: string) {
  const value = String(raw ?? "").trim();
  if (!value) return { ok: true as const, value: null };
  if (!COLLECTION_DAYS.includes(value as CollectionDay)) {
    return { ok: false as const, error: "Invalid collection day." };
  }
  return { ok: true as const, value };
}

function splitFullName(fullName: string) {
  const nameParts = fullName.split(/\s+/).filter(Boolean);
  return {
    firstName: nameParts[0] ?? fullName,
    lastName: nameParts.length > 1 ? nameParts.slice(1).join(" ") : null,
  };
}

async function nextCollectorNo(
  supabase: Awaited<ReturnType<typeof createClient>>,
) {
  const { data, error } = await supabase
    .from("collectors")
    .select("collector_no")
    .like("collector_no", "COL-%")
    .order("collector_no", { ascending: false })
    .limit(50);

  if (error) throw new Error(error.message);

  let max = 0;
  for (const row of data ?? []) {
    const match = /^COL-(\d+)$/i.exec(row.collector_no ?? "");
    if (!match) continue;
    max = Math.max(max, Number(match[1]));
  }

  return `COL-${String(max + 1).padStart(4, "0")}`;
}

function revalidateCollectorPaths() {
  revalidatePath("/collectors");
  revalidatePath("/collections");
  revalidatePath("/loans");
  revalidatePath("/borrowers");
  revalidatePath("/new-renewal");
}

export async function createCollector(
  input: CreateCollectorInput,
): Promise<CollectorActionResult & { collectorNo?: string }> {
  const auth = await assertCanManageCollectors();
  if (!auth.ok) return { error: auth.error };

  const fullName = String(input.fullName ?? "").trim();
  if (!fullName) return { error: "Full name is required." };

  const mobile = String(input.mobile ?? "").trim();
  const email = String(input.email ?? "").trim();
  const area = String(input.area ?? "").trim();
  const day = parseCollectionDay(String(input.collectionDay ?? ""));
  if (!day.ok) return { error: day.error };

  const { firstName, lastName } = splitFullName(fullName);
  const supabase = await createClient();

  for (let attempt = 0; attempt < 5; attempt += 1) {
    const collectorNo = await nextCollectorNo(supabase);
    const { error } = await supabase.from("collectors").insert({
      collector_no: collectorNo,
      full_name: fullName,
      first_name: firstName,
      last_name: lastName,
      phone: mobile || null,
      email: email || null,
      area: area || null,
      collection_day: day.value,
      is_active: Boolean(input.isActive),
    });

    if (!error) {
      revalidateCollectorPaths();
      return {
        error: null,
        success: `Collector ${fullName} created.`,
        collectorNo,
      };
    }

    if (!error.message.toLowerCase().includes("duplicate")) {
      return { error: error.message };
    }
  }

  return { error: "Could not allocate a collector number. Please try again." };
}

async function provisionCollectorLogin(input: {
  collectorId: string;
  fullName: string;
  mobile: string;
  loginEmail: string;
  loginPassword: string;
  existingProfileId: string | null;
}): Promise<CollectorActionResult> {
  const loginEmail = input.loginEmail.trim().toLowerCase();
  const loginPassword = input.loginPassword;
  if (!loginEmail) return { error: "Login email is required to set credentials." };
  if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(loginEmail)) {
    return { error: "Login email is invalid." };
  }
  if (!loginPassword || loginPassword.length < 8) {
    return { error: "Login password must be at least 8 characters." };
  }

  let admin;
  try {
    admin = createAdminClient();
  } catch (error) {
    return {
      error:
        error instanceof Error
          ? error.message
          : "Admin credentials service is not configured.",
    };
  }

  const { firstName, lastName } = splitFullName(input.fullName);
  const { data: collectorRole, error: roleError } = await admin
    .from("roles")
    .select("id")
    .eq("code", "collector")
    .maybeSingle();

  if (roleError) return { error: roleError.message };
  if (!collectorRole?.id) return { error: "Collector role is missing in the database." };

  let profileId = input.existingProfileId;

  if (profileId) {
    const { error: updateAuthError } = await admin.auth.admin.updateUserById(profileId, {
      email: loginEmail,
      password: loginPassword,
      email_confirm: true,
      user_metadata: {
        first_name: firstName,
        last_name: lastName,
        full_name: input.fullName,
        phone: input.mobile || null,
      },
    });
    if (updateAuthError) return { error: updateAuthError.message };
  } else {
    const { data: created, error: createAuthError } = await admin.auth.admin.createUser({
      email: loginEmail,
      password: loginPassword,
      email_confirm: true,
      user_metadata: {
        first_name: firstName,
        last_name: lastName,
        full_name: input.fullName,
        phone: input.mobile || null,
      },
    });
    if (createAuthError) return { error: createAuthError.message };
    if (!created.user?.id) return { error: "Could not create collector login user." };
    profileId = created.user.id;
  }

  const { error: profileError } = await admin
    .from("profiles")
    .update({
      first_name: firstName,
      last_name: lastName,
      full_name: input.fullName,
      phone: input.mobile || null,
      role_id: collectorRole.id,
      is_active: true,
    })
    .eq("id", profileId);

  if (profileError) return { error: profileError.message };

  const { error: linkError } = await admin
    .from("collectors")
    .update({
      profile_id: profileId,
      email: loginEmail,
    })
    .eq("id", input.collectorId);

  if (linkError) return { error: linkError.message };

  return { error: null, success: "Collector login credentials saved." };
}

export async function saveCollector(input: SaveCollectorInput): Promise<CollectorActionResult> {
  const auth = await assertCanManageCollectors();
  if (!auth.ok) return { error: auth.error };

  const collectorId = String(input.collectorId ?? "").trim();
  if (!collectorId) return { error: "Collector id is required." };

  const fullName = String(input.fullName ?? "").trim();
  if (!fullName) return { error: "Full name is required." };

  const mobile = String(input.mobile ?? "").trim();
  const email = String(input.email ?? "").trim();
  const area = String(input.area ?? "").trim();
  const day = parseCollectionDay(String(input.collectionDay ?? ""));
  if (!day.ok) return { error: day.error };

  const loginEmail = String(input.loginEmail ?? "").trim();
  const loginPassword = String(input.loginPassword ?? "");
  const wantsLogin = Boolean(loginEmail || loginPassword);

  if (wantsLogin) {
    if (auth.profile.roleCode !== "super_admin") {
      return { error: "Only a Super Admin can set collector login credentials." };
    }
    if (!loginEmail || !loginPassword) {
      return {
        error: "Both temporary login email and password are required to set credentials.",
      };
    }
  }

  const { firstName, lastName } = splitFullName(fullName);

  const supabase = await createClient();
  const { data: existing, error: loadError } = await supabase
    .from("collectors")
    .select("id, profile_id")
    .eq("id", collectorId)
    .maybeSingle();

  if (loadError) return { error: loadError.message };
  if (!existing) return { error: "Collector not found." };

  const { error } = await supabase
    .from("collectors")
    .update({
      full_name: fullName,
      first_name: firstName,
      last_name: lastName,
      phone: mobile || null,
      email: email || null,
      area: area || null,
      collection_day: day.value,
      is_active: Boolean(input.isActive),
    })
    .eq("id", collectorId);

  if (error) return { error: error.message };

  if (wantsLogin) {
    const loginResult = await provisionCollectorLogin({
      collectorId,
      fullName,
      mobile,
      loginEmail,
      loginPassword,
      existingProfileId: existing.profile_id ?? null,
    });
    if (loginResult.error) return loginResult;
  }

  revalidateCollectorPaths();
  return {
    error: null,
    success: wantsLogin
      ? "Collector updated and login credentials saved."
      : "Collector updated.",
  };
}

export async function loginAsCollector(
  collectorId: string,
): Promise<CollectorActionResult> {
  const profile = await getCurrentProfile();
  if (!profile.isActive || profile.roleCode !== "super_admin") {
    return { error: "Only a Super Admin can login as a collector." };
  }

  const id = String(collectorId ?? "").trim();
  if (!id) return { error: "Collector id is required." };

  const supabase = await createClient();
  const { data: collector, error: collectorError } = await supabase
    .from("collectors")
    .select("id, full_name, profile_id")
    .eq("id", id)
    .maybeSingle();

  if (collectorError) return { error: collectorError.message };
  if (!collector) return { error: "Collector not found." };
  if (!collector.profile_id) {
    return {
      error: "This collector has no login yet. Set temporary credentials first.",
    };
  }

  let admin;
  try {
    admin = createAdminClient();
  } catch (error) {
    return {
      error:
        error instanceof Error
          ? error.message
          : "Admin credentials service is not configured.",
    };
  }

  const { data: authUser, error: userError } = await admin.auth.admin.getUserById(
    collector.profile_id,
  );
  if (userError) return { error: userError.message };
  const email = authUser.user?.email;
  if (!email) return { error: "Collector login email is missing." };

  const { data: currentSessionData } = await supabase.auth.getSession();
  const currentSession = currentSessionData.session;
  if (!currentSession?.access_token || !currentSession.refresh_token) {
    return { error: "Your admin session expired. Sign in again." };
  }

  await setImpersonatorSession({
    access_token: currentSession.access_token,
    refresh_token: currentSession.refresh_token,
    adminName: profile.fullName,
    adminEmail: profile.email,
  });

  const { data: linkData, error: linkError } = await admin.auth.admin.generateLink({
    type: "magiclink",
    email,
  });
  if (linkError) {
    await clearImpersonatorSession();
    return { error: linkError.message };
  }

  const tokenHash = linkData.properties?.hashed_token;
  if (!tokenHash) {
    await clearImpersonatorSession();
    return { error: "Could not create collector login session." };
  }

  await supabase.auth.signOut({ scope: "local" });
  const { error: verifyError } = await supabase.auth.verifyOtp({
    type: "magiclink",
    token_hash: tokenHash,
  });

  if (verifyError) {
    // Best-effort restore admin session if collector login fails.
    await supabase.auth.setSession({
      access_token: currentSession.access_token,
      refresh_token: currentSession.refresh_token,
    });
    await clearImpersonatorSession();
    return { error: verifyError.message };
  }

  redirect("/collections");
}

export async function exitCollectorImpersonation(): Promise<CollectorActionResult> {
  const saved = await getImpersonatorSession();
  if (!saved) {
    return { error: "No admin session to restore." };
  }

  const supabase = await createClient();
  await supabase.auth.signOut({ scope: "local" });
  const { error } = await supabase.auth.setSession({
    access_token: saved.access_token,
    refresh_token: saved.refresh_token,
  });
  await clearImpersonatorSession();

  if (error) {
    return { error: "Could not restore your admin session. Please sign in again." };
  }

  redirect("/collectors");
}
