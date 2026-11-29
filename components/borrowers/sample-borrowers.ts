export type BorrowerLoanStatus = "With Loan" | "No Loan";
export type BorrowerStatus = "Active" | "Overdue" | "Inactive";

export type BorrowerRecord = {
  id: string;
  accountNo: string;
  fullName: string;
  mobile: string;
  address: string;
  area: string;
  loanStatus: BorrowerLoanStatus;
  outstanding: number;
  status: BorrowerStatus;
  forRenewal: boolean;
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
];

const AREAS = [
  { area: "Tinampaan", address: "Brgy. Tinampaan, Cadiz City" },
  { area: "Zone 1", address: "Zone 1, Cadiz City" },
  { area: "Daga", address: "Brgy. Daga, Cadiz City" },
  { area: "Cadiz Viejo", address: "Cadiz Viejo, Cadiz City" },
  { area: "Magsaysay", address: "Brgy. Magsaysay, Cadiz City" },
  { area: "Banquerohan", address: "Brgy. Banquerohan, Cadiz City" },
  { area: "Burgos", address: "Brgy. Burgos, Cadiz City" },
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

function padBorrower(n: number) {
  return `BR-${String(n).padStart(4, "0")}`;
}

function mobileFor(n: number) {
  const prefixes = ["0917", "0918", "0927", "0939", "0905"];
  const prefix = prefixes[n % prefixes.length];
  const rest = String(1000000 + ((n * 4177) % 9000000)).slice(0, 7);
  return `${prefix} ${rest.slice(0, 3)} ${rest.slice(3)}`;
}

/** Sample dataset sized like the mock (70 borrowers). */
export const SAMPLE_BORROWERS: BorrowerRecord[] = Array.from({ length: 70 }, (_, index) => {
  const n = index + 1;
  const first = FIRST_NAMES[index % FIRST_NAMES.length];
  const last = LAST_NAMES[Math.floor(index / FIRST_NAMES.length) % LAST_NAMES.length];
  const place = AREAS[index % AREAS.length];

  // Counts: With Loan 44, No Loan 26, Overdue 6, For Renewal 8, Active 62, Inactive 2
  const withLoan = n <= 44;
  const overdue = n >= 65 && n <= 70;
  const inactive = n === 63 || n === 64;
  const forRenewal = withLoan && n >= 37 && n <= 44;

  let status: BorrowerStatus = "Active";
  if (overdue) status = "Overdue";
  else if (inactive) status = "Inactive";

  const outstanding = withLoan
    ? overdue
      ? 4500 + n * 120
      : forRenewal
        ? 1200 + n * 80
        : 2500 + ((n * 173) % 6000)
    : 0;

  return {
    id: `brw-${n}`,
    accountNo: padBorrower(n),
    fullName: `${first} ${last}`,
    mobile: mobileFor(n),
    address: place.address,
    area: place.area,
    loanStatus: withLoan ? "With Loan" : "No Loan",
    outstanding,
    status,
    forRenewal,
    avatarColor: AVATAR_COLORS[index % AVATAR_COLORS.length],
  };
});

export function borrowerInitials(name: string) {
  return name
    .split(/\s+/)
    .slice(0, 2)
    .map((part) => part[0]?.toUpperCase() ?? "")
    .join("");
}

export function summarizeBorrowers(borrowers: BorrowerRecord[]) {
  return {
    total: borrowers.length,
    active: borrowers.filter((b) => b.status === "Active").length,
    withLoan: borrowers.filter((b) => b.loanStatus === "With Loan").length,
    noLoan: borrowers.filter((b) => b.loanStatus === "No Loan").length,
    forRenewal: borrowers.filter((b) => b.forRenewal).length,
    overdue: borrowers.filter((b) => b.status === "Overdue").length,
  };
}

export const BORROWER_AREAS = AREAS.map((item) => item.area);
