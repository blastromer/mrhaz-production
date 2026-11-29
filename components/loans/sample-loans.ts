export type LoanStatus = "Active" | "For Renewal" | "Overdue" | "Completed";
export type LoanType = "New" | "Renewal" | "Reloan";

export type LoanRecord = {
  id: string;
  loanNo: string;
  accountNo: string;
  borrowerName: string;
  principal: number;
  termMonths: number;
  releaseDate: string;
  dueDate: string;
  balance: number;
  progress: number;
  status: LoanStatus;
  loanType: LoanType;
  collector: string;
  avatarColor: string;
};

const FIRST_NAMES = [
  "Juan",
  "Maria",
  "Pedro",
  "Ana",
  "Carlo",
  "Liza",
  "Ramon",
  "Grace",
  "Mark",
  "Sofia",
  "Jose",
  "Elena",
  "Paolo",
  "Nina",
  "Rico",
  "Clara",
  "Ben",
  "Tina",
  "Leo",
  "Mia",
];

const LAST_NAMES = [
  "Dela Cruz",
  "Santos",
  "Reyes",
  "Lopez",
  "Mendoza",
  "Garcia",
  "Torres",
  "Villanueva",
  "Ramos",
  "Cruz",
  "Bautista",
  "Flores",
  "Gonzales",
  "Navarro",
];

const COLLECTORS = ["Ana Reyes", "Ben Santos"];

const AVATAR_COLORS = [
  "#0F766E",
  "#16A34A",
  "#7C3AED",
  "#EA580C",
  "#2563EB",
  "#DB2777",
  "#0891B2",
  "#CA8A04",
];

const TERMS = [1, 2, 3, 4, 5, 6];
const TYPES: LoanType[] = ["New", "Renewal", "Reloan"];

function padLoan(n: number) {
  return `LN-${String(n).padStart(4, "0")}`;
}

function padAccount(n: number) {
  return `BR-${String(n).padStart(4, "0")}`;
}

function monthLabel(monthIndex: number, year: number) {
  const months = [
    "Jan",
    "Feb",
    "Mar",
    "Apr",
    "May",
    "Jun",
    "Jul",
    "Aug",
    "Sep",
    "Oct",
    "Nov",
    "Dec",
  ];
  return `${months[monthIndex]} 01, ${year}`;
}

function statusForIndex(n: number): LoanStatus {
  // 56 loans: 35 Active, 3 For Renewal, 6 Overdue, 12 Completed
  if (n <= 35) return "Active";
  if (n <= 38) return "For Renewal";
  if (n <= 44) return "Overdue";
  return "Completed";
}

/** Sample loans: 44 current + 12 completed = 56. */
export const SAMPLE_LOANS: LoanRecord[] = Array.from({ length: 56 }, (_, index) => {
  const n = index + 1;
  const first = FIRST_NAMES[index % FIRST_NAMES.length];
  const last = LAST_NAMES[Math.floor(index / FIRST_NAMES.length) % LAST_NAMES.length];
  const status = statusForIndex(n);
  const termMonths = TERMS[index % TERMS.length];
  const principal = 3000 + ((n * 350) % 12000);
  const progress =
    status === "Completed"
      ? 100
      : status === "For Renewal"
        ? 88 + (n % 8)
        : status === "Overdue"
          ? 20 + (n % 35)
          : 15 + ((n * 7) % 70);
  const balance =
    status === "Completed" ? 0 : Math.round(principal * ((100 - Math.min(progress, 99)) / 100));

  const releaseMonth = n % 12;
  const releaseYear = 2025 + (n % 2);
  const dueMonth = (releaseMonth + termMonths) % 12;
  const dueYear = releaseYear + Math.floor((releaseMonth + termMonths) / 12);

  return {
    id: `loan-${n}`,
    loanNo: padLoan(n),
    accountNo: padAccount(((n - 1) % 70) + 1),
    borrowerName: `${first} ${last}`,
    principal,
    termMonths,
    releaseDate: monthLabel(releaseMonth, releaseYear),
    dueDate: monthLabel(dueMonth, dueYear),
    balance,
    progress: Math.min(progress, 100),
    status,
    loanType: TYPES[index % TYPES.length],
    collector: COLLECTORS[index % COLLECTORS.length],
    avatarColor: AVATAR_COLORS[index % AVATAR_COLORS.length],
  };
});

export function loanInitials(name: string) {
  return name
    .split(/\s+/)
    .slice(0, 2)
    .map((part) => part[0]?.toUpperCase() ?? "")
    .join("");
}

export function summarizeLoans(loans: LoanRecord[]) {
  const active = loans.filter((l) => l.status === "Active").length;
  const forRenewal = loans.filter((l) => l.status === "For Renewal").length;
  const overdue = loans.filter((l) => l.status === "Overdue").length;
  const completed = loans.filter((l) => l.status === "Completed").length;
  const current = active + forRenewal + overdue;

  return {
    totalCurrent: current,
    active: active + forRenewal, // mock "Active Loans" 38 = Active + For Renewal
    forRenewal,
    overdue,
    completed,
    allCurrent: current,
  };
}

export const LOAN_COLLECTORS = COLLECTORS;
export const LOAN_TYPES: LoanType[] = ["New", "Renewal", "Reloan"];
