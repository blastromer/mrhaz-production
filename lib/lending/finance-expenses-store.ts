import "server-only";

import { createAdminClient } from "@/lib/supabase/admin";
import { createClient } from "@/lib/supabase/server";

export type FinanceExpenseRecord = {
  id: string;
  expense_date: string;
  category: "salary" | "operational";
  description: string;
  amount: number;
  collector_id: string | null;
  created_by: string | null;
  created_at: string;
  updated_at: string;
};

export type FinanceExpenseRow = FinanceExpenseRecord & {
  collectors: { full_name: string } | null;
};

const BUCKET = "app_private";
const OBJECT_PATH = "finance/expenses.json";

function isMissingTableError(message: string | undefined | null) {
  return Boolean(
    message && /finance_expenses|does not exist|schema cache/i.test(message),
  );
}

async function ensurePrivateBucket(
  admin: ReturnType<typeof createAdminClient>,
) {
  const { data: buckets, error } = await admin.storage.listBuckets();
  if (error) throw new Error(error.message);
  if (buckets?.some((bucket) => bucket.name === BUCKET)) return;

  const { error: createError } = await admin.storage.createBucket(BUCKET, {
    public: false,
    fileSizeLimit: "2MB",
  });
  if (createError && !/already exists/i.test(createError.message)) {
    throw new Error(createError.message);
  }
}

async function readStorageLedger(
  admin: ReturnType<typeof createAdminClient>,
): Promise<FinanceExpenseRecord[]> {
  await ensurePrivateBucket(admin);
  const { data, error } = await admin.storage.from(BUCKET).download(OBJECT_PATH);
  if (error) {
    if (/not found|does not exist|404/i.test(error.message)) return [];
    throw new Error(error.message);
  }
  const text = await data.text();
  if (!text.trim()) return [];
  const parsed = JSON.parse(text) as FinanceExpenseRecord[];
  return Array.isArray(parsed) ? parsed : [];
}

async function writeStorageLedger(
  admin: ReturnType<typeof createAdminClient>,
  rows: FinanceExpenseRecord[],
) {
  await ensurePrivateBucket(admin);
  const body = JSON.stringify(rows, null, 2);
  const { error } = await admin.storage.from(BUCKET).upload(OBJECT_PATH, body, {
    contentType: "application/json",
    upsert: true,
  });
  if (error) throw new Error(error.message);
}

async function withCollectorNames(
  rows: FinanceExpenseRecord[],
): Promise<FinanceExpenseRow[]> {
  if (rows.length === 0) return [];

  const supabase = await createClient();
  const ids = [
    ...new Set(rows.map((row) => row.collector_id).filter(Boolean)),
  ] as string[];

  const nameById = new Map<string, string>();
  if (ids.length > 0) {
    const { data, error } = await supabase
      .from("collectors")
      .select("id, full_name")
      .in("id", ids);
    if (error) throw new Error(error.message);
    for (const row of data ?? []) {
      nameById.set(row.id, row.full_name);
    }
  }

  return rows
    .slice()
    .sort((a, b) => b.expense_date.localeCompare(a.expense_date))
    .map((row) => ({
      ...row,
      collectors: row.collector_id
        ? { full_name: nameById.get(row.collector_id) ?? "Collector" }
        : null,
    }));
}

export async function listFinanceExpenses(): Promise<FinanceExpenseRow[]> {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("finance_expenses")
    .select(
      "id, expense_date, category, description, amount, collector_id, created_by, created_at, updated_at, collectors(full_name)",
    )
    .order("expense_date", { ascending: false });

  if (!error) {
    return (data ?? []).map((row) => {
      const collectors = row.collectors as
        | { full_name: string }
        | { full_name: string }[]
        | null;
      const collector = Array.isArray(collectors) ? collectors[0] : collectors;
      return {
        id: row.id,
        expense_date: row.expense_date,
        category: row.category === "salary" ? "salary" : "operational",
        description: row.description,
        amount: Number(row.amount ?? 0),
        collector_id: row.collector_id,
        created_by: row.created_by,
        created_at: row.created_at,
        updated_at: row.updated_at,
        collectors: collector ?? null,
      };
    });
  }

  if (!isMissingTableError(error.message)) {
    throw new Error(error.message);
  }

  const admin = createAdminClient();
  const rows = await readStorageLedger(admin);
  return withCollectorNames(rows);
}

export async function insertFinanceExpense(input: {
  expenseDate: string;
  category: "salary" | "operational";
  description: string;
  amount: number;
  collectorId: string | null;
  createdBy: string;
}): Promise<void> {
  const payload = {
    expense_date: input.expenseDate,
    category: input.category,
    description: input.description,
    amount: input.amount,
    collector_id: input.collectorId,
    created_by: input.createdBy,
  };

  const supabase = await createClient();
  const { error } = await supabase.from("finance_expenses").insert(payload);
  if (!error) return;

  if (!isMissingTableError(error.message)) {
    throw new Error(error.message);
  }

  const admin = createAdminClient();
  const now = new Date().toISOString();
  const rows = await readStorageLedger(admin);
  rows.push({
    id: crypto.randomUUID(),
    expense_date: input.expenseDate,
    category: input.category,
    description: input.description,
    amount: input.amount,
    collector_id: input.collectorId,
    created_by: input.createdBy,
    created_at: now,
    updated_at: now,
  });
  await writeStorageLedger(admin, rows);
}

export async function removeFinanceExpense(expenseId: string): Promise<void> {
  const supabase = await createClient();
  const { error } = await supabase
    .from("finance_expenses")
    .delete()
    .eq("id", expenseId);

  if (!error) return;

  if (!isMissingTableError(error.message)) {
    throw new Error(error.message);
  }

  const admin = createAdminClient();
  const rows = await readStorageLedger(admin);
  const next = rows.filter((row) => row.id !== expenseId);
  if (next.length === rows.length) {
    throw new Error("Expense not found.");
  }
  await writeStorageLedger(admin, next);
}
