"use client";

import { useEffect, useMemo, useRef, useState, type ReactNode } from "react";
import {
  AlertTriangle,
  CheckCircle2,
  ChevronDown,
  ChevronLeft,
  ChevronRight,
  Eye,
  FileText,
  MoreHorizontal,
  Pencil,
  Plus,
  RefreshCw,
  Search,
  X,
} from "lucide-react";
import type { LoanRecord, LoanStatus, LoanType } from "@/lib/lending/types";
import { LoanEditModal } from "@/components/loans/loan-edit-modal";

type TabKey = "all" | "active" | "renewal" | "overdue" | "completed";

const PAGE_SIZE = 10;
const LOAN_TYPES: LoanType[] = ["New", "Renewal", "Reloan"];

const pesos = new Intl.NumberFormat("en-PH", {
  style: "currency",
  currency: "PHP",
  minimumFractionDigits: 2,
});

function loanInitials(name: string) {
  return name
    .split(/\s+/)
    .slice(0, 2)
    .map((part) => part[0]?.toUpperCase() ?? "")
    .join("");
}

function summarizeLoans(loans: LoanRecord[]) {
  const active = loans.filter((l) => l.status === "Active").length;
  const forRenewal = loans.filter((l) => l.status === "For Renewal").length;
  const overdue = loans.filter((l) => l.status === "Overdue").length;
  const completed = loans.filter((l) => l.status === "Completed").length;
  const current = active + forRenewal + overdue;

  return {
    totalCurrent: current,
    active: active + forRenewal,
    forRenewal,
    overdue,
    completed,
    allCurrent: current,
  };
}

export function LoansPage({ loans }: { loans: LoanRecord[] }) {
  const summary = useMemo(() => summarizeLoans(loans), [loans]);
  const collectors = useMemo(
    () =>
      [...new Set(loans.map((l) => l.collector).filter((name) => name && name !== "—"))].sort(),
    [loans],
  );
  const [tab, setTab] = useState<TabKey>("all");
  const [query, setQuery] = useState("");
  const [typeFilter, setTypeFilter] = useState<"all" | LoanType>("all");
  const [statusFilter, setStatusFilter] = useState<"all" | LoanStatus>("all");
  const [collectorFilter, setCollectorFilter] = useState("all");
  const [page, setPage] = useState(1);
  const [selected, setSelected] = useState<Set<string>>(new Set());
  const [addOpen, setAddOpen] = useState(false);
  const [viewingLoan, setViewingLoan] = useState<LoanRecord | null>(null);
  const [editingLoanId, setEditingLoanId] = useState<string | null>(null);
  const addMenuRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    if (!addOpen && !viewingLoan) return;
    const onPointerDown = (event: MouseEvent) => {
      if (addOpen && !addMenuRef.current?.contains(event.target as Node)) {
        setAddOpen(false);
      }
    };
    const onKeyDown = (event: KeyboardEvent) => {
      if (event.key === "Escape") {
        setAddOpen(false);
        setViewingLoan(null);
      }
    };
    window.addEventListener("mousedown", onPointerDown);
    window.addEventListener("keydown", onKeyDown);
    return () => {
      window.removeEventListener("mousedown", onPointerDown);
      window.removeEventListener("keydown", onKeyDown);
    };
  }, [addOpen, viewingLoan]);

  useEffect(() => {
    if (!viewingLoan || editingLoanId) return;
    const previous = document.body.style.overflow;
    document.body.style.overflow = "hidden";
    return () => {
      document.body.style.overflow = previous;
    };
  }, [viewingLoan, editingLoanId]);

  const filtered = useMemo(() => {
    const q = query.trim().toLowerCase();

    return loans.filter((loan) => {
      if (tab === "all" && loan.status === "Completed") return false;
      if (tab === "active" && loan.status !== "Active" && loan.status !== "For Renewal") {
        return false;
      }
      if (tab === "renewal" && loan.status !== "For Renewal") return false;
      if (tab === "overdue" && loan.status !== "Overdue") return false;
      if (tab === "completed" && loan.status !== "Completed") return false;

      if (typeFilter !== "all" && loan.loanType !== typeFilter) return false;
      if (statusFilter !== "all" && loan.status !== statusFilter) return false;
      if (collectorFilter !== "all" && loan.collector !== collectorFilter) return false;

      if (!q) return true;
      return (
        loan.borrowerName.toLowerCase().includes(q) ||
        loan.accountNo.toLowerCase().includes(q) ||
        loan.loanNo.toLowerCase().includes(q)
      );
    });
  }, [loans, tab, query, typeFilter, statusFilter, collectorFilter]);

  const totalPages = Math.max(1, Math.ceil(filtered.length / PAGE_SIZE));
  const currentPage = Math.min(page, totalPages);
  const pageRows = filtered.slice((currentPage - 1) * PAGE_SIZE, currentPage * PAGE_SIZE);
  const rangeStart = filtered.length === 0 ? 0 : (currentPage - 1) * PAGE_SIZE + 1;
  const rangeEnd = Math.min(currentPage * PAGE_SIZE, filtered.length);
  const allOnPageSelected =
    pageRows.length > 0 && pageRows.every((row) => selected.has(row.id));
  const pageButtons = buildPageButtons(currentPage, totalPages);

  function resetFilters() {
    setTab("all");
    setQuery("");
    setTypeFilter("all");
    setStatusFilter("all");
    setCollectorFilter("all");
    setPage(1);
    setSelected(new Set());
  }

  function toggleAllOnPage() {
    setSelected((prev) => {
      const next = new Set(prev);
      if (allOnPageSelected) pageRows.forEach((row) => next.delete(row.id));
      else pageRows.forEach((row) => next.add(row.id));
      return next;
    });
  }

  function toggleOne(id: string) {
    setSelected((prev) => {
      const next = new Set(prev);
      if (next.has(id)) next.delete(id);
      else next.add(id);
      return next;
    });
  }

  return (
    <div className="space-y-4 sm:space-y-5">
      <section className="grid grid-cols-1 gap-3 sm:grid-cols-2 xl:grid-cols-4 sm:gap-4">
        <StatCard
          label="Total Loans"
          value={summary.totalCurrent}
          icon={<FileText className="h-5 w-5" />}
          accent="green"
        />
        <StatCard
          label="Active Loans"
          value={summary.active}
          icon={<CheckCircle2 className="h-5 w-5" />}
          accent="teal"
        />
        <StatCard
          label="For Renewal"
          value={summary.forRenewal}
          icon={<RefreshCw className="h-5 w-5" />}
          accent="purple"
        />
        <StatCard
          label="Overdue Loans"
          value={summary.overdue}
          icon={<AlertTriangle className="h-5 w-5" />}
          accent="red"
        />
      </section>

      <section className="overflow-hidden rounded-[22px] bg-white shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px]">
        <div className="space-y-4 border-b border-[#E4EEE8] p-4 sm:p-5">
          <div className="flex flex-col gap-3 lg:flex-row lg:items-center lg:justify-between">
            <div className="flex gap-2 overflow-x-auto pb-1 [-ms-overflow-style:none] [scrollbar-width:none] [&::-webkit-scrollbar]:hidden">
              <TabChip
                active={tab === "all"}
                label={`All Loans (${summary.allCurrent})`}
                onClick={() => {
                  setTab("all");
                  setPage(1);
                }}
              />
              <TabChip
                active={tab === "active"}
                label={`Active (${summary.active})`}
                onClick={() => {
                  setTab("active");
                  setPage(1);
                }}
              />
              <TabChip
                active={tab === "renewal"}
                label={`For Renewal (${summary.forRenewal})`}
                onClick={() => {
                  setTab("renewal");
                  setPage(1);
                }}
              />
              <TabChip
                active={tab === "overdue"}
                label={`Overdue (${summary.overdue})`}
                onClick={() => {
                  setTab("overdue");
                  setPage(1);
                }}
              />
              <TabChip
                active={tab === "completed"}
                label={`Completed (${summary.completed})`}
                onClick={() => {
                  setTab("completed");
                  setPage(1);
                }}
              />
            </div>

            <div className="relative shrink-0" ref={addMenuRef}>
              <button
                type="button"
                onClick={() => setAddOpen((open) => !open)}
                className="inline-flex h-11 w-full items-center justify-center gap-2 rounded-full bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] px-4 text-sm font-bold text-white shadow-[0_10px_20px_-12px_rgba(8,122,58,0.8)] sm:w-auto"
                aria-haspopup="menu"
                aria-expanded={addOpen}
              >
                <Plus className="h-4 w-4" />
                Create Loan
                <ChevronDown className="h-4 w-4 opacity-90" />
              </button>
              {addOpen ? (
                <div
                  role="menu"
                  className="absolute right-0 z-20 mt-2 w-56 overflow-hidden rounded-2xl border border-[#E4EEE8] bg-white py-1.5 shadow-xl"
                >
                  <button
                    type="button"
                    role="menuitem"
                    className="flex w-full items-center gap-2.5 px-3.5 py-2.5 text-left text-sm font-semibold text-auth-text hover:bg-[#F7FBF8]"
                    onClick={() => setAddOpen(false)}
                  >
                    <Plus className="h-4 w-4 text-brand-800" />
                    New Loan Release
                  </button>
                  <button
                    type="button"
                    role="menuitem"
                    className="flex w-full items-center gap-2.5 px-3.5 py-2.5 text-left text-sm font-semibold text-auth-text hover:bg-[#F7FBF8]"
                    onClick={() => setAddOpen(false)}
                  >
                    <RefreshCw className="h-4 w-4 text-violet-600" />
                    Renewal Loan
                  </button>
                </div>
              ) : null}
            </div>
          </div>

          <div className="flex flex-col gap-3 xl:flex-row xl:items-center">
            <label className="relative min-w-0 flex-1">
              <span className="sr-only">Filter loans</span>
              <Search className="pointer-events-none absolute top-1/2 left-3.5 h-4 w-4 -translate-y-1/2 text-auth-muted" />
              <input
                type="search"
                value={query}
                onChange={(event) => {
                  setQuery(event.target.value);
                  setPage(1);
                }}
                placeholder="Search borrower, account or loan no..."
                className="h-11 w-full rounded-full border border-[#DCE6E0] bg-[#F7FBF8] pr-4 pl-10 text-sm text-auth-text outline-none placeholder:text-auth-muted/70 focus:border-brand-600 focus:ring-4 focus:ring-[rgba(22,163,74,0.12)]"
              />
            </label>

            <div className="flex flex-col gap-3 sm:flex-row sm:flex-wrap sm:items-center">
              <select
                value={typeFilter}
                onChange={(event) => {
                  setTypeFilter(event.target.value as "all" | LoanType);
                  setPage(1);
                }}
                className="h-11 min-w-[9.5rem] rounded-full border border-[#DCE6E0] bg-white px-4 text-sm font-semibold text-auth-text outline-none focus:border-brand-600"
              >
                <option value="all">Loan Type</option>
                {LOAN_TYPES.map((type) => (
                  <option key={type} value={type}>
                    {type}
                  </option>
                ))}
              </select>

              <select
                value={statusFilter}
                onChange={(event) => {
                  setStatusFilter(event.target.value as "all" | LoanStatus);
                  setPage(1);
                }}
                className="h-11 min-w-[9.5rem] rounded-full border border-[#DCE6E0] bg-white px-4 text-sm font-semibold text-auth-text outline-none focus:border-brand-600"
              >
                <option value="all">Loan Status</option>
                <option value="Active">Active</option>
                <option value="For Renewal">For Renewal</option>
                <option value="Overdue">Overdue</option>
                <option value="Completed">Completed</option>
              </select>

              <select
                value={collectorFilter}
                onChange={(event) => {
                  setCollectorFilter(event.target.value);
                  setPage(1);
                }}
                className="h-11 min-w-[10rem] rounded-full border border-[#DCE6E0] bg-white px-4 text-sm font-semibold text-auth-text outline-none focus:border-brand-600"
              >
                <option value="all">Collector</option>
                {collectors.map((collector) => (
                  <option key={collector} value={collector}>
                    {collector}
                  </option>
                ))}
              </select>

              <button
                type="button"
                onClick={resetFilters}
                className="inline-flex h-11 items-center justify-center gap-2 rounded-full border border-[#DCE6E0] bg-white px-4 text-sm font-bold text-auth-text hover:bg-[#F7FBF8]"
              >
                <RefreshCw className="h-4 w-4" />
                Reset
              </button>
            </div>
          </div>
        </div>

        <div className="divide-y divide-[#EEF3EF] xl:hidden">
          {pageRows.length === 0 ? (
            <p className="px-4 py-10 text-center text-sm text-auth-muted">No loans match your filters.</p>
          ) : (
            pageRows.map((row) => (
              <MobileLoanCard
                key={row.id}
                loan={row}
                checked={selected.has(row.id)}
                onToggle={() => toggleOne(row.id)}
                onView={() => setViewingLoan(row)}
                onEdit={() => setEditingLoanId(row.id)}
              />
            ))
          )}
        </div>

        <div className="hidden overflow-x-auto xl:block">
          <table className="min-w-[980px] w-full text-left text-sm">
            <thead className="bg-[#F7FBF8] text-xs tracking-wide text-auth-muted uppercase">
              <tr>
                <th className="px-5 py-3.5">
                  <input
                    type="checkbox"
                    checked={allOnPageSelected}
                    onChange={toggleAllOnPage}
                    className="h-4 w-4 rounded border-[#DCE6E0] text-brand-800"
                    aria-label="Select all on page"
                  />
                </th>
                <th className="px-5 py-3.5 font-bold">Loan No.</th>
                <th className="px-5 py-3.5 font-bold">Borrower</th>
                <th className="px-5 py-3.5 font-bold">Principal</th>
                <th className="px-5 py-3.5 font-bold">Term</th>
                <th className="px-5 py-3.5 font-bold">Balance</th>
                <th className="px-5 py-3.5 font-bold">Progress</th>
                <th className="px-5 py-3.5 font-bold">Status</th>
                <th className="px-5 py-3.5 font-bold">Actions</th>
              </tr>
            </thead>
            <tbody>
              {pageRows.length === 0 ? (
                <tr>
                  <td colSpan={9} className="px-5 py-12 text-center text-auth-muted">
                    No loans match your filters.
                  </td>
                </tr>
              ) : (
                pageRows.map((row) => (
                  <tr key={row.id} className="border-t border-[#EEF3EF] hover:bg-[#FBFDFC]">
                    <td className="px-5 py-3.5">
                      <input
                        type="checkbox"
                        checked={selected.has(row.id)}
                        onChange={() => toggleOne(row.id)}
                        className="h-4 w-4 rounded border-[#DCE6E0] text-brand-800"
                        aria-label={`Select ${row.loanNo}`}
                      />
                    </td>
                    <td className="px-5 py-3.5 font-semibold text-auth-text">{row.loanNo}</td>
                    <td className="px-5 py-3.5">
                      <div className="flex items-center gap-3">
                        <Avatar name={row.borrowerName} color={row.avatarColor} />
                        <div className="min-w-0">
                          <p className="font-semibold text-auth-text">{row.borrowerName}</p>
                          <p className="text-xs text-auth-muted">{row.accountNo}</p>
                        </div>
                      </div>
                    </td>
                    <td className="px-5 py-3.5 font-bold text-auth-text">
                      {pesos.format(row.principal)}
                    </td>
                    <td className="px-5 py-3.5 text-auth-muted">{row.termMonths} Months</td>
                    <td className="px-5 py-3.5 font-bold text-auth-text">
                      {pesos.format(row.balance)}
                    </td>
                    <td className="px-5 py-3.5">
                      <ProgressBar value={row.progress} />
                    </td>
                    <td className="px-5 py-3.5">
                      <StatusBadge status={row.status} />
                    </td>
                    <td className="px-5 py-3.5">
                      <RowActions
                        onView={() => setViewingLoan(row)}
                        onEdit={() => setEditingLoanId(row.id)}
                      />
                    </td>
                  </tr>
                ))
              )}
            </tbody>
          </table>
        </div>

        <div className="flex flex-col gap-3 border-t border-[#E4EEE8] px-4 py-4 sm:flex-row sm:items-center sm:justify-between sm:px-5">
          <p className="text-sm text-auth-muted">
            Showing{" "}
            <span className="font-semibold text-auth-text">
              {rangeStart} to {rangeEnd}
            </span>{" "}
            of <span className="font-semibold text-auth-text">{filtered.length}</span> loans.
          </p>

          <div className="flex flex-wrap items-center gap-1.5">
            <PagerButton
              label="Previous page"
              disabled={currentPage <= 1}
              onClick={() => setPage((p) => Math.max(1, p - 1))}
            >
              <ChevronLeft className="h-4 w-4" />
            </PagerButton>

            {pageButtons.map((item, index) =>
              item === "…" ? (
                <span key={`ellipsis-${index}`} className="px-1 text-sm text-auth-muted">
                  …
                </span>
              ) : (
                <button
                  key={item}
                  type="button"
                  onClick={() => setPage(item)}
                  className={`inline-flex h-9 min-w-9 items-center justify-center rounded-xl px-2.5 text-sm font-bold ${
                    item === currentPage
                      ? "bg-brand-800 text-white"
                      : "border border-[#DCE6E0] bg-white text-auth-text hover:bg-[#F7FBF8]"
                  }`}
                >
                  {item}
                </button>
              ),
            )}

            <PagerButton
              label="Next page"
              disabled={currentPage >= totalPages}
              onClick={() => setPage((p) => Math.min(totalPages, p + 1))}
            >
              <ChevronRight className="h-4 w-4" />
            </PagerButton>
          </div>
        </div>
      </section>

      {viewingLoan && !editingLoanId ? (
        <LoanDetailsModal loan={viewingLoan} onClose={() => setViewingLoan(null)} />
      ) : null}

      {editingLoanId ? (
        <LoanEditModal loanId={editingLoanId} onClose={() => setEditingLoanId(null)} />
      ) : null}
    </div>
  );
}

function LoanDetailsModal({
  loan,
  onClose,
}: {
  loan: LoanRecord;
  onClose: () => void;
}) {
  return (
    <div
      className="fixed inset-0 z-50 flex items-end justify-center bg-black/40 p-4 sm:items-center"
      role="dialog"
      aria-modal="true"
      aria-labelledby="loan-details-title"
      onClick={onClose}
    >
      <div
        className="w-full max-w-lg overflow-hidden rounded-[28px] bg-white shadow-xl ring-1 ring-[#E4EEE8]"
        onClick={(event) => event.stopPropagation()}
      >
        <div className="flex items-start justify-between gap-4 border-b border-[#EEF3EF] px-5 py-4 sm:px-6">
          <div className="min-w-0">
            <p className="text-xs font-bold tracking-wide text-auth-muted uppercase">Loan details</p>
            <h2 id="loan-details-title" className="mt-1 truncate text-lg font-extrabold text-auth-text">
              {loan.loanNo}
            </h2>
            <p className="mt-0.5 truncate text-sm text-auth-muted">
              {loan.borrowerName} · {loan.accountNo}
            </p>
          </div>
          <button
            type="button"
            aria-label="Close"
            onClick={onClose}
            className="inline-flex h-9 w-9 shrink-0 items-center justify-center rounded-xl text-auth-muted hover:bg-[#F3F7F4] hover:text-auth-text"
          >
            <X className="h-5 w-5" />
          </button>
        </div>

        <div className="space-y-4 px-5 py-5 sm:px-6">
          <div className="flex items-center gap-3">
            <Avatar name={loan.borrowerName} color={loan.avatarColor} />
            <div className="min-w-0 flex-1">
              <p className="font-bold text-auth-text">{loan.borrowerName}</p>
              <div className="mt-1">
                <StatusBadge status={loan.status} />
              </div>
            </div>
          </div>

          <div className="grid grid-cols-2 gap-3">
            <DetailTile label="Release Date" value={loan.releaseDate} />
            <DetailTile label="Recent Payment" value={loan.recentPaymentDate} />
            <DetailTile label="Expected Fully Paid" value={loan.expectedFullyPaidDate} />
            <DetailTile
              label="Weeks Left"
              value={`${loan.weeksRemaining} week${loan.weeksRemaining === 1 ? "" : "s"}`}
              highlight
            />
          </div>

          <div className="grid grid-cols-2 gap-3 rounded-2xl bg-[#F7FBF8] p-4 ring-1 ring-[#E4EEE8]">
            <div>
              <p className="text-xs font-semibold text-auth-muted">Principal</p>
              <p className="mt-1 font-bold text-auth-text">{pesos.format(loan.principal)}</p>
            </div>
            <div>
              <p className="text-xs font-semibold text-auth-muted">Balance</p>
              <p className="mt-1 font-bold text-auth-text">{pesos.format(loan.balance)}</p>
            </div>
            <div>
              <p className="text-xs font-semibold text-auth-muted">Term</p>
              <p className="mt-1 font-semibold text-auth-text">{loan.termMonths} Months</p>
            </div>
            <div>
              <p className="text-xs font-semibold text-auth-muted">Progress</p>
              <div className="mt-2">
                <ProgressBar value={loan.progress} />
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}

function DetailTile({
  label,
  value,
  highlight = false,
}: {
  label: string;
  value: string;
  highlight?: boolean;
}) {
  return (
    <div className="rounded-2xl bg-white p-3.5 ring-1 ring-[#E4EEE8]">
      <p className="text-xs font-semibold text-auth-muted">{label}</p>
      {highlight ? (
        <span className="mt-2 inline-flex rounded-full bg-[#E8F8EC] px-2.5 py-1 text-xs font-bold text-brand-800">
          {value}
        </span>
      ) : (
        <p className="mt-1.5 text-sm font-bold text-auth-text">{value}</p>
      )}
    </div>
  );
}

function StatCard({
  label,
  value,
  icon,
  accent,
}: {
  label: string;
  value: number;
  icon: ReactNode;
  accent: "green" | "teal" | "purple" | "red";
}) {
  const accents = {
    green: { icon: "bg-[#E8F8EC] text-[#0A7A3B]", wash: "from-[#E8F8EC]/80" },
    teal: { icon: "bg-[#E6F7F4] text-[#0F766E]", wash: "from-[#E6F7F4]/70" },
    purple: { icon: "bg-[#F3E8FF] text-[#7C3AED]", wash: "from-[#F3E8FF]/80" },
    red: { icon: "bg-[#FEE2E2] text-[#DC2626]", wash: "from-[#FEE2E2]/80" },
  }[accent];

  return (
    <div className="relative overflow-hidden rounded-[22px] bg-white p-4 shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px] sm:p-5">
      <div
        className={`pointer-events-none absolute inset-x-0 bottom-0 h-16 bg-gradient-to-t ${accents.wash} to-transparent`}
      />
      <div className="relative flex items-start justify-between gap-3">
        <div className="min-w-0">
          <p className="text-sm font-semibold text-auth-muted">{label}</p>
          <p className="mt-2 text-3xl font-extrabold tracking-tight text-auth-text">{value}</p>
        </div>
        <div className={`grid h-11 w-11 shrink-0 place-items-center rounded-2xl ${accents.icon}`}>
          {icon}
        </div>
      </div>
    </div>
  );
}

function TabChip({
  active,
  label,
  onClick,
}: {
  active: boolean;
  label: string;
  onClick: () => void;
}) {
  return (
    <button
      type="button"
      onClick={onClick}
      className={`shrink-0 rounded-full px-4 py-2 text-sm font-bold transition ${
        active
          ? "bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] text-white shadow-sm"
          : "bg-[#F3F7F4] text-auth-muted hover:text-auth-text"
      }`}
    >
      {label}
    </button>
  );
}

function Avatar({ name, color }: { name: string; color: string }) {
  return (
    <span
      className="grid h-9 w-9 shrink-0 place-items-center rounded-full text-xs font-bold text-white"
      style={{ backgroundColor: color }}
    >
      {loanInitials(name)}
    </span>
  );
}

function ProgressBar({ value }: { value: number }) {
  return (
    <div className="flex min-w-[7.5rem] items-center gap-2">
      <div className="h-2 flex-1 overflow-hidden rounded-full bg-[#E8EEEA]">
        <div
          className="h-full rounded-full bg-[linear-gradient(90deg,#35C85A_0%,#0A7A3B_100%)]"
          style={{ width: `${Math.max(0, Math.min(100, value))}%` }}
        />
      </div>
      <span className="w-9 text-right text-xs font-bold text-auth-text">{value}%</span>
    </div>
  );
}

function StatusBadge({ status }: { status: LoanStatus }) {
  const styles: Record<LoanStatus, string> = {
    Active: "bg-[#E8F8EC] text-brand-800",
    Completed: "bg-[#E0F2FE] text-sky-700",
    Overdue: "bg-[#FEE2E2] text-red-600",
    "For Renewal": "bg-[#F3E8FF] text-violet-700",
  };

  const icon =
    status === "Overdue" ? (
      <AlertTriangle className="h-3.5 w-3.5" />
    ) : status === "For Renewal" ? (
      <RefreshCw className="h-3.5 w-3.5" />
    ) : status === "Completed" ? (
      <CheckCircle2 className="h-3.5 w-3.5" />
    ) : (
      <span className="h-2 w-2 rounded-full bg-brand-600" />
    );

  return (
    <span
      className={`inline-flex items-center gap-1.5 rounded-full px-2.5 py-1 text-xs font-bold ${styles[status]}`}
    >
      {icon}
      {status}
    </span>
  );
}

function RowActions({ onView, onEdit }: { onView: () => void; onEdit: () => void }) {
  return (
    <div className="flex items-center gap-1">
      <IconAction label="View" onClick={onView}>
        <Eye className="h-4 w-4" />
      </IconAction>
      <IconAction label="Edit" onClick={onEdit}>
        <Pencil className="h-4 w-4" />
      </IconAction>
      <IconAction label="More">
        <MoreHorizontal className="h-4 w-4" />
      </IconAction>
    </div>
  );
}

function IconAction({
  label,
  children,
  onClick,
}: {
  label: string;
  children: ReactNode;
  onClick?: () => void;
}) {
  return (
    <button
      type="button"
      aria-label={label}
      onClick={onClick}
      className="inline-flex h-8 w-8 items-center justify-center rounded-lg text-auth-muted hover:bg-[#F3F7F4] hover:text-auth-text"
    >
      {children}
    </button>
  );
}

function MobileLoanCard({
  loan,
  checked,
  onToggle,
  onView,
  onEdit,
}: {
  loan: LoanRecord;
  checked: boolean;
  onToggle: () => void;
  onView: () => void;
  onEdit: () => void;
}) {
  return (
    <article className="px-4 py-4">
      <div className="flex items-start gap-3">
        <input
          type="checkbox"
          checked={checked}
          onChange={onToggle}
          className="mt-2 h-4 w-4 rounded border-[#DCE6E0] text-brand-800"
          aria-label={`Select ${loan.loanNo}`}
        />
        <Avatar name={loan.borrowerName} color={loan.avatarColor} />
        <div className="min-w-0 flex-1">
          <div className="flex items-start justify-between gap-3">
            <div className="min-w-0">
              <p className="truncate font-bold text-auth-text">{loan.borrowerName}</p>
              <p className="mt-0.5 text-xs font-semibold text-auth-muted">
                {loan.loanNo} · {loan.accountNo}
              </p>
            </div>
            <RowActions onView={onView} onEdit={onEdit} />
          </div>

          <div className="mt-3 grid grid-cols-2 gap-2 text-sm">
            <div>
              <p className="text-xs text-auth-muted">Principal</p>
              <p className="font-bold text-auth-text">{pesos.format(loan.principal)}</p>
            </div>
            <div>
              <p className="text-xs text-auth-muted">Balance</p>
              <p className="font-bold text-auth-text">{pesos.format(loan.balance)}</p>
            </div>
            <div>
              <p className="text-xs text-auth-muted">Term</p>
              <p className="font-semibold text-auth-text">{loan.termMonths} Months</p>
            </div>
            <div>
              <p className="text-xs text-auth-muted">Status</p>
              <div className="mt-1">
                <StatusBadge status={loan.status} />
              </div>
            </div>
          </div>

          <div className="mt-3">
            <ProgressBar value={loan.progress} />
          </div>
        </div>
      </div>
    </article>
  );
}

function PagerButton({
  label,
  disabled,
  onClick,
  children,
}: {
  label: string;
  disabled?: boolean;
  onClick: () => void;
  children: ReactNode;
}) {
  return (
    <button
      type="button"
      aria-label={label}
      disabled={disabled}
      onClick={onClick}
      className="inline-flex h-9 w-9 items-center justify-center rounded-xl border border-[#DCE6E0] bg-white text-auth-text disabled:cursor-not-allowed disabled:opacity-40 hover:bg-[#F7FBF8]"
    >
      {children}
    </button>
  );
}

function buildPageButtons(current: number, total: number): Array<number | "…"> {
  if (total <= 7) return Array.from({ length: total }, (_, i) => i + 1);

  const pages = new Set<number>([1, total, current, current - 1, current + 1, 2, total - 1]);
  const sorted = [...pages].filter((p) => p >= 1 && p <= total).sort((a, b) => a - b);
  const result: Array<number | "…"> = [];

  for (let i = 0; i < sorted.length; i += 1) {
    const pageNum = sorted[i];
    const prev = sorted[i - 1];
    if (prev && pageNum - prev > 1) result.push("…");
    result.push(pageNum);
  }

  return result;
}
