"use server";

import { revalidatePath } from "next/cache";
import { getCurrentProfile } from "@/lib/auth/get-current-profile";
import type { AppRoleCode } from "@/lib/auth/profile";
import { createClient } from "@/lib/supabase/server";

const LENDING_WRITE_ROLES = new Set<AppRoleCode>([
  "super_admin",
  "admin",
  "manager",
  "collector",
]);

export type CollectionActionResult = {
  error: string | null;
  success?: string | null;
};

export type RecordCollectionInput = {
  loanId: string;
  weekNo: number;
  amount: number;
  paidOn: string;
  notes?: string;
};

function isIsoDate(value: string) {
  return /^\d{4}-\d{2}-\d{2}$/.test(value);
}

async function assertCanCollect() {
  const profile = await getCurrentProfile();
  if (!profile.isActive || !profile.roleCode || !LENDING_WRITE_ROLES.has(profile.roleCode)) {
    return { ok: false as const, error: "You do not have permission to record collections." };
  }
  return { ok: true as const, profile };
}

export async function recordCollectionPayment(
  input: RecordCollectionInput,
): Promise<CollectionActionResult> {
  const auth = await assertCanCollect();
  if (!auth.ok) return { error: auth.error };

  const loanId = String(input.loanId ?? "").trim();
  if (!loanId) return { error: "Loan id is required." };

  const weekNo = Number(input.weekNo);
  if (!Number.isInteger(weekNo) || weekNo < 1 || weekNo > 52) {
    return { error: "Invalid week number." };
  }

  const amount = Number(input.amount);
  if (!Number.isFinite(amount) || amount <= 0) {
    return { error: "Amount must be greater than zero." };
  }

  const paidOn = String(input.paidOn ?? "").trim();
  if (!isIsoDate(paidOn)) {
    return { error: "Paid date must be a valid date." };
  }

  const notes = String(input.notes ?? "").trim() || null;

  const supabase = await createClient();
  const { data: loan, error: loanError } = await supabase
    .from("loans")
    .select("id, principal, total_payable, status, weekly_due, collector_id")
    .eq("id", loanId)
    .maybeSingle();

  if (loanError) return { error: loanError.message };
  if (!loan) return { error: "Loan not found." };
  if (loan.status === "cancelled") {
    return { error: "Cancelled loans cannot receive payments." };
  }

  if (auth.profile.roleCode === "collector") {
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
    if (loan.collector_id !== linked.id) {
      return { error: "You can only collect on loans assigned to you." };
    }
  }

  const { error: upsertError } = await supabase.from("loan_payments").upsert(
    {
      loan_id: loanId,
      week_no: weekNo,
      amount,
      paid_on: paidOn,
      notes,
    },
    { onConflict: "loan_id,week_no" },
  );

  if (upsertError) return { error: upsertError.message };

  const { data: payments, error: paymentsError } = await supabase
    .from("loan_payments")
    .select("amount, paid_on")
    .eq("loan_id", loanId);

  if (paymentsError) return { error: paymentsError.message };

  const totalPayable = Number(loan.total_payable ?? loan.principal ?? 0);
  const paidTotal = (payments ?? [])
    .filter((row) => row.paid_on)
    .reduce((sum, row) => sum + Number(row.amount ?? 0), 0);
  const outstanding = Math.max(0, Math.round((totalPayable - paidTotal) * 100) / 100);

  const datedPayments = (payments ?? [])
    .map((row) => row.paid_on)
    .filter((value): value is string => Boolean(value))
    .sort();
  const dueDate = datedPayments.at(-1) ?? null;

  let nextStatus = loan.status;
  if (loan.status !== "cancelled") {
    if (outstanding <= 0.009) nextStatus = "completed";
    else if (loan.status === "completed") nextStatus = "active";
  }

  const { error: updateError } = await supabase
    .from("loans")
    .update({
      outstanding,
      due_date: dueDate,
      status: nextStatus,
    })
    .eq("id", loanId);

  if (updateError) return { error: updateError.message };

  revalidatePath("/collections");
  revalidatePath("/loans");
  revalidatePath("/accounts");

  return { error: null, success: `Week ${weekNo} payment recorded.` };
}
