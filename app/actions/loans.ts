"use server";

import { revalidatePath } from "next/cache";
import { getCurrentProfile } from "@/lib/auth/get-current-profile";
import type { AppRoleCode } from "@/lib/auth/profile";
import {
  PROCESSING_FEE,
  withProcessingFeeNote,
} from "@/lib/lending/fees";
import {
  addWeeksToDate,
  avatarColorFromId,
  type LoanDbStatus,
  type LoanEditData,
  type LoanPaymentEditRow,
} from "@/lib/lending/types";
import { createClient } from "@/lib/supabase/server";

const LENDING_WRITE_ROLES = new Set<AppRoleCode>(["super_admin", "admin", "manager"]);

const LOAN_DB_STATUSES = new Set<LoanDbStatus>([
  "active",
  "completed",
  "overdue",
  "for_renewal",
  "cancelled",
]);

export type LoanActionResult = {
  error: string | null;
  success?: string | null;
};

export type SaveLoanEditInput = {
  loanId: string;
  releaseDate: string;
  status: LoanDbStatus;
  payments: LoanPaymentEditRow[];
};

function isIsoDate(value: string) {
  return /^\d{4}-\d{2}-\d{2}$/.test(value);
}

async function assertCanEditLending() {
  const profile = await getCurrentProfile();
  if (!profile.isActive || !profile.roleCode || !LENDING_WRITE_ROLES.has(profile.roleCode)) {
    return { ok: false as const, error: "You do not have permission to edit loans." };
  }
  return { ok: true as const, profile };
}

export async function getLoanEditData(
  loanId: string,
): Promise<{ data: LoanEditData } | { error: string }> {
  if (!loanId) return { error: "Loan id is required." };

  const supabase = await createClient();
  const [{ data: loan, error }, { data: payments, error: paymentsError }] = await Promise.all([
    supabase
      .from("loans")
      .select(
        "id, loan_no, principal, weekly_due, term_weeks, term_months, release_date, due_date, outstanding, total_payable, status, borrowers(account_no, full_name)",
      )
      .eq("id", loanId)
      .maybeSingle(),
    supabase
      .from("loan_payments")
      .select("week_no, amount, paid_on")
      .eq("loan_id", loanId)
      .order("week_no", { ascending: true }),
  ]);

  if (error) return { error: error.message };
  if (paymentsError) return { error: paymentsError.message };
  if (!loan) return { error: "Loan not found." };

  const borrowerRelation = loan.borrowers as
    | { account_no: string; full_name: string }
    | { account_no: string; full_name: string }[]
    | null;
  const borrower = Array.isArray(borrowerRelation) ? borrowerRelation[0] : borrowerRelation;

  const termWeeks = Math.max(1, Math.min(52, Number(loan.term_weeks ?? 12)));
  const weeklyDue = Number(loan.weekly_due ?? 0);
  const byWeek = new Map(
    (payments ?? []).map((row) => [
      Number(row.week_no),
      {
        weekNo: Number(row.week_no),
        amount: Number(row.amount ?? 0),
        paidOn: row.paid_on ?? "",
      } satisfies LoanPaymentEditRow,
    ]),
  );

  const schedule: LoanPaymentEditRow[] = Array.from({ length: termWeeks }, (_, index) => {
    const weekNo = index + 1;
    return (
      byWeek.get(weekNo) ?? {
        weekNo,
        amount: weeklyDue,
        paidOn: "",
      }
    );
  });

  const status = (LOAN_DB_STATUSES.has(loan.status as LoanDbStatus)
    ? loan.status
    : "active") as LoanDbStatus;

  return {
    data: {
      id: loan.id,
      loanNo: loan.loan_no,
      accountNo: borrower?.account_no ?? "—",
      borrowerName: borrower?.full_name ?? "Unknown borrower",
      principal: Number(loan.principal ?? 0),
      weeklyDue,
      termWeeks,
      termMonths: Number(loan.term_months ?? 3),
      releaseDate: loan.release_date ?? "",
      dueDate: loan.due_date ?? "",
      outstanding: Number(loan.outstanding ?? 0),
      totalPayable: Number(loan.total_payable ?? loan.principal ?? 0),
      status,
      avatarColor: avatarColorFromId(loan.id),
      payments: schedule,
    },
  };
}

export async function saveLoanEdit(input: SaveLoanEditInput): Promise<LoanActionResult> {
  const auth = await assertCanEditLending();
  if (!auth.ok) return { error: auth.error };

  const loanId = String(input.loanId ?? "").trim();
  if (!loanId) return { error: "Loan id is required." };

  const releaseDate = String(input.releaseDate ?? "").trim();
  if (releaseDate && !isIsoDate(releaseDate)) {
    return { error: "Release date must be a valid date." };
  }

  if (!LOAN_DB_STATUSES.has(input.status)) {
    return { error: "Invalid loan status." };
  }

  if (!Array.isArray(input.payments) || input.payments.length === 0) {
    return { error: "At least one payment week is required." };
  }

  const normalizedPayments: Array<{
    loan_id: string;
    week_no: number;
    amount: number;
    paid_on: string | null;
  }> = [];

  for (const row of input.payments) {
    const weekNo = Number(row.weekNo);
    if (!Number.isInteger(weekNo) || weekNo < 1 || weekNo > 52) {
      return { error: `Invalid week number: ${row.weekNo}` };
    }

    const amount = Number(row.amount);
    if (!Number.isFinite(amount) || amount < 0) {
      return { error: `Invalid amount for week ${weekNo}.` };
    }

    const paidOn = String(row.paidOn ?? "").trim();
    if (paidOn && !isIsoDate(paidOn)) {
      return { error: `Invalid paid date for week ${weekNo}.` };
    }

    normalizedPayments.push({
      loan_id: loanId,
      week_no: weekNo,
      amount,
      paid_on: paidOn || null,
    });
  }

  const supabase = await createClient();
  const { data: loan, error: loanError } = await supabase
    .from("loans")
    .select("id, borrower_id, principal, total_payable, term_weeks")
    .eq("id", loanId)
    .maybeSingle();

  if (loanError) return { error: loanError.message };
  if (!loan) return { error: "Loan not found." };

  const { error: upsertError } = await supabase.from("loan_payments").upsert(normalizedPayments, {
    onConflict: "loan_id,week_no",
  });

  if (upsertError) return { error: upsertError.message };

  const totalPayable = Number(loan.total_payable ?? loan.principal ?? 0);
  const paidTotal = normalizedPayments
    .filter((row) => row.paid_on)
    .reduce((sum, row) => sum + row.amount, 0);
  const outstanding = Math.max(0, Math.round((totalPayable - paidTotal) * 100) / 100);

  const datedPayments = normalizedPayments
    .map((row) => row.paid_on)
    .filter((value): value is string => Boolean(value))
    .sort();
  const dueDate = datedPayments.at(-1) ?? null;

  let nextStatus = input.status;
  if (nextStatus !== "cancelled") {
    if (outstanding <= 0.009) nextStatus = "completed";
    else if (nextStatus === "completed") nextStatus = "active";
  }

  const { error: updateError } = await supabase
    .from("loans")
    .update({
      release_date: releaseDate || null,
      due_date: dueDate,
      outstanding,
      status: nextStatus,
    })
    .eq("id", loanId);

  if (updateError) return { error: updateError.message };

  revalidatePath("/loans");
  revalidatePath("/accounts");
  revalidatePath("/collections");
  if (loan.borrower_id) {
    revalidatePath(`/accounts/${loan.borrower_id}`);
    revalidatePath(`/accounts/${loan.borrower_id}/edit`);
    revalidatePath(`/accounts/${loan.borrower_id}/edit/${loanId}`);
  }

  return { error: null, success: "Loan updated." };
}

export type UpdateLoanAccountDetailsInput = {
  loanId: string;
  weeklyDue: number;
  releaseDate: string;
  termWeeks?: number;
};

export async function updateLoanAccountDetails(
  input: UpdateLoanAccountDetailsInput,
): Promise<LoanActionResult> {
  const auth = await assertCanEditLending();
  if (!auth.ok) return { error: auth.error };

  const loanId = String(input.loanId ?? "").trim();
  if (!loanId) return { error: "Loan id is required." };

  const weeklyDue = Number(input.weeklyDue);
  const releaseDate = String(input.releaseDate ?? "").trim();
  const termWeeksInput = input.termWeeks == null ? null : Number(input.termWeeks);

  if (!Number.isFinite(weeklyDue) || weeklyDue <= 0) {
    return { error: "Weekly due must be greater than zero." };
  }
  if (releaseDate && !isIsoDate(releaseDate)) {
    return { error: "Release date must be a valid date." };
  }
  if (
    termWeeksInput != null &&
    (!Number.isInteger(termWeeksInput) || termWeeksInput < 1 || termWeeksInput > 52)
  ) {
    return { error: "Term weeks must be between 1 and 52." };
  }

  const supabase = await createClient();
  const { data: loan, error: loanError } = await supabase
    .from("loans")
    .select("id, borrower_id, principal, term_weeks, outstanding, total_payable, notes")
    .eq("id", loanId)
    .maybeSingle();

  if (loanError) return { error: loanError.message };
  if (!loan) return { error: "Loan not found." };

  const termWeeks = termWeeksInput ?? Number(loan.term_weeks ?? 12);
  const principal = Number(loan.principal ?? 0);
  const totalPayable = Math.round(weeklyDue * termWeeks * 100) / 100;
  const incomeAmount = Math.max(0, Math.round((totalPayable - principal) * 100) / 100);

  const { data: paidRows, error: paidError } = await supabase
    .from("loan_payments")
    .select("amount, paid_on")
    .eq("loan_id", loanId)
    .not("paid_on", "is", null);

  if (paidError) return { error: paidError.message };

  const paidTotal = (paidRows ?? []).reduce((sum, row) => sum + Number(row.amount ?? 0), 0);
  const outstanding = Math.max(0, Math.round((totalPayable - paidTotal) * 100) / 100);
  const dueDate = releaseDate ? addWeeksToDate(releaseDate, termWeeks) : null;

  const loanPatch: Record<string, unknown> = {
    weekly_due: weeklyDue,
    term_weeks: termWeeks,
    release_date: releaseDate || null,
    due_date: dueDate,
    total_payable: totalPayable,
    income_amount: incomeAmount,
    outstanding,
    notes: withProcessingFeeNote(loan.notes, PROCESSING_FEE),
  };
  if (outstanding <= 0.009) loanPatch.status = "completed";

  const { error: updateError } = await supabase
    .from("loans")
    .update(loanPatch)
    .eq("id", loanId);

  if (updateError) return { error: updateError.message };

  // Keep unpaid schedule amounts aligned with the new weekly due.
  const { error: unpaidError } = await supabase
    .from("loan_payments")
    .update({ amount: weeklyDue })
    .eq("loan_id", loanId)
    .is("paid_on", null);

  if (unpaidError) return { error: unpaidError.message };

  revalidatePath("/loans");
  revalidatePath("/accounts");
  revalidatePath("/collections");
  if (loan.borrower_id) {
    revalidatePath(`/accounts/${loan.borrower_id}`);
    revalidatePath(`/accounts/${loan.borrower_id}/edit`);
  }

  return { error: null, success: "Account details updated." };
}

export type CreateLoanAccountInput = {
  borrowerId: string;
  principal: number;
  weeklyDue: number;
  termWeeks: number;
  termMonths: number;
  releaseDate: string;
  incomeAmount?: number;
  notes?: string;
};

async function nextLoanNo(supabase: Awaited<ReturnType<typeof createClient>>) {
  const { data, error } = await supabase
    .from("loans")
    .select("loan_no")
    .like("loan_no", "LN-%")
    .order("loan_no", { ascending: false })
    .limit(50);

  if (error) throw new Error(error.message);

  let max = 0;
  for (const row of data ?? []) {
    const match = /^LN-(\d+)$/i.exec(row.loan_no ?? "");
    if (!match) continue;
    max = Math.max(max, Number(match[1]));
  }

  return `LN-${String(max + 1).padStart(4, "0")}`;
}

export async function createLoanAccount(
  input: CreateLoanAccountInput,
): Promise<LoanActionResult & { loanNo?: string }> {
  const auth = await assertCanEditLending();
  if (!auth.ok) return { error: auth.error };

  const borrowerId = String(input.borrowerId ?? "").trim();
  if (!borrowerId) return { error: "Please select a borrower." };

  const principal = Number(input.principal);
  const weeklyDue = Number(input.weeklyDue);
  const termWeeks = Number(input.termWeeks);
  const termMonths = Number(input.termMonths);
  const releaseDate = String(input.releaseDate ?? "").trim();
  const notes = String(input.notes ?? "").trim() || null;

  if (!Number.isFinite(principal) || principal <= 0) {
    return { error: "Principal must be greater than zero." };
  }
  if (!Number.isFinite(weeklyDue) || weeklyDue <= 0) {
    return { error: "Weekly due must be greater than zero." };
  }
  if (!Number.isInteger(termWeeks) || termWeeks < 1 || termWeeks > 52) {
    return { error: "Term weeks must be between 1 and 52." };
  }
  if (!Number.isInteger(termMonths) || termMonths < 1 || termMonths > 24) {
    return { error: "Term months must be between 1 and 24." };
  }
  if (releaseDate && !isIsoDate(releaseDate)) {
    return { error: "Release date must be a valid date." };
  }

  const totalPayable = Math.round(weeklyDue * termWeeks * 100) / 100;
  const incomeAmount =
    input.incomeAmount == null || input.incomeAmount === undefined
      ? Math.round((totalPayable - principal) * 100) / 100
      : Number(input.incomeAmount);

  if (!Number.isFinite(incomeAmount) || incomeAmount < 0) {
    return { error: "Income amount is invalid." };
  }
  if (incomeAmount < PROCESSING_FEE) {
    return {
      error: `Loan income must cover the ₱${PROCESSING_FEE} processing fee.`,
    };
  }

  const supabase = await createClient();
  const { data: borrower, error: borrowerError } = await supabase
    .from("borrowers")
    .select("id, full_name, collector_id, status")
    .eq("id", borrowerId)
    .maybeSingle();

  if (borrowerError) return { error: borrowerError.message };
  if (!borrower) return { error: "Borrower not found." };
  if (borrower.status === "pending" || borrower.status === "rejected") {
    return { error: "Approve the borrower account before adding a loan." };
  }

  const { data: existingCycles, error: cyclesError } = await supabase
    .from("loans")
    .select("cycle_no")
    .eq("borrower_id", borrowerId);

  if (cyclesError) return { error: cyclesError.message };

  const maxCycle = (existingCycles ?? []).reduce(
    (max, row) => Math.max(max, Number(row.cycle_no ?? 0)),
    0,
  );
  const cycleNo = maxCycle + 1;
  if (cycleNo > 5) {
    return { error: "This borrower already has the maximum of 5 loan cycles." };
  }

  const baseNotes =
    notes ??
    (cycleNo === 1 ? "New account release" : `Renewal cycle ${cycleNo}`);
  const loanNotes = withProcessingFeeNote(baseNotes, PROCESSING_FEE);

  for (let attempt = 0; attempt < 5; attempt += 1) {
    const loanNo = await nextLoanNo(supabase);
    const { error } = await supabase.from("loans").insert({
      loan_no: loanNo,
      borrower_id: borrowerId,
      collector_id: borrower.collector_id,
      cycle_no: cycleNo,
      principal,
      weekly_due: weeklyDue,
      term_weeks: termWeeks,
      term_months: termMonths,
      release_date: releaseDate || null,
      due_date: null,
      outstanding: totalPayable,
      total_payable: totalPayable,
      income_amount: incomeAmount,
      status: "active",
      notes: loanNotes,
    });

    if (!error) {
      revalidatePath("/accounts");
      revalidatePath(`/accounts/${borrowerId}`);
      revalidatePath(`/accounts/${borrowerId}/edit`);
      revalidatePath("/loans");
      revalidatePath("/collections");
      revalidatePath("/borrowers");
      revalidatePath("/new-renewal");
      return {
        error: null,
        success: `${loanNo} created for ${borrower.full_name}.`,
        loanNo,
      };
    }

    if (!error.message.toLowerCase().includes("duplicate")) {
      return { error: error.message };
    }
  }

  return { error: "Could not allocate a loan number. Please try again." };
}

export async function deleteLoanAccount(loanId: string): Promise<LoanActionResult> {
  const auth = await assertCanEditLending();
  if (!auth.ok) return { error: auth.error };

  const id = String(loanId ?? "").trim();
  if (!id) return { error: "Loan id is required." };

  const supabase = await createClient();
  const { data: loan, error: loadError } = await supabase
    .from("loans")
    .select("id, loan_no")
    .eq("id", id)
    .maybeSingle();

  if (loadError) return { error: loadError.message };
  if (!loan) return { error: "Loan account not found." };

  // loan_payments cascade on delete via FK
  const { error } = await supabase.from("loans").delete().eq("id", id);
  if (error) return { error: error.message };

  revalidatePath("/accounts");
  revalidatePath("/loans");
  revalidatePath("/collections");
  revalidatePath("/borrowers");
  revalidatePath("/new-renewal");

  return {
    error: null,
    success: `${loan.loan_no} deleted.`,
  };
}
