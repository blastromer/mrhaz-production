"use server";

import { revalidatePath, updateTag } from "next/cache";
import { getCurrentProfile } from "@/lib/auth/get-current-profile";
import { ADMIN_ROLES, type AppRoleCode } from "@/lib/auth/profile";
import { BORROWERS_CACHE_TAG } from "@/lib/lending/queries";
import { createAdminClient } from "@/lib/supabase/admin";
import { createClient } from "@/lib/supabase/server";

const BORROWER_WRITE_ROLES = new Set<AppRoleCode>([
  "super_admin",
  "admin",
  "manager",
  "collector",
]);

const APPROVER_ROLES = new Set<AppRoleCode>([...ADMIN_ROLES, "manager"]);

export type BorrowerActionResult = {
  error: string | null;
  success?: string | null;
  borrowerId?: string;
  accountNo?: string;
  pendingApproval?: boolean;
};

export type CreateBorrowerInput = {
  firstName: string;
  middleName?: string;
  lastName: string;
  phone?: string;
  address?: string;
  area?: string;
  collectorId: string;
};

async function assertCanCreateBorrower() {
  const profile = await getCurrentProfile();
  if (!profile.isActive || !profile.roleCode || !BORROWER_WRITE_ROLES.has(profile.roleCode)) {
    return { ok: false as const, error: "You do not have permission to create borrowers." };
  }
  return { ok: true as const, profile };
}

async function assertCanApproveBorrower() {
  const profile = await getCurrentProfile();
  if (!profile.isActive || !profile.roleCode || !APPROVER_ROLES.has(profile.roleCode)) {
    return { ok: false as const, error: "Only an admin can approve borrower accounts." };
  }
  return { ok: true as const, profile };
}

async function nextAccountNo(
  supabase: Awaited<ReturnType<typeof createClient>>,
) {
  const { data, error } = await supabase
    .from("borrowers")
    .select("account_no")
    .like("account_no", "BR-%")
    .order("account_no", { ascending: false })
    .limit(50);

  if (error) throw new Error(error.message);

  let max = 0;
  for (const row of data ?? []) {
    const match = /^BR-(\d+)$/i.exec(row.account_no ?? "");
    if (!match) continue;
    max = Math.max(max, Number(match[1]));
  }

  return `BR-${String(max + 1).padStart(4, "0")}`;
}

function revalidateBorrowerPaths(borrowerId?: string) {
  updateTag(BORROWERS_CACHE_TAG);
  revalidatePath("/new-renewal");
  revalidatePath("/borrowers");
  revalidatePath("/accounts");
  revalidatePath("/collections");
  if (borrowerId) {
    revalidatePath(`/accounts/${borrowerId}`);
    revalidatePath(`/accounts/${borrowerId}/edit`);
  }
}

export async function createBorrower(
  input: CreateBorrowerInput,
): Promise<BorrowerActionResult> {
  const auth = await assertCanCreateBorrower();
  if (!auth.ok) return { error: auth.error };

  const firstName = String(input.firstName ?? "").trim();
  const middleName = String(input.middleName ?? "").trim();
  const lastName = String(input.lastName ?? "").trim();
  const phone = String(input.phone ?? "").trim();
  const address = String(input.address ?? "").trim();
  const area = String(input.area ?? "").trim();
  let collectorId = String(input.collectorId ?? "").trim();

  if (!firstName || !lastName) {
    return { error: "First name and last name are required." };
  }

  const supabase = await createClient();
  const needsApproval = auth.profile.roleCode === "collector";

  if (needsApproval) {
    const { data: linked, error: linkedError } = await supabase
      .from("collectors")
      .select("id")
      .eq("profile_id", auth.profile.id)
      .eq("is_active", true)
      .maybeSingle();

    if (linkedError) return { error: linkedError.message };
    if (!linked?.id) {
      return { error: "Your profile is not linked to an active collector record." };
    }
    collectorId = linked.id;
  }

  if (!collectorId) {
    return { error: "Please assign a collector." };
  }

  const { data: collector, error: collectorError } = await supabase
    .from("collectors")
    .select("id, is_active")
    .eq("id", collectorId)
    .maybeSingle();

  if (collectorError) return { error: collectorError.message };
  if (!collector?.is_active) return { error: "Selected collector is not available." };

  const fullName = [firstName, middleName, lastName].filter(Boolean).join(" ");
  const status = needsApproval ? "pending" : "active";

  for (let attempt = 0; attempt < 5; attempt += 1) {
    const accountNo = await nextAccountNo(supabase);
    const { data: created, error } = await supabase
      .from("borrowers")
      .insert({
        account_no: accountNo,
        first_name: firstName,
        middle_name: middleName || null,
        last_name: lastName,
        full_name: fullName,
        phone: phone || null,
        address: address || null,
        area: area || null,
        collector_id: collectorId,
        status,
      })
      .select("id, account_no")
      .single();

    if (!error && created) {
      revalidateBorrowerPaths();
      return {
        error: null,
        borrowerId: created.id,
        accountNo: created.account_no ?? accountNo,
        pendingApproval: needsApproval,
        success: needsApproval
          ? `Borrower ${fullName} submitted for admin approval.`
          : `Borrower ${fullName} created.`,
      };
    }

    if (error && !error.message.toLowerCase().includes("duplicate")) {
      return { error: error.message };
    }
  }

  return { error: "Could not allocate a new account number. Please try again." };
}

export type SaveBorrowerInput = {
  borrowerId: string;
  firstName: string;
  middleName?: string;
  lastName: string;
  phone?: string;
  address?: string;
  area?: string;
  collectorId: string;
  status: "active" | "inactive";
};

export async function saveBorrower(input: SaveBorrowerInput): Promise<BorrowerActionResult> {
  const auth = await assertCanCreateBorrower();
  if (!auth.ok) return { error: auth.error };

  const borrowerId = String(input.borrowerId ?? "").trim();
  const firstName = String(input.firstName ?? "").trim();
  const middleName = String(input.middleName ?? "").trim();
  const lastName = String(input.lastName ?? "").trim();
  const phone = String(input.phone ?? "").trim();
  const address = String(input.address ?? "").trim();
  const area = String(input.area ?? "").trim();
  let collectorId = String(input.collectorId ?? "").trim();
  const status = input.status === "inactive" ? "inactive" : "active";

  if (!borrowerId) return { error: "Borrower id is required." };
  if (!firstName || !lastName) {
    return { error: "First name and last name are required." };
  }

  const supabase = await createClient();
  const isCollector = auth.profile.roleCode === "collector";

  if (isCollector) {
    const { data: linked, error: linkedError } = await supabase
      .from("collectors")
      .select("id")
      .eq("profile_id", auth.profile.id)
      .eq("is_active", true)
      .maybeSingle();

    if (linkedError) return { error: linkedError.message };
    if (!linked?.id) {
      return { error: "Your profile is not linked to an active collector record." };
    }
    collectorId = linked.id;
  }

  if (!collectorId) return { error: "Please assign a collector." };

  const { data: existing, error: loadError } = await supabase
    .from("borrowers")
    .select("id, status, collector_id")
    .eq("id", borrowerId)
    .maybeSingle();

  if (loadError) return { error: loadError.message };
  if (!existing) return { error: "Borrower not found." };

  if (isCollector && existing.collector_id !== collectorId) {
    return { error: "You can only edit borrowers assigned to you." };
  }

  const { data: collector, error: collectorError } = await supabase
    .from("collectors")
    .select("id, is_active")
    .eq("id", collectorId)
    .maybeSingle();

  if (collectorError) return { error: collectorError.message };
  if (!collector?.is_active) return { error: "Selected collector is not available." };

  // Keep pending/rejected unless an admin explicitly sets active/inactive.
  let nextStatus: string = status;
  if (
    (existing.status === "pending" || existing.status === "rejected") &&
    isCollector
  ) {
    nextStatus = existing.status;
  }

  const fullName = [firstName, middleName, lastName].filter(Boolean).join(" ");
  const { error } = await supabase
    .from("borrowers")
    .update({
      first_name: firstName,
      middle_name: middleName || null,
      last_name: lastName,
      full_name: fullName,
      phone: phone || null,
      address: address || null,
      area: area || null,
      collector_id: collectorId,
      status: nextStatus,
    })
    .eq("id", borrowerId);

  if (error) return { error: error.message };

  revalidateBorrowerPaths(borrowerId);
  return {
    error: null,
    borrowerId,
    success: `${fullName} updated.`,
  };
}

function normalizeBorrowerStatus(value: unknown) {
  return String(value ?? "")
    .trim()
    .toLowerCase();
}

export async function approveBorrower(borrowerId: string): Promise<BorrowerActionResult> {
  const auth = await assertCanApproveBorrower();
  if (!auth.ok) return { error: auth.error };

  const id = String(borrowerId ?? "").trim();
  if (!id) return { error: "Borrower id is required." };

  // Staff approval must bypass collector RLS, which only allows updates that keep
  // status = pending (blocking pending → active through the user-scoped client).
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

  const { data: borrower, error: loadError } = await admin
    .from("borrowers")
    .select("id, full_name, status")
    .eq("id", id)
    .maybeSingle();

  if (loadError) return { error: loadError.message };
  if (!borrower) return { error: "Borrower not found." };

  const currentStatus = normalizeBorrowerStatus(borrower.status);
  if (currentStatus === "active") {
    revalidateBorrowerPaths(id);
    return {
      error: null,
      success: `${borrower.full_name} is already active.`,
    };
  }
  if (currentStatus !== "pending") {
    return {
      error: `Only pending borrower accounts can be approved. Current status: ${currentStatus || "unknown"}.`,
    };
  }

  const { data: updated, error } = await admin
    .from("borrowers")
    .update({ status: "active" })
    .eq("id", id)
    .eq("status", "pending")
    .select("id, full_name")
    .maybeSingle();

  if (error) return { error: error.message };
  if (!updated) {
    return { error: "Could not approve this borrower. It may have already been reviewed." };
  }

  revalidateBorrowerPaths(id);
  return {
    error: null,
    success: `${updated.full_name} has been approved.`,
  };
}

export async function rejectBorrower(borrowerId: string): Promise<BorrowerActionResult> {
  const auth = await assertCanApproveBorrower();
  if (!auth.ok) return { error: auth.error };

  const id = String(borrowerId ?? "").trim();
  if (!id) return { error: "Borrower id is required." };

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

  const { data: borrower, error: loadError } = await admin
    .from("borrowers")
    .select("id, full_name, status")
    .eq("id", id)
    .maybeSingle();

  if (loadError) return { error: loadError.message };
  if (!borrower) return { error: "Borrower not found." };

  const currentStatus = normalizeBorrowerStatus(borrower.status);
  if (currentStatus === "rejected") {
    revalidateBorrowerPaths(id);
    return {
      error: null,
      success: `${borrower.full_name} is already rejected.`,
    };
  }
  if (currentStatus !== "pending") {
    return {
      error: `Only pending borrower accounts can be rejected. Current status: ${currentStatus || "unknown"}.`,
    };
  }

  const { data: updated, error } = await admin
    .from("borrowers")
    .update({ status: "rejected" })
    .eq("id", id)
    .eq("status", "pending")
    .select("id, full_name")
    .maybeSingle();

  if (error) return { error: error.message };
  if (!updated) {
    return { error: "Could not reject this borrower. It may have already been reviewed." };
  }

  revalidateBorrowerPaths(id);
  return {
    error: null,
    success: `${updated.full_name} was rejected.`,
  };
}

export async function deleteBorrower(borrowerId: string): Promise<BorrowerActionResult> {
  const auth = await assertCanApproveBorrower();
  if (!auth.ok) {
    return { error: "Only an admin can permanently delete borrowers." };
  }

  const id = String(borrowerId ?? "").trim();
  if (!id) return { error: "Borrower id is required." };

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

  const { data: borrower, error: loadError } = await admin
    .from("borrowers")
    .select("id, full_name, account_no")
    .eq("id", id)
    .maybeSingle();

  if (loadError) return { error: loadError.message };
  if (!borrower) return { error: "Borrower not found." };

  const { count, error: loanCountError } = await admin
    .from("loans")
    .select("id", { count: "exact", head: true })
    .eq("borrower_id", id);

  if (loanCountError) return { error: loanCountError.message };
  if ((count ?? 0) > 0) {
    return {
      error:
        "This borrower has loan history and cannot be deleted. Remove or cancel linked loans first, or keep the account inactive.",
    };
  }

  const { error } = await admin.from("borrowers").delete().eq("id", id);
  if (error) return { error: error.message };

  revalidateBorrowerPaths(id);
  return {
    error: null,
    success: `${borrower.full_name} (${borrower.account_no}) was permanently deleted.`,
  };
}

export async function markLoanForRenewal(loanId: string): Promise<BorrowerActionResult> {
  const auth = await assertCanCreateBorrower();
  if (!auth.ok) return { error: auth.error };

  const id = String(loanId ?? "").trim();
  if (!id) return { error: "Loan id is required." };

  const supabase = await createClient();
  const { data: loan, error: loanError } = await supabase
    .from("loans")
    .select("id, status")
    .eq("id", id)
    .maybeSingle();

  if (loanError) return { error: loanError.message };
  if (!loan) return { error: "Loan not found." };
  if (loan.status === "completed" || loan.status === "cancelled") {
    return { error: "Completed or cancelled loans cannot be marked for renewal." };
  }

  const { error } = await supabase
    .from("loans")
    .update({ status: "for_renewal" })
    .eq("id", id);

  if (error) return { error: error.message };

  revalidatePath("/new-renewal");
  revalidatePath("/loans");
  revalidatePath("/accounts");
  revalidatePath("/collections");

  return { error: null, success: "Loan marked for renewal." };
}
