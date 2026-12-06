import "server-only";
import { cacheTag } from "next/cache";
import { createClient } from "@/lib/supabase/server";

/** Shared cache tag — expire with updateTag("borrowers") after borrower mutations. */
export const BORROWERS_CACHE_TAG = "borrowers";
import {
  addWeeksToDate,
  avatarColorFromId,
  formatDisplayDate,
  accountUnitsFromPrincipal,
  type AccountHealth,
  type BorrowerAccountGroup,
  type BorrowerAccountItem,
  type BorrowerCreateOptions,
  type BorrowerRecord,
  type CollectionBoard,
  type CollectionCollectorTab,
  type CollectionDay,
  type CollectionLoanItem,
  type CollectorOption,
  type CollectorRecord,
  type DashboardData,
  type DashboardTransaction,
  type LoanRecord,
  type LoanStatus,
  type NewRenewalPageData,
  type PendingBorrower,
  type RenewalCandidate,
} from "@/lib/lending/types";
import { ADMIN_ROLES, type AppRoleCode } from "@/lib/auth/profile";

/** Renewal list: nearly done loans with 1–2 weekly payments remaining. */
const RENEWAL_MAX_PAYMENTS_LEFT = 2;

async function getAuthUserId(
  supabase: Awaited<ReturnType<typeof createClient>>,
) {
  const { data: claimsData } = await supabase.auth.getClaims();
  return typeof claimsData?.claims?.sub === "string" ? claimsData.claims.sub : null;
}

async function getLinkedCollectorId(
  supabase: Awaited<ReturnType<typeof createClient>>,
  userId: string | null,
) {
  if (!userId) return null;
  const { data, error } = await supabase
    .from("collectors")
    .select("id")
    .eq("profile_id", userId)
    .eq("is_active", true)
    .maybeSingle();
  if (error) throw new Error(error.message);
  return data?.id ?? null;
}

export async function getCollectors(): Promise<CollectorRecord[]> {
  "use cache: private";

  const supabase = await createClient();
  const [{ data: collectors, error }, { data: borrowers }, { data: loans }, { data: payments }] =
    await Promise.all([
      supabase
        .from("collectors")
        .select(
          "id, collector_no, full_name, phone, email, area, collection_day, is_active, profile_id",
        )
        .order("collector_no", { ascending: true }),
      supabase.from("borrowers").select("id, collector_id"),
      supabase.from("loans").select("id, collector_id, status"),
      supabase
        .from("loan_payments")
        .select("amount, loan_id, loans!inner(collector_id)"),
    ]);

  if (error) throw new Error(error.message);

  const assignedByCollector = new Map<string, number>();
  for (const row of borrowers ?? []) {
    if (!row.collector_id) continue;
    assignedByCollector.set(
      row.collector_id,
      (assignedByCollector.get(row.collector_id) ?? 0) + 1,
    );
  }

  const activeLoansByCollector = new Map<string, number>();
  for (const row of loans ?? []) {
    if (!row.collector_id) continue;
    if (row.status === "completed" || row.status === "cancelled") continue;
    activeLoansByCollector.set(
      row.collector_id,
      (activeLoansByCollector.get(row.collector_id) ?? 0) + 1,
    );
  }

  const collectedByCollector = new Map<string, number>();
  for (const row of payments ?? []) {
    const loan = row.loans as
      | { collector_id: string | null }
      | { collector_id: string | null }[]
      | null;
    const collectorId = Array.isArray(loan) ? loan[0]?.collector_id : loan?.collector_id;
    if (!collectorId) continue;
    collectedByCollector.set(
      collectorId,
      (collectedByCollector.get(collectorId) ?? 0) + Number(row.amount ?? 0),
    );
  }

  return (collectors ?? []).map((row) => ({
    id: row.id,
    collectorNo: row.collector_no,
    fullName: row.full_name,
    mobile: row.phone ?? "—",
    email: row.email ?? "—",
    area: row.area ?? "—",
    collectionDay: (row.collection_day as CollectionDay | null) ?? null,
    assignedAccounts: assignedByCollector.get(row.id) ?? 0,
    activeLoans: activeLoansByCollector.get(row.id) ?? 0,
    totalCollected: collectedByCollector.get(row.id) ?? 0,
    status: row.is_active ? "Active" : "Inactive",
    avatarColor: avatarColorFromId(row.id),
    profileId: row.profile_id ?? null,
    hasLogin: Boolean(row.profile_id),
  }));
}

export async function getBorrowerCreateOptions(
  viewerRoleCode: AppRoleCode | null = null,
): Promise<BorrowerCreateOptions> {
  "use cache: private";

  const supabase = await createClient();
  const { data: claimsData } = await supabase.auth.getClaims();
  const userId =
    typeof claimsData?.claims?.sub === "string" ? claimsData.claims.sub : null;

  const linkedCollectorId = await getLinkedCollectorId(supabase, userId);

  let collectorsQuery = supabase
    .from("collectors")
    .select("id, collector_no, full_name, is_active")
    .eq("is_active", true)
    .order("collector_no", { ascending: true });

  if (viewerRoleCode === "collector") {
    if (!linkedCollectorId) {
      return {
        collectors: [],
        linkedCollectorId: null,
        viewerIsCollector: true,
        canCreateLoan: false,
        canApprove: false,
      };
    }
    collectorsQuery = collectorsQuery.eq("id", linkedCollectorId);
  }

  const { data: collectors, error } = await collectorsQuery;
  if (error) throw new Error(error.message);

  const canCreateLoan = Boolean(
    viewerRoleCode &&
      (ADMIN_ROLES.has(viewerRoleCode) || viewerRoleCode === "manager"),
  );
  const canApprove = canCreateLoan;

  return {
    collectors: (collectors ?? []).map((row) => ({
      id: row.id,
      collectorNo: row.collector_no,
      fullName: row.full_name,
    })),
    linkedCollectorId,
    viewerIsCollector: viewerRoleCode === "collector",
    canCreateLoan,
    canApprove,
  };
}

export async function getBorrowers(
  viewerRoleCode: AppRoleCode | null = null,
): Promise<BorrowerRecord[]> {
  // Intentionally uncached: status changes (approve/reject) must show up on the
  // next router.refresh(). Private cache was serving stale Pending rows in dev.
  const supabase = await createClient();
  const userId = await getAuthUserId(supabase);
  const linkedCollectorId =
    viewerRoleCode === "collector"
      ? await getLinkedCollectorId(supabase, userId)
      : null;

  if (viewerRoleCode === "collector" && !linkedCollectorId) {
    return [];
  }

  let borrowersQuery = supabase
    .from("borrowers")
    .select(
      "id, account_no, first_name, middle_name, last_name, full_name, phone, address, area, status, collector_id, collectors(full_name)",
    )
    .order("account_no", { ascending: true });

  if (linkedCollectorId) {
    borrowersQuery = borrowersQuery.eq("collector_id", linkedCollectorId);
  }

  const [{ data: borrowers, error }, { data: loans }] = await Promise.all([
    borrowersQuery,
    supabase.from("loans").select("borrower_id, outstanding, status"),
  ]);

  if (error) throw new Error(error.message);

  const loansByBorrower = new Map<
    string,
    { outstanding: number; activeCount: number; forRenewal: boolean; overdue: boolean }
  >();

  for (const loan of loans ?? []) {
    const current = loansByBorrower.get(loan.borrower_id) ?? {
      outstanding: 0,
      activeCount: 0,
      forRenewal: false,
      overdue: false,
    };
    current.outstanding += Number(loan.outstanding ?? 0);
    if (loan.status !== "completed" && loan.status !== "cancelled") {
      current.activeCount += 1;
    }
    if (loan.status === "for_renewal") current.forRenewal = true;
    if (loan.status === "overdue") current.overdue = true;
    loansByBorrower.set(loan.borrower_id, current);
  }

  return (borrowers ?? []).map((row) => {
    const loanInfo = loansByBorrower.get(row.id);
    const collectorRelation = row.collectors as
      | { full_name: string }
      | { full_name: string }[]
      | null;
    const collector = Array.isArray(collectorRelation)
      ? collectorRelation[0]
      : collectorRelation;

    let status: BorrowerRecord["status"] = "Active";
    if (row.status === "pending") status = "Pending";
    else if (row.status === "rejected") status = "Rejected";
    else if (row.status === "inactive") status = "Inactive";
    else if (row.status === "overdue" || loanInfo?.overdue) status = "Overdue";

    return {
      id: row.id,
      accountNo: row.account_no,
      firstName: row.first_name ?? "",
      middleName: row.middle_name ?? "",
      lastName: row.last_name ?? "",
      fullName: row.full_name,
      mobile: row.phone ?? "—",
      address: row.address ?? "",
      area: row.area ?? "",
      loanStatus: (loanInfo?.activeCount ?? 0) > 0 ? "With Loan" : "No Loan",
      outstanding: loanInfo?.outstanding ?? 0,
      status,
      forRenewal: Boolean(loanInfo?.forRenewal),
      avatarColor: avatarColorFromId(row.id),
      collectorId: row.collector_id ?? null,
      collectorName: collector?.full_name ?? null,
    };
  });
}

function mapLoanStatus(status: string): LoanStatus {
  if (status === "completed") return "Completed";
  if (status === "overdue") return "Overdue";
  if (status === "for_renewal") return "For Renewal";
  return "Active";
}

function mapAccountHealth(status: string): AccountHealth {
  if (status === "completed" || status === "cancelled") return "Completed";
  if (status === "overdue") return "Delinquent";
  if (status === "for_renewal") return "For Renewal";
  if (status === "inactive") return "Inactive";
  return "Active";
}

function borrowerGroupHealth(accounts: BorrowerAccountItem[]): AccountHealth {
  if (accounts.some((a) => a.status === "Delinquent")) return "Delinquent";
  if (accounts.some((a) => a.status === "For Renewal")) return "For Renewal";
  if (accounts.some((a) => a.status === "Active")) return "Active";
  if (accounts.length > 0 && accounts.every((a) => a.status === "Completed")) return "Completed";
  if (accounts.some((a) => a.status === "Inactive")) return "Inactive";
  return "Inactive";
}

export async function getBorrowerAccountGroups(): Promise<BorrowerAccountGroup[]> {
  "use cache: private";
  cacheTag(BORROWERS_CACHE_TAG);

  const supabase = await createClient();
  const [{ data: borrowers, error }, { data: loans }] = await Promise.all([
    supabase
      .from("borrowers")
      .select(
        "id, account_no, full_name, phone, area, status, collector_id, collectors(full_name)",
      )
      .order("account_no", { ascending: true }),
    supabase
      .from("loans")
      .select(
        "id, loan_no, borrower_id, cycle_no, principal, weekly_due, outstanding, total_payable, income_amount, term_weeks, term_months, status, release_date, due_date",
      )
      .order("cycle_no", { ascending: true }),
  ]);

  if (error) throw new Error(error.message);

  const loansByBorrower = new Map<string, BorrowerAccountItem[]>();

  for (const loan of loans ?? []) {
    const cycleNo = Number(loan.cycle_no ?? 1);
    const isRenewed = cycleNo > 1;
    const item: BorrowerAccountItem = {
      id: loan.id,
      accountNo: `${loan.loan_no}`,
      loanNo: loan.loan_no,
      cycleNo,
      principal: Number(loan.principal ?? 0),
      weeklyDue: loan.weekly_due == null ? null : Number(loan.weekly_due),
      outstanding: Number(loan.outstanding ?? 0),
      totalPayable: loan.total_payable == null ? null : Number(loan.total_payable),
      incomeAmount: loan.income_amount == null ? null : Number(loan.income_amount),
      termWeeks: Number(loan.term_weeks ?? 12),
      termMonths: Number(loan.term_months ?? 3),
      isRenewed,
      isLatest: false,
      renewalLabel:
        cycleNo <= 1 ? "Original" : cycleNo === 2 ? "1st Renewal" : `${cycleNo - 1}th Renewal`,
      cycleLabel:
        cycleNo <= 1
          ? "Cycle 1 · First 3 months"
          : `Cycle ${cycleNo} · Latest renewal`,
      status: mapAccountHealth(loan.status),
      releaseDate: formatDisplayDate(loan.release_date),
      releaseDateIso: loan.release_date ?? "",
      dueDate: formatDisplayDate(loan.due_date),
    };

    const list = loansByBorrower.get(loan.borrower_id) ?? [];
    list.push(item);
    loansByBorrower.set(loan.borrower_id, list);
  }

  for (const list of loansByBorrower.values()) {
    if (list.length === 0) continue;
    const latestCycle = Math.max(...list.map((item) => item.cycleNo));
    for (const item of list) {
      item.isLatest = item.cycleNo === latestCycle;
      item.cycleLabel =
        item.cycleNo <= 1
          ? "Cycle 1 · First 3 months"
          : item.isLatest
            ? `Cycle ${item.cycleNo} · Latest renewal`
            : `Cycle ${item.cycleNo} · Renewal`;
    }
  }

  return (borrowers ?? []).map((row) => {
    const accounts = (loansByBorrower.get(row.id) ?? []).slice().sort((a, b) => a.cycleNo - b.cycleNo);
    const collectorRelation = row.collectors as
      | { full_name: string }
      | { full_name: string }[]
      | null;
    const collector = Array.isArray(collectorRelation)
      ? collectorRelation[0]
      : collectorRelation;

    const activeCount = accounts.filter((a) => a.status === "Active" || a.status === "For Renewal").length;
    const delinquentCount = accounts.filter((a) => a.status === "Delinquent").length;
    const renewedCount = accounts.filter((a) => a.isRenewed).length;
    const accountUnits = accounts.reduce(
      (sum, a) => sum + accountUnitsFromPrincipal(a.principal),
      0,
    );
    const activeAccountUnits = accounts.reduce(
      (sum, a) =>
        a.status === "Completed" ? sum : sum + accountUnitsFromPrincipal(a.principal),
      0,
    );

    return {
      id: row.id,
      accountNo: row.account_no,
      fullName: row.full_name,
      mobile: row.phone ?? "—",
      area: row.area ?? "—",
      collectorId: row.collector_id ?? null,
      collectorName: collector?.full_name ?? null,
      avatarColor: avatarColorFromId(row.id),
      accountCount: accounts.length,
      accountUnits,
      activeAccountUnits,
      activeCount,
      delinquentCount,
      renewedCount,
      totalPrincipal: accounts.reduce((sum, a) => sum + a.principal, 0),
      totalOutstanding: accounts.reduce((sum, a) => sum + a.outstanding, 0),
      health: borrowerGroupHealth(accounts),
      accounts,
    };
  });
}

export async function getBorrowerAccountGroup(
  borrowerId: string,
): Promise<BorrowerAccountGroup | null> {
  const id = String(borrowerId ?? "").trim();
  if (!id) return null;
  const groups = await getBorrowerAccountGroups();
  return groups.find((group) => group.id === id) ?? null;
}

export async function getBorrower(
  borrowerId: string,
): Promise<BorrowerRecord | null> {
  const id = String(borrowerId ?? "").trim();
  if (!id) return null;
  const borrowers = await getBorrowers();
  return borrowers.find((borrower) => borrower.id === id) ?? null;
}

export async function getLoans(): Promise<LoanRecord[]> {
  "use cache: private";

  const supabase = await createClient();
  const [{ data, error }, { data: payments }] = await Promise.all([
    supabase
      .from("loans")
      .select(
        "id, loan_no, principal, weekly_due, term_weeks, term_months, release_date, outstanding, total_payable, status, cycle_no, borrowers(account_no, full_name), collectors(full_name)",
      )
      .order("loan_no", { ascending: true }),
    supabase
      .from("loan_payments")
      .select("loan_id, week_no, paid_on, amount")
      .not("paid_on", "is", null),
  ]);

  if (error) throw new Error(error.message);

  const paymentStats = new Map<
    string,
    { recent: string | null; first: string | null; weeksPaid: number }
  >();

  for (const payment of payments ?? []) {
    if (!payment.paid_on) continue;
    const current = paymentStats.get(payment.loan_id) ?? {
      recent: null,
      first: null,
      weeksPaid: 0,
    };
    current.weeksPaid += 1;
    if (!current.first || payment.paid_on < current.first) current.first = payment.paid_on;
    if (!current.recent || payment.paid_on > current.recent) current.recent = payment.paid_on;
    paymentStats.set(payment.loan_id, current);
  }

  return (data ?? []).map((row) => {
    const borrowerRelation = row.borrowers as
      | { account_no: string; full_name: string }
      | { account_no: string; full_name: string }[]
      | null;
    const borrower = Array.isArray(borrowerRelation)
      ? borrowerRelation[0]
      : borrowerRelation;

    const collectorRelation = row.collectors as
      | { full_name: string }
      | { full_name: string }[]
      | null;
    const collector = Array.isArray(collectorRelation)
      ? collectorRelation[0]
      : collectorRelation;

    const principal = Number(row.principal ?? 0);
    const balance = Number(row.outstanding ?? 0);
    const totalPayable = Number(row.total_payable ?? principal);
    const termWeeks = Number(row.term_weeks ?? 12);
    const progress =
      totalPayable > 0
        ? Math.max(0, Math.min(100, Math.round(((totalPayable - balance) / totalPayable) * 100)))
        : row.status === "completed"
          ? 100
          : 0;

    const cycleNo = Number(row.cycle_no ?? 1);
    const loanType =
      cycleNo <= 1 ? "New" : cycleNo === 2 ? "Renewal" : "Reloan";

    const stats = paymentStats.get(row.id);
    const weeksPaid = stats?.weeksPaid ?? 0;
    const recentPaymentDate = stats?.recent ?? null;
    const cycleStart = stats?.first ?? row.release_date ?? null;
    const expectedFullyPaidIso = addWeeksToDate(cycleStart, Math.max(termWeeks - 1, 0));

    const weeksRemaining =
      row.status === "completed" || balance <= 0.009
        ? 0
        : Math.max(0, termWeeks - weeksPaid);

    return {
      id: row.id,
      loanNo: row.loan_no,
      accountNo: borrower?.account_no ?? "—",
      borrowerName: borrower?.full_name ?? "Unknown borrower",
      principal,
      termMonths: Number(row.term_months ?? 3),
      termWeeks,
      releaseDate: formatDisplayDate(row.release_date),
      recentPaymentDate: formatDisplayDate(recentPaymentDate),
      expectedFullyPaidDate: formatDisplayDate(expectedFullyPaidIso),
      weeksRemaining,
      weeksPaid,
      balance,
      progress,
      status: mapLoanStatus(row.status),
      loanType,
      collector: collector?.full_name ?? "—",
      avatarColor: avatarColorFromId(row.id),
    };
  });
}

function todayIsoLocal() {
  const now = new Date();
  const year = now.getFullYear();
  const month = String(now.getMonth() + 1).padStart(2, "0");
  const day = String(now.getDate()).padStart(2, "0");
  return `${year}-${month}-${day}`;
}

export async function getCollectionBoard(
  viewerRoleCode: AppRoleCode | null = null,
): Promise<CollectionBoard> {
  "use cache: private";

  const supabase = await createClient();
  const todayIso = todayIsoLocal();
  const userId = await getAuthUserId(supabase);
  const linkedCollectorId =
    viewerRoleCode === "collector"
      ? await getLinkedCollectorId(supabase, userId)
      : null;

  if (viewerRoleCode === "collector" && !linkedCollectorId) {
    return { collectors: [], loans: [], todayIso };
  }

  let collectorsQuery = supabase
    .from("collectors")
    .select("id, collector_no, full_name, area, is_active")
    .order("collector_no", { ascending: true });
  let loansQuery = supabase
    .from("loans")
    .select(
      "id, loan_no, principal, weekly_due, term_weeks, outstanding, status, collector_id, borrowers(account_no, full_name), collectors(id, full_name)",
    )
    .not("status", "in", "(completed,cancelled)")
    .order("loan_no", { ascending: true });

  if (linkedCollectorId) {
    collectorsQuery = collectorsQuery.eq("id", linkedCollectorId);
    loansQuery = loansQuery.eq("collector_id", linkedCollectorId);
  }

  const [{ data: collectors, error: collectorsError }, { data: loans, error: loansError }, { data: payments }] =
    await Promise.all([
      collectorsQuery,
      loansQuery,
      supabase.from("loan_payments").select("loan_id, week_no, amount, paid_on"),
    ]);

  if (collectorsError) throw new Error(collectorsError.message);
  if (loansError) throw new Error(loansError.message);

  const paymentsByLoan = new Map<
    string,
    Array<{ week_no: number; amount: number; paid_on: string | null }>
  >();

  for (const payment of payments ?? []) {
    const list = paymentsByLoan.get(payment.loan_id) ?? [];
    list.push({
      week_no: Number(payment.week_no),
      amount: Number(payment.amount ?? 0),
      paid_on: payment.paid_on,
    });
    paymentsByLoan.set(payment.loan_id, list);
  }

  const collectionLoans: CollectionLoanItem[] = [];

  for (const row of loans ?? []) {
    const borrowerRelation = row.borrowers as
      | { account_no: string; full_name: string }
      | { account_no: string; full_name: string }[]
      | null;
    const borrower = Array.isArray(borrowerRelation)
      ? borrowerRelation[0]
      : borrowerRelation;

    const collectorRelation = row.collectors as
      | { id: string; full_name: string }
      | { id: string; full_name: string }[]
      | null;
    const collector = Array.isArray(collectorRelation)
      ? collectorRelation[0]
      : collectorRelation;

    const collectorId = row.collector_id ?? collector?.id ?? "";
    if (!collectorId) continue;

    const termWeeks = Math.max(1, Math.min(52, Number(row.term_weeks ?? 12)));
    const loanPayments = paymentsByLoan.get(row.id) ?? [];
    const dated = loanPayments
      .filter((payment) => payment.paid_on)
      .sort((a, b) => a.week_no - b.week_no);
    const weeksPaid = dated.length;
    const paidWeekNos = new Set(dated.map((payment) => payment.week_no));

    let nextWeekNo: number | null = null;
    for (let week = 1; week <= termWeeks; week += 1) {
      if (!paidWeekNos.has(week)) {
        nextWeekNo = week;
        break;
      }
    }

    const lastPaid = dated.at(-1)?.paid_on ?? null;
    const weeklyDue = Number(row.weekly_due ?? 0);

    collectionLoans.push({
      id: row.id,
      loanNo: row.loan_no,
      accountNo: borrower?.account_no ?? "—",
      borrowerName: borrower?.full_name ?? "Unknown borrower",
      principal: Number(row.principal ?? 0),
      weeklyDue,
      outstanding: Number(row.outstanding ?? 0),
      termWeeks,
      weeksPaid,
      nextWeekNo,
      lastPaidOn: formatDisplayDate(lastPaid),
      status: mapLoanStatus(row.status),
      avatarColor: avatarColorFromId(row.id),
      collectorId,
      collectorName: collector?.full_name ?? "—",
    });
  }

  const collectorTabs: CollectionCollectorTab[] = (collectors ?? [])
    .filter((collector) => collector.is_active)
    .map((collector) => {
      const loansForCollector = collectionLoans.filter(
        (loan) => loan.collectorId === collector.id,
      );
      const dueLoans = loansForCollector.filter((loan) => loan.nextWeekNo !== null);
      const collectedToday = (payments ?? [])
        .filter((payment) => {
          if (payment.paid_on !== todayIso) return false;
          return loansForCollector.some((loan) => loan.id === payment.loan_id);
        })
        .reduce((sum, payment) => sum + Number(payment.amount ?? 0), 0);

      return {
        id: collector.id,
        collectorNo: collector.collector_no,
        fullName: collector.full_name,
        area: collector.area ?? "—",
        avatarColor: avatarColorFromId(collector.id),
        activeLoans: loansForCollector.length,
        dueCount: dueLoans.length,
        dueAmount: dueLoans.reduce((sum, loan) => sum + loan.weeklyDue, 0),
        collectedToday,
      };
    });

  // Keep inactive collectors that still have open loans visible.
  const activeIds = new Set(collectorTabs.map((collector) => collector.id));
  for (const loan of collectionLoans) {
    if (activeIds.has(loan.collectorId)) continue;
    const source = (collectors ?? []).find((row) => row.id === loan.collectorId);
    if (!source) continue;
    const loansForCollector = collectionLoans.filter(
      (item) => item.collectorId === loan.collectorId,
    );
    const dueLoans = loansForCollector.filter((item) => item.nextWeekNo !== null);
    collectorTabs.push({
      id: source.id,
      collectorNo: source.collector_no,
      fullName: source.full_name,
      area: source.area ?? "—",
      avatarColor: avatarColorFromId(source.id),
      activeLoans: loansForCollector.length,
      dueCount: dueLoans.length,
      dueAmount: dueLoans.reduce((sum, item) => sum + item.weeklyDue, 0),
      collectedToday: 0,
    });
    activeIds.add(source.id);
  }

  collectorTabs.sort((a, b) => a.collectorNo.localeCompare(b.collectorNo));

  return {
    collectors: collectorTabs,
    loans: collectionLoans,
    todayIso,
  };
}

export async function getNewRenewalPageData(
  viewerRoleCode: AppRoleCode | null = null,
): Promise<NewRenewalPageData> {
  "use cache: private";
  cacheTag(BORROWERS_CACHE_TAG);

  const supabase = await createClient();
  const { data: claimsData } = await supabase.auth.getClaims();
  const userId =
    typeof claimsData?.claims?.sub === "string" ? claimsData.claims.sub : null;

  const [
    { data: collectors, error: collectorsError },
    { data: loans, error: loansError },
    { data: payments },
    linkedCollector,
    { data: pendingRows, error: pendingError },
  ] = await Promise.all([
      supabase
        .from("collectors")
        .select("id, collector_no, full_name, is_active")
        .eq("is_active", true)
        .order("collector_no", { ascending: true }),
      supabase
        .from("loans")
        .select(
          "id, loan_no, principal, weekly_due, term_weeks, outstanding, status, collector_id, borrowers(account_no, full_name), collectors(id, full_name)",
        )
        .not("status", "in", "(completed,cancelled)")
        .order("loan_no", { ascending: true }),
      supabase.from("loan_payments").select("loan_id, week_no, paid_on"),
      userId
        ? supabase
            .from("collectors")
            .select("id")
            .eq("profile_id", userId)
            .eq("is_active", true)
            .maybeSingle()
        : Promise.resolve({ data: null, error: null }),
      supabase
        .from("borrowers")
        .select(
          "id, account_no, full_name, phone, area, address, collector_id, created_at, collectors(full_name)",
        )
        .eq("status", "pending")
        .order("created_at", { ascending: false }),
    ]);

  if (collectorsError) throw new Error(collectorsError.message);
  if (loansError) throw new Error(loansError.message);
  if (pendingError) throw new Error(pendingError.message);

  const weeksPaidByLoan = new Map<string, number>();
  for (const payment of payments ?? []) {
    if (!payment.paid_on) continue;
    weeksPaidByLoan.set(
      payment.loan_id,
      (weeksPaidByLoan.get(payment.loan_id) ?? 0) + 1,
    );
  }

  const renewalCandidates: RenewalCandidate[] = [];

  for (const row of loans ?? []) {
    const borrowerRelation = row.borrowers as
      | { account_no: string; full_name: string }
      | { account_no: string; full_name: string }[]
      | null;
    const borrower = Array.isArray(borrowerRelation)
      ? borrowerRelation[0]
      : borrowerRelation;

    const collectorRelation = row.collectors as
      | { id: string; full_name: string }
      | { id: string; full_name: string }[]
      | null;
    const collector = Array.isArray(collectorRelation)
      ? collectorRelation[0]
      : collectorRelation;

    const termWeeks = Math.max(1, Math.min(52, Number(row.term_weeks ?? 12)));
    const weeksPaid = weeksPaidByLoan.get(row.id) ?? 0;
    const outstanding = Number(row.outstanding ?? 0);
    const weeksRemaining =
      outstanding <= 0.009 ? 0 : Math.max(0, termWeeks - weeksPaid);

    const nearlyDone =
      weeksRemaining >= 1 && weeksRemaining <= RENEWAL_MAX_PAYMENTS_LEFT;
    const marked = row.status === "for_renewal";

    if (!nearlyDone && !marked) continue;

    renewalCandidates.push({
      loanId: row.id,
      loanNo: row.loan_no,
      accountNo: borrower?.account_no ?? "—",
      borrowerName: borrower?.full_name ?? "Unknown borrower",
      collectorId: row.collector_id ?? collector?.id ?? "",
      collectorName: collector?.full_name ?? "—",
      weeksPaid,
      weeksRemaining,
      termWeeks,
      outstanding,
      weeklyDue: Number(row.weekly_due ?? 0),
      status: mapLoanStatus(row.status),
      avatarColor: avatarColorFromId(row.id),
    });
  }

  renewalCandidates.sort((a, b) => {
    if (a.weeksRemaining !== b.weeksRemaining) {
      return a.weeksRemaining - b.weeksRemaining;
    }
    return a.borrowerName.localeCompare(b.borrowerName);
  });

  const collectorOptions: CollectorOption[] = (collectors ?? []).map((row) => ({
    id: row.id,
    collectorNo: row.collector_no,
    fullName: row.full_name,
  }));

  const pendingBorrowers: PendingBorrower[] = (pendingRows ?? []).map((row) => {
    const collectorRelation = row.collectors as
      | { full_name: string }
      | { full_name: string }[]
      | null;
    const collector = Array.isArray(collectorRelation)
      ? collectorRelation[0]
      : collectorRelation;

    return {
      id: row.id,
      accountNo: row.account_no,
      fullName: row.full_name,
      mobile: row.phone ?? "—",
      area: row.area ?? "—",
      address: row.address ?? "—",
      collectorId: row.collector_id,
      collectorName: collector?.full_name ?? "—",
      createdAt: formatDisplayDate(
        typeof row.created_at === "string" ? row.created_at.slice(0, 10) : null,
      ),
      avatarColor: avatarColorFromId(row.id),
    };
  });

  const viewerCanApprove = Boolean(
    viewerRoleCode &&
      (ADMIN_ROLES.has(viewerRoleCode) || viewerRoleCode === "manager"),
  );
  const viewerIsCollector = viewerRoleCode === "collector";

  return {
    collectors: collectorOptions,
    renewalCandidates,
    pendingBorrowers,
    linkedCollectorId: linkedCollector.data?.id ?? null,
    viewerCanApprove,
    viewerIsCollector,
  };
}

function shiftIsoDays(isoDate: string, days: number) {
  const date = new Date(`${isoDate}T00:00:00`);
  date.setDate(date.getDate() + days);
  const year = date.getFullYear();
  const month = String(date.getMonth() + 1).padStart(2, "0");
  const day = String(date.getDate()).padStart(2, "0");
  return `${year}-${month}-${day}`;
}

function formatDashboardWhen(isoDate: string, todayIso: string) {
  if (isoDate === todayIso) return "Today";
  if (isoDate === shiftIsoDays(todayIso, -1)) return "Yesterday";
  const date = new Date(`${isoDate}T00:00:00`);
  if (Number.isNaN(date.getTime())) return isoDate;
  return date.toLocaleDateString("en-US", { month: "short", day: "numeric" });
}

function daysBetweenIso(fromIso: string, toIso: string) {
  const from = new Date(`${fromIso}T00:00:00`).getTime();
  const to = new Date(`${toIso}T00:00:00`).getTime();
  if (Number.isNaN(from) || Number.isNaN(to)) return 0;
  return Math.round((to - from) / 86_400_000);
}

export async function getDashboardData(): Promise<DashboardData> {
  "use cache: private";

  const supabase = await createClient();
  const todayIso = todayIsoLocal();
  const yesterdayIso = shiftIsoDays(todayIso, -1);
  const trendStartIso = shiftIsoDays(todayIso, -13);

  const [{ data: loans, error: loansError }, { data: payments, error: paymentsError }] =
    await Promise.all([
      supabase
        .from("loans")
        .select(
          "id, loan_no, principal, outstanding, status, cycle_no, term_weeks, release_date, borrowers(account_no, full_name)",
        )
        .order("release_date", { ascending: false }),
      supabase
        .from("loan_payments")
        .select(
          "id, loan_id, week_no, amount, paid_on, loans(loan_no, release_date, status, borrowers(account_no, full_name))",
        )
        .order("paid_on", { ascending: false }),
    ]);

  if (loansError) throw new Error(loansError.message);
  if (paymentsError) throw new Error(paymentsError.message);

  const loanRows = loans ?? [];
  const paymentRows = payments ?? [];

  let activeLoans = 0;
  let overdueAccounts = 0;
  let totalOutstanding = 0;
  let totalDisbursed = 0;
  let totalAccountUnits = 0;
  let activeAccountUnits = 0;

  const loanById = new Map<
    string,
    {
      releaseDate: string | null;
      termWeeks: number;
      status: string;
    }
  >();

  for (const loan of loanRows) {
    const principal = Number(loan.principal ?? 0);
    const outstanding = Number(loan.outstanding ?? 0);
    const units = accountUnitsFromPrincipal(principal);
    const cancelled = loan.status === "cancelled";
    const completed = loan.status === "completed";

    if (!cancelled) {
      totalDisbursed += principal;
      totalAccountUnits += units;
    }

    if (!cancelled && !completed) {
      activeLoans += 1;
      totalOutstanding += outstanding;
      activeAccountUnits += units;
    }

    if (loan.status === "overdue") overdueAccounts += 1;

    loanById.set(loan.id, {
      releaseDate: loan.release_date ?? null,
      termWeeks: Math.max(1, Math.min(52, Number(loan.term_weeks ?? 12))),
      status: loan.status,
    });
  }

  let todayCollection = 0;
  let yesterdayCollection = 0;
  let totalCollections = 0;
  const trendMap = new Map<string, number>();
  for (let i = 0; i < 14; i += 1) {
    trendMap.set(shiftIsoDays(trendStartIso, i), 0);
  }

  type DueBucket = "onTime" | "late1to7" | "late8to30" | "over30";
  const dueBuckets: Record<DueBucket, number> = {
    onTime: 0,
    late1to7: 0,
    late8to30: 0,
    over30: 0,
  };

  const recentCollections: DashboardTransaction[] = [];

  for (const payment of paymentRows) {
    const amount = Number(payment.amount ?? 0);
    const paidOn = payment.paid_on;

    if (paidOn) {
      totalCollections += amount;
      if (paidOn === todayIso) todayCollection += amount;
      if (paidOn === yesterdayIso) yesterdayCollection += amount;
      if (trendMap.has(paidOn)) {
        trendMap.set(paidOn, (trendMap.get(paidOn) ?? 0) + amount);
      }

      const loanRelation = payment.loans as
        | {
            loan_no: string;
            release_date: string | null;
            status: string;
            borrowers:
              | { account_no: string; full_name: string }
              | { account_no: string; full_name: string }[]
              | null;
          }
        | {
            loan_no: string;
            release_date: string | null;
            status: string;
            borrowers:
              | { account_no: string; full_name: string }
              | { account_no: string; full_name: string }[]
              | null;
          }[]
        | null;
      const loan = Array.isArray(loanRelation) ? loanRelation[0] : loanRelation;
      const borrowerRelation = loan?.borrowers ?? null;
      const borrower = Array.isArray(borrowerRelation)
        ? borrowerRelation[0]
        : borrowerRelation;

      if (recentCollections.length < 12) {
        recentCollections.push({
          id: `pay-${payment.id}`,
          when: formatDashboardWhen(paidOn, todayIso),
          sortKey: paidOn,
          type: "Collection",
          borrower: borrower?.full_name ?? "Unknown borrower",
          account: borrower?.account_no ?? loan?.loan_no ?? "—",
          amount,
          method: "—",
          status: "Posted",
        });
      }
    }

    const loanMeta = loanById.get(payment.loan_id);
    if (!loanMeta || loanMeta.status === "cancelled") continue;

    const releaseDate = loanMeta.releaseDate;
    if (!releaseDate) continue;

    const expectedIso = addWeeksToDate(releaseDate, Math.max(0, Number(payment.week_no) - 1));
    if (!expectedIso) continue;

    // Only score installments that are due (or already paid).
    if (!paidOn && expectedIso > todayIso) continue;

    const compareDate = paidOn ?? todayIso;
    const lateDays = daysBetweenIso(expectedIso, compareDate);

    if (lateDays <= 0) dueBuckets.onTime += 1;
    else if (lateDays <= 7) dueBuckets.late1to7 += 1;
    else if (lateDays <= 30) dueBuckets.late8to30 += 1;
    else dueBuckets.over30 += 1;
  }

  const dueCount =
    dueBuckets.onTime + dueBuckets.late1to7 + dueBuckets.late8to30 + dueBuckets.over30;
  const pct = (count: number) =>
    dueCount === 0 ? 0 : Math.round((count / dueCount) * 1000) / 10;

  const collectionTrend = Array.from({ length: 14 }, (_, index) =>
    trendMap.get(shiftIsoDays(trendStartIso, index)) ?? 0,
  );
  const collectionTrendPeak = Math.max(0, ...collectionTrend);

  const releaseTransactions: DashboardTransaction[] = loanRows
    .filter((loan) => loan.release_date && loan.status !== "cancelled")
    .slice(0, 20)
    .map((loan) => {
      const borrowerRelation = loan.borrowers as
        | { account_no: string; full_name: string }
        | { account_no: string; full_name: string }[]
        | null;
      const borrower = Array.isArray(borrowerRelation)
        ? borrowerRelation[0]
        : borrowerRelation;
      const cycleNo = Number(loan.cycle_no ?? 1);
      const releaseDate = loan.release_date as string;
      return {
        id: `loan-${loan.id}`,
        when: formatDashboardWhen(releaseDate, todayIso),
        sortKey: releaseDate,
        type: cycleNo > 1 ? ("Renewal" as const) : ("Release" as const),
        borrower: borrower?.full_name ?? "Unknown borrower",
        account: borrower?.account_no ?? loan.loan_no,
        amount: Number(loan.principal ?? 0),
        method: "—",
        status: "Posted",
      };
    });

  const recentTransactions = [...recentCollections, ...releaseTransactions]
    .sort((a, b) => {
      if (a.sortKey === b.sortKey) return a.type.localeCompare(b.type);
      return a.sortKey < b.sortKey ? 1 : -1;
    })
    .slice(0, 8);

  return {
    activeLoans,
    totalOutstanding,
    todayCollection,
    yesterdayCollection,
    overdueAccounts,
    collectionTrend,
    collectionTrendPeak,
    repayment: {
      onTimePct: pct(dueBuckets.onTime),
      late1to7Pct: pct(dueBuckets.late1to7),
      late8to30Pct: pct(dueBuckets.late8to30),
      over30Pct: pct(dueBuckets.over30),
      dueCount,
    },
    recentTransactions,
    portfolio: {
      totalAccounts: totalAccountUnits,
      activeAccounts: activeAccountUnits,
      inactiveAccounts: Math.max(0, totalAccountUnits - activeAccountUnits),
      totalDisbursed,
      totalCollections,
      outstandingBalance: totalOutstanding,
    },
  };
}
