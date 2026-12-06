"use server";

import { revalidatePath } from "next/cache";
import { getCurrentProfile } from "@/lib/auth/get-current-profile";
import { ADMIN_ROLES, type AppRoleCode } from "@/lib/auth/profile";
import { fridaysInMonth } from "@/lib/lending/finance-dates";
import {
  insertFinanceExpense,
  listFinanceExpenses,
  removeFinanceExpense,
} from "@/lib/lending/finance-expenses-store";

export type FinanceActionResult = {
  error: string | null;
  success?: string | null;
};

const FINANCE_WRITE_ROLES = new Set<AppRoleCode>([
  ...ADMIN_ROLES,
  "manager",
]);

async function assertCanManageFinance() {
  const profile = await getCurrentProfile();
  if (!profile.isActive || !profile.roleCode || !FINANCE_WRITE_ROLES.has(profile.roleCode)) {
    return { ok: false as const, error: "You do not have permission to manage finance." };
  }
  return { ok: true as const, profile };
}

export type CreateFinanceExpenseInput = {
  expenseDate: string;
  category: "salary" | "operational";
  description: string;
  amount: number;
  collectorId?: string | null;
  /** When true (salary only), create one entry for every Friday in that month. */
  applyEveryFridayInMonth?: boolean;
};

export async function createFinanceExpense(
  input: CreateFinanceExpenseInput,
): Promise<FinanceActionResult> {
  const auth = await assertCanManageFinance();
  if (!auth.ok) return { error: auth.error };

  const expenseDate = String(input.expenseDate ?? "").trim();
  const category = input.category === "salary" ? "salary" : "operational";
  const description = String(input.description ?? "").trim();
  const amount = Number(input.amount);
  const collectorId = String(input.collectorId ?? "").trim() || null;
  const applyEveryFridayInMonth =
    category === "salary" && Boolean(input.applyEveryFridayInMonth);

  if (!/^\d{4}-\d{2}-\d{2}$/.test(expenseDate)) {
    return { error: "Expense date must be a valid date." };
  }
  if (!description) return { error: "Description is required." };
  if (!Number.isFinite(amount) || amount <= 0) {
    return { error: "Amount must be greater than zero." };
  }
  if (category === "salary" && !collectorId) {
    return { error: "Select a collector for salary entries." };
  }

  const roundedAmount = Math.round(amount * 100) / 100;
  const dates = applyEveryFridayInMonth
    ? fridaysInMonth(expenseDate)
    : [expenseDate];

  if (dates.length === 0) {
    return { error: "No Fridays found in that month." };
  }

  try {
    let created = 0;
    let skipped = 0;

    if (applyEveryFridayInMonth && collectorId) {
      const existing = await listFinanceExpenses();
      const taken = new Set(
        existing
          .filter(
            (row) =>
              row.category === "salary" &&
              row.collector_id === collectorId &&
              dates.includes(row.expense_date),
          )
          .map((row) => row.expense_date),
      );

      for (const date of dates) {
        if (taken.has(date)) {
          skipped += 1;
          continue;
        }
        await insertFinanceExpense({
          expenseDate: date,
          category,
          description,
          amount: roundedAmount,
          collectorId,
          createdBy: auth.profile.id,
        });
        created += 1;
      }
    } else {
      await insertFinanceExpense({
        expenseDate: dates[0]!,
        category,
        description,
        amount: roundedAmount,
        collectorId,
        createdBy: auth.profile.id,
      });
      created = 1;
    }

    if (created === 0) {
      return {
        error:
          skipped > 0
            ? "Salary already exists for every Friday in that month."
            : "No salary entries were created.",
      };
    }

    revalidatePath("/finance");
    revalidatePath("/reports");
    if (!applyEveryFridayInMonth) {
      return { error: null, success: "Expense recorded." };
    }
    const skipNote = skipped > 0 ? ` Skipped ${skipped} existing.` : "";
    return {
      error: null,
      success: `Recorded ${created} Friday salary${created === 1 ? "" : "ies"}.${skipNote}`,
    };
  } catch (error) {
    return {
      error: error instanceof Error ? error.message : "Failed to save expense.",
    };
  }
}

export async function deleteFinanceExpense(
  expenseId: string,
): Promise<FinanceActionResult> {
  const auth = await assertCanManageFinance();
  if (!auth.ok) return { error: auth.error };

  const id = String(expenseId ?? "").trim();
  if (!id) return { error: "Expense id is required." };
  if (id.startsWith("commission-")) {
    return { error: "Commission rows are generated from loan releases and cannot be deleted." };
  }

  try {
    await removeFinanceExpense(id);
  } catch (error) {
    return {
      error: error instanceof Error ? error.message : "Failed to remove expense.",
    };
  }

  revalidatePath("/finance");
  revalidatePath("/reports");
  return { error: null, success: "Expense removed." };
}
