import "server-only";
import { redirect } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import {
  ADMIN_ROLES,
  homePathForRole,
  type AppRoleCode,
  type CurrentProfile,
} from "@/lib/auth/profile";

export type { AppRoleCode, CurrentProfile } from "@/lib/auth/profile";
export { firstNameFromProfile, homePathForRole, roleLabel } from "@/lib/auth/profile";

export async function getCurrentProfile(): Promise<CurrentProfile> {
  "use cache: private";

  const supabase = await createClient();
  const { data: claimsData, error: claimsError } = await supabase.auth.getClaims();
  const userId = claimsData?.claims?.sub;

  if (claimsError || !userId || typeof userId !== "string") {
    redirect("/login");
  }

  const email =
    typeof claimsData?.claims?.email === "string" ? claimsData.claims.email : null;

  const { data: profile, error } = await supabase
    .from("profiles")
    .select(
      "id, first_name, last_name, full_name, phone, avatar_url, is_active, roles(code, name)",
    )
    .eq("id", userId)
    .maybeSingle();

  if (error || !profile) {
    redirect("/login");
  }

  const roleRelation = profile.roles as
    | { code: string; name: string }
    | { code: string; name: string }[]
    | null;

  const role = Array.isArray(roleRelation) ? roleRelation[0] : roleRelation;
  const roleCode = (role?.code as AppRoleCode | undefined) ?? null;

  const fullName =
    profile.full_name?.trim() ||
    [profile.first_name, profile.last_name].filter(Boolean).join(" ").trim() ||
    email ||
    "User";

  return {
    id: profile.id,
    email,
    firstName: profile.first_name,
    lastName: profile.last_name,
    fullName,
    phone: profile.phone,
    avatarUrl: profile.avatar_url,
    roleCode,
    roleName: role?.name ?? null,
    isActive: Boolean(profile.is_active),
  };
}

export async function requireAdminProfile() {
  const profile = await getCurrentProfile();
  if (!profile.isActive) redirect("/login");
  // Collectors may land on admin routes after login; send them home instead of
  // bouncing through /login?error=unauthorized (which the proxy sends back here).
  if (profile.roleCode === "collector") {
    redirect(homePathForRole("collector"));
  }
  if (!profile.roleCode || !ADMIN_ROLES.has(profile.roleCode)) {
    redirect("/login?error=unauthorized");
  }
  return profile;
}

/** Admin shell access, plus collectors (e.g. after Super Admin “Login as Collector”). */
export async function requireAppProfile() {
  const profile = await getCurrentProfile();
  if (!profile.isActive) redirect("/login");
  const allowed =
    Boolean(profile.roleCode) &&
    (ADMIN_ROLES.has(profile.roleCode!) || profile.roleCode === "collector");
  if (!allowed) {
    redirect("/login?error=unauthorized");
  }
  return profile;
}
