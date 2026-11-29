"use server";

import { revalidatePath } from "next/cache";
import { getCurrentProfile } from "@/lib/auth/get-current-profile";
import type { AppRoleCode } from "@/lib/auth/profile";
import { COLLECTION_DAYS, type CollectionDay } from "@/lib/lending/types";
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

  const { firstName, lastName } = splitFullName(fullName);

  const supabase = await createClient();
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

  revalidateCollectorPaths();
  return { error: null, success: "Collector updated." };
}
