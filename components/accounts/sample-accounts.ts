export type AccountType = "Borrower" | "Lender";
export type LoanStatus = "With Loan" | "No Loan";
export type AccountStatus = "Active" | "Inactive";

export type AccountRecord = {
  id: string;
  accountNo: string;
  fullName: string;
  mobile: string;
  email: string;
  accountType: AccountType;
  loanStatus: LoanStatus;
  status: AccountStatus;
  dateCreated: string;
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
  "Castro",
  "Domingo",
  "Perez",
  "Salazar",
  "Aguilar",
  "Morales",
];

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

function padAccount(n: number) {
  return `ACC-${String(n).padStart(5, "0")}`;
}

function mobileFor(n: number) {
  const base = 900000000 + ((n * 7919) % 99999999);
  return `09${String(base).slice(0, 9)}`;
}

function createdOn(n: number) {
  const day = ((n * 3) % 27) + 1;
  const month = ((n * 5) % 11) + 1;
  return `${String(month).padStart(2, "0")}/${String(day).padStart(2, "0")}/2025`;
}

/** Sample dataset sized like the mock (200 accounts). */
export const SAMPLE_ACCOUNTS: AccountRecord[] = Array.from({ length: 200 }, (_, index) => {
  const n = index + 1;
  const first = FIRST_NAMES[index % FIRST_NAMES.length];
  const last = LAST_NAMES[Math.floor(index / FIRST_NAMES.length) % LAST_NAMES.length];
  const fullName = `${first} ${last}`;
  const isInactive = n > 170;
  const isBorrower = n <= 70;
  const accountType: AccountType = isBorrower ? "Borrower" : "Lender";
  const loanStatus: LoanStatus = isBorrower ? "With Loan" : "No Loan";
  const status: AccountStatus = isInactive ? "Inactive" : "Active";

  return {
    id: `acct-${n}`,
    accountNo: padAccount(n),
    fullName,
    mobile: mobileFor(n),
    email: `${first.toLowerCase()}.${last.toLowerCase().replace(/\s+/g, "")}@email.com`,
    accountType,
    loanStatus,
    status,
    dateCreated: createdOn(n),
    avatarColor: AVATAR_COLORS[index % AVATAR_COLORS.length],
  };
});

export function accountInitials(name: string) {
  return name
    .split(/\s+/)
    .slice(0, 2)
    .map((part) => part[0]?.toUpperCase() ?? "")
    .join("");
}

export function summarizeAccounts(accounts: AccountRecord[]) {
  const total = accounts.length;
  const borrowers = accounts.filter((a) => a.accountType === "Borrower" && a.status === "Active").length;
  const lenders = accounts.filter((a) => a.accountType === "Lender" && a.status === "Active").length;
  const inactive = accounts.filter((a) => a.status === "Inactive").length;
  return { total, borrowers, lenders, inactive };
}
