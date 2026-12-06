export type AppNavItem = {
  href: string;
  label: string;
  icon:
    | "dashboard"
    | "new"
    | "borrowers"
    | "accounts"
    | "loans"
    | "collections"
    | "collectors"
    | "reports"
    | "finance"
    | "accounting";
};

export const APP_NAV: AppNavItem[] = [
  { href: "/dashboard", label: "Dashboard", icon: "dashboard" },
  { href: "/new-renewal", label: "New / Renewal", icon: "new" },
  { href: "/borrowers", label: "Borrowers", icon: "borrowers" },
  { href: "/accounts", label: "Accounts", icon: "accounts" },
  { href: "/loans", label: "Loans", icon: "loans" },
  { href: "/collections", label: "Collection / Payment", icon: "collections" },
  { href: "/collectors", label: "Collectors", icon: "collectors" },
  { href: "/reports", label: "Reports", icon: "reports" },
  { href: "/finance", label: "Finance", icon: "finance" },
  { href: "/accounting", label: "Accounting", icon: "accounting" },
];

export function pageMeta(pathname: string) {
  if (pathname === "/account" || pathname.startsWith("/account/")) {
    return {
      title: "Account",
      subtitle: "Your profile and sign-in details.",
      searchPlaceholder: "Search borrower, account, loan or OR...",
    };
  }

  const item = APP_NAV.find((nav) => pathname === nav.href || pathname.startsWith(`${nav.href}/`));
  if (!item) {
    return {
      title: "MR. HAZ",
      subtitle: "Lending & Collection Management",
      searchPlaceholder: "Search borrower, account, loan or OR...",
    };
  }

  const subtitles: Record<string, string> = {
    "/dashboard": "Overview of your lending business.",
    "/new-renewal": "Release a new loan or process a renewal.",
    "/borrowers": "Manage borrower profiles and records.",
    "/accounts": "Borrower accounts, renewals, and account health.",
    "/loans": "Track loan cycles and schedules.",
    "/collections": "Record collections and payments.",
    "/collectors": "Manage field collectors and collection routes.",
    "/reports": "Performance, earnings, and operational reports.",
    "/finance": "Income, expenses, commissions, and cash overview.",
    "/accounting": "Journal entries and ledger views.",
  };

  const searchPlaceholders: Record<string, string> = {
    "/dashboard": "Search recent transactions...",
    "/new-renewal": "Search borrower, account, loan, or collector...",
    "/accounts": "Search borrower, account no., or loan no...",
    "/borrowers": "Search borrower (name, mobile, address, account no.)...",
    "/loans": "Search loan (borrower name, account no., reference no.)...",
    "/collections": "Search borrower, account, or loan no...",
    "/collectors": "Search collector (name, mobile, area, collector no.)...",
    "/finance": "Search expense, commission, or collector...",
  };

  return {
    title: item.label,
    subtitle: subtitles[item.href] ?? "Lending & Collection Management",
    searchPlaceholder:
      searchPlaceholders[item.href] ?? "Search borrower, account, loan or OR...",
  };
}
