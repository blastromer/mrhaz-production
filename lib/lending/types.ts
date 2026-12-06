export type CollectorStatus = "Active" | "On Leave" | "Inactive";

export type CollectionDay =
  | "Monday"
  | "Tuesday"
  | "Wednesday"
  | "Thursday"
  | "Friday"
  | "Saturday"
  | "Sunday";

export const COLLECTION_DAYS: CollectionDay[] = [
  "Monday",
  "Tuesday",
  "Wednesday",
  "Thursday",
  "Friday",
  "Saturday",
  "Sunday",
];

export type CollectorRecord = {
  id: string;
  collectorNo: string;
  fullName: string;
  mobile: string;
  email: string;
  area: string;
  collectionDay: CollectionDay | null;
  assignedAccounts: number;
  activeLoans: number;
  totalCollected: number;
  status: CollectorStatus;
  avatarColor: string;
  /** Linked auth profile for collector login, if provisioned. */
  profileId: string | null;
  hasLogin: boolean;
};

export type BorrowerLoanStatus = "With Loan" | "No Loan";
export type BorrowerStatus = "Active" | "Overdue" | "Inactive" | "Pending" | "Rejected";

export type BorrowerRecord = {
  id: string;
  accountNo: string;
  firstName: string;
  middleName: string;
  lastName: string;
  fullName: string;
  mobile: string;
  address: string;
  area: string;
  loanStatus: BorrowerLoanStatus;
  outstanding: number;
  status: BorrowerStatus;
  forRenewal: boolean;
  avatarColor: string;
  collectorId: string | null;
  collectorName: string | null;
};

export type LoanStatus = "Active" | "For Renewal" | "Overdue" | "Completed";
export type LoanType = "New" | "Renewal" | "Reloan";

export type AccountHealth = "Active" | "Inactive" | "Delinquent" | "Completed" | "For Renewal";

export type BorrowerAccountItem = {
  id: string;
  accountNo: string;
  loanNo: string;
  cycleNo: number;
  principal: number;
  weeklyDue: number | null;
  outstanding: number;
  totalPayable: number | null;
  incomeAmount: number | null;
  termWeeks: number;
  termMonths: number;
  isRenewed: boolean;
  isLatest: boolean;
  renewalLabel: string;
  cycleLabel: string;
  status: AccountHealth;
  releaseDate: string;
  releaseDateIso: string;
  dueDate: string;
};

/** One account unit = ₱5,000 principal (Jenny schedule). */
export const ACCOUNT_UNIT_PRINCIPAL = 5000;

export function accountUnitsFromPrincipal(principal: number) {
  if (!Number.isFinite(principal) || principal <= 0) return 0;
  return Math.max(1, Math.round(principal / ACCOUNT_UNIT_PRINCIPAL));
}

export type BorrowerAccountGroup = {
  id: string;
  accountNo: string;
  fullName: string;
  mobile: string;
  area: string;
  collectorId: string | null;
  collectorName: string | null;
  avatarColor: string;
  /** Number of loan cycles under this borrower. */
  accountCount: number;
  /** Total ₱5,000 account units across all cycles. */
  accountUnits: number;
  /** Active (non-completed) ₱5,000 account units. */
  activeAccountUnits: number;
  activeCount: number;
  delinquentCount: number;
  renewedCount: number;
  totalPrincipal: number;
  totalOutstanding: number;
  health: AccountHealth;
  accounts: BorrowerAccountItem[];
};

export type LoanRecord = {
  id: string;
  loanNo: string;
  accountNo: string;
  borrowerName: string;
  principal: number;
  termMonths: number;
  termWeeks: number;
  releaseDate: string;
  recentPaymentDate: string;
  expectedFullyPaidDate: string;
  weeksRemaining: number;
  weeksPaid: number;
  balance: number;
  progress: number;
  status: LoanStatus;
  loanType: LoanType;
  collector: string;
  avatarColor: string;
};

export type LoanDbStatus =
  | "active"
  | "completed"
  | "overdue"
  | "for_renewal"
  | "cancelled";

export type LoanPaymentEditRow = {
  weekNo: number;
  amount: number;
  paidOn: string;
};

export type LoanEditData = {
  id: string;
  loanNo: string;
  accountNo: string;
  borrowerName: string;
  principal: number;
  weeklyDue: number;
  termWeeks: number;
  termMonths: number;
  releaseDate: string;
  dueDate: string;
  outstanding: number;
  totalPayable: number;
  status: LoanDbStatus;
  avatarColor: string;
  payments: LoanPaymentEditRow[];
};

export type CollectionLoanItem = {
  id: string;
  loanNo: string;
  accountNo: string;
  borrowerName: string;
  principal: number;
  weeklyDue: number;
  outstanding: number;
  termWeeks: number;
  weeksPaid: number;
  nextWeekNo: number | null;
  lastPaidOn: string;
  status: LoanStatus;
  avatarColor: string;
  collectorId: string;
  collectorName: string;
};

export type CollectionCollectorTab = {
  id: string;
  collectorNo: string;
  fullName: string;
  area: string;
  avatarColor: string;
  activeLoans: number;
  dueCount: number;
  dueAmount: number;
  collectedToday: number;
};

export type CollectionBoard = {
  collectors: CollectionCollectorTab[];
  loans: CollectionLoanItem[];
  todayIso: string;
};

export type RenewalCandidate = {
  loanId: string;
  loanNo: string;
  accountNo: string;
  borrowerName: string;
  collectorId: string;
  collectorName: string;
  weeksPaid: number;
  weeksRemaining: number;
  termWeeks: number;
  outstanding: number;
  weeklyDue: number;
  status: LoanStatus;
  avatarColor: string;
};

export type CollectorOption = {
  id: string;
  collectorNo: string;
  fullName: string;
};

export type PendingBorrower = {
  id: string;
  accountNo: string;
  fullName: string;
  mobile: string;
  area: string;
  address: string;
  collectorId: string | null;
  collectorName: string;
  createdAt: string;
  avatarColor: string;
};

export type NewRenewalPageData = {
  collectors: CollectorOption[];
  renewalCandidates: RenewalCandidate[];
  pendingBorrowers: PendingBorrower[];
  linkedCollectorId: string | null;
  viewerCanApprove: boolean;
  viewerIsCollector: boolean;
};

export type BorrowerCreateOptions = {
  collectors: CollectorOption[];
  linkedCollectorId: string | null;
  viewerIsCollector: boolean;
  canCreateLoan: boolean;
  canApprove: boolean;
};

export type DashboardTransaction = {
  id: string;
  when: string;
  sortKey: string;
  type: "Collection" | "Release" | "Renewal";
  borrower: string;
  account: string;
  amount: number;
  method: string;
  status: string;
};

export type DashboardData = {
  activeLoans: number;
  totalOutstanding: number;
  todayCollection: number;
  yesterdayCollection: number;
  overdueAccounts: number;
  collectionTrend: number[];
  collectionTrendPeak: number;
  repayment: {
    onTimePct: number;
    late1to7Pct: number;
    late8to30Pct: number;
    over30Pct: number;
    dueCount: number;
  };
  recentTransactions: DashboardTransaction[];
  portfolio: {
    totalAccounts: number;
    activeAccounts: number;
    inactiveAccounts: number;
    totalDisbursed: number;
    totalCollections: number;
    outstandingBalance: number;
  };
};

export function avatarColorFromId(id: string) {
  const colors = [
    "#0F766E",
    "#16A34A",
    "#7C3AED",
    "#EA580C",
    "#2563EB",
    "#DB2777",
    "#0891B2",
    "#CA8A04",
  ];
  let hash = 0;
  for (let i = 0; i < id.length; i += 1) {
    hash = (hash * 31 + id.charCodeAt(i)) >>> 0;
  }
  return colors[hash % colors.length];
}

export function formatDisplayDate(value: string | null | undefined) {
  if (!value) return "—";
  const date = new Date(`${value}T00:00:00`);
  if (Number.isNaN(date.getTime())) return value;
  return date.toLocaleDateString("en-US", {
    month: "short",
    day: "2-digit",
    year: "numeric",
  });
}

export function addWeeksToDate(value: string | null | undefined, weeks: number) {
  if (!value) return null;
  const date = new Date(`${value}T00:00:00`);
  if (Number.isNaN(date.getTime())) return null;
  date.setDate(date.getDate() + weeks * 7);
  return date.toISOString().slice(0, 10);
}
