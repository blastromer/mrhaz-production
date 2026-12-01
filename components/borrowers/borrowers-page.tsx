"use client";

import { useEffect, useMemo, useRef, useState, useTransition, type ReactNode } from "react";
import { useRouter } from "next/navigation";
import {
  AlertTriangle,
  CheckCircle2,
  ChevronDown,
  ChevronLeft,
  ChevronRight,
  Clock3,
  Eye,
  MoreHorizontal,
  Pencil,
  Plus,
  RefreshCw,
  Search,
  UserPlus,
  Users,
} from "lucide-react";
import { saveBorrower } from "@/app/actions/borrowers";
import { AddBorrowerModal } from "@/components/borrowers/add-borrower-modal";
import { AddBorrowerWithLoanModal } from "@/components/borrowers/add-borrower-with-loan-modal";
import { BorrowerEditModal } from "@/components/borrowers/borrower-edit-modal";
import { BorrowerViewModal } from "@/components/borrowers/borrower-view-modal";
import type {
  BorrowerCreateOptions,
  BorrowerLoanStatus,
  BorrowerRecord,
  BorrowerStatus,
} from "@/lib/lending/types";

function placeLabel(borrower: BorrowerRecord) {
  return borrower.address || borrower.area || "—";
}

function mobileLabel(borrower: BorrowerRecord) {
  return borrower.mobile && borrower.mobile !== "—" ? borrower.mobile : "—";
}

type TabKey = "all" | "with-loan" | "no-loan" | "overdue";

const PAGE_SIZE = 10;

const pesos = new Intl.NumberFormat("en-PH", {
  style: "currency",
  currency: "PHP",
  minimumFractionDigits: 2,
});

function borrowerInitials(name: string) {
  return name
    .split(/\s+/)
    .slice(0, 2)
    .map((part) => part[0]?.toUpperCase() ?? "")
    .join("");
}

function summarizeBorrowers(borrowers: BorrowerRecord[]) {
  return {
    total: borrowers.length,
    active: borrowers.filter((b) => b.status === "Active").length,
    withLoan: borrowers.filter((b) => b.loanStatus === "With Loan").length,
    noLoan: borrowers.filter((b) => b.loanStatus === "No Loan").length,
    forRenewal: borrowers.filter((b) => b.forRenewal).length,
    overdue: borrowers.filter((b) => b.status === "Overdue").length,
  };
}

export function BorrowersPage({
  borrowers,
  createOptions,
}: {
  borrowers: BorrowerRecord[];
  createOptions: BorrowerCreateOptions;
}) {
  const summary = useMemo(() => summarizeBorrowers(borrowers), [borrowers]);
  const areas = useMemo(
    () =>
      [...new Set(borrowers.map((b) => b.area).filter((area) => area && area !== "—"))].sort(),
    [borrowers],
  );
  const collectors = useMemo(
    () =>
      [
        ...new Set(
          borrowers
            .map((b) => b.collectorName)
            .filter((name): name is string => Boolean(name && name !== "—")),
        ),
      ].sort(),
    [borrowers],
  );
  const [tab, setTab] = useState<TabKey>("all");
  const [query, setQuery] = useState("");
  const [collectorFilter, setCollectorFilter] = useState("all");
  const [loanFilter, setLoanFilter] = useState<"all" | BorrowerLoanStatus>("all");
  const [statusFilter, setStatusFilter] = useState<"all" | BorrowerStatus>("all");
  const [areaFilter, setAreaFilter] = useState("all");
  const [page, setPage] = useState(1);
  const [selected, setSelected] = useState<Set<string>>(new Set());
  const [addOpen, setAddOpen] = useState(false);
  const [modal, setModal] = useState<"profile" | "with-loan" | null>(null);
  const [viewing, setViewing] = useState<BorrowerRecord | null>(null);
  const [editing, setEditing] = useState<BorrowerRecord | null>(null);
  const addMenuRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    if (!addOpen) return;
    const onPointerDown = (event: MouseEvent) => {
      if (!addMenuRef.current?.contains(event.target as Node)) {
        setAddOpen(false);
      }
    };
    const onKeyDown = (event: KeyboardEvent) => {
      if (event.key === "Escape") setAddOpen(false);
    };
    window.addEventListener("mousedown", onPointerDown);
    window.addEventListener("keydown", onKeyDown);
    return () => {
      window.removeEventListener("mousedown", onPointerDown);
      window.removeEventListener("keydown", onKeyDown);
    };
  }, [addOpen]);

  const filtered = useMemo(() => {
    const q = query.trim().toLowerCase();

    return borrowers.filter((borrower) => {
      if (tab === "with-loan" && borrower.loanStatus !== "With Loan") return false;
      if (tab === "no-loan" && borrower.loanStatus !== "No Loan") return false;
      if (tab === "overdue" && borrower.status !== "Overdue") return false;

      if (collectorFilter !== "all" && borrower.collectorName !== collectorFilter) return false;
      if (loanFilter !== "all" && borrower.loanStatus !== loanFilter) return false;
      if (statusFilter !== "all" && borrower.status !== statusFilter) return false;
      if (areaFilter !== "all" && borrower.area !== areaFilter) return false;

      if (!q) return true;
      return (
        borrower.fullName.toLowerCase().includes(q) ||
        borrower.mobile.replace(/\s+/g, "").includes(q.replace(/\s+/g, "")) ||
        borrower.accountNo.toLowerCase().includes(q) ||
        borrower.address.toLowerCase().includes(q) ||
        borrower.area.toLowerCase().includes(q)
      );
    });
  }, [borrowers, tab, query, collectorFilter, loanFilter, statusFilter, areaFilter]);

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
    setCollectorFilter("all");
    setLoanFilter("all");
    setStatusFilter("all");
    setAreaFilter("all");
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
      <section className="grid grid-cols-1 gap-3 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-5 sm:gap-4">
        <StatCard
          label="Total Borrowers"
          value={summary.total}
          icon={<Users className="h-5 w-5" />}
          accent="teal"
        />
        <StatCard
          label="Active Borrowers"
          value={summary.active}
          icon={<CheckCircle2 className="h-5 w-5" />}
          accent="green"
        />
        <StatCard
          label="With Active Loans"
          value={summary.withLoan}
          icon={<Clock3 className="h-5 w-5" />}
          accent="amber"
        />
        <StatCard
          label="For Renewal"
          value={summary.forRenewal}
          icon={<RefreshCw className="h-5 w-5" />}
          accent="purple"
        />
        <StatCard
          label="Overdue"
          value={summary.overdue}
          icon={<AlertTriangle className="h-5 w-5" />}
          accent="red"
        />
      </section>

      <section className="overflow-hidden rounded-[22px] bg-white shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px]">
        <div className="space-y-4 border-b border-[#E4EEE8] p-4 sm:p-5">
          <div className="flex gap-2 overflow-x-auto pb-1 [-ms-overflow-style:none] [scrollbar-width:none] [&::-webkit-scrollbar]:hidden">
            <TabChip
              active={tab === "all"}
              label={`All Borrowers (${summary.total})`}
              onClick={() => {
                setTab("all");
                setPage(1);
              }}
            />
            <TabChip
              active={tab === "with-loan"}
              label={`With Loan (${summary.withLoan})`}
              onClick={() => {
                setTab("with-loan");
                setPage(1);
              }}
            />
            <TabChip
              active={tab === "no-loan"}
              label={`No Loan (${summary.noLoan})`}
              onClick={() => {
                setTab("no-loan");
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
          </div>

          <div className="flex flex-col gap-3 xl:flex-row xl:items-center">
            <label className="relative min-w-0 flex-1">
              <span className="sr-only">Filter borrowers</span>
              <Search className="pointer-events-none absolute top-1/2 left-3.5 h-4 w-4 -translate-y-1/2 text-auth-muted" />
              <input
                type="search"
                value={query}
                onChange={(event) => {
                  setQuery(event.target.value);
                  setPage(1);
                }}
                placeholder="Search name, mobile, or account no..."
                className="h-11 w-full rounded-full border border-[#DCE6E0] bg-[#F7FBF8] pr-4 pl-10 text-sm text-auth-text outline-none placeholder:text-auth-muted/70 focus:border-brand-600 focus:ring-4 focus:ring-[rgba(22,163,74,0.12)]"
              />
            </label>

            <div className="flex flex-col gap-3 sm:flex-row sm:flex-wrap sm:items-center">
              {!createOptions.viewerIsCollector ? (
                <select
                  value={collectorFilter}
                  onChange={(event) => {
                    setCollectorFilter(event.target.value);
                    setPage(1);
                  }}
                  className="h-11 min-w-[10.5rem] rounded-full border border-[#DCE6E0] bg-white px-4 text-sm font-semibold text-auth-text outline-none focus:border-brand-600"
                >
                  <option value="all">All Collectors</option>
                  {collectors.map((collector) => (
                    <option key={collector} value={collector}>
                      {collector}
                    </option>
                  ))}
                </select>
              ) : null}

              <select
                value={loanFilter}
                onChange={(event) => {
                  setLoanFilter(event.target.value as "all" | BorrowerLoanStatus);
                  setPage(1);
                }}
                className="h-11 min-w-[10rem] rounded-full border border-[#DCE6E0] bg-white px-4 text-sm font-semibold text-auth-text outline-none focus:border-brand-600"
              >
                <option value="all">All Loan Status</option>
                <option value="With Loan">With Loan</option>
                <option value="No Loan">No Loan</option>
              </select>

              <select
                value={statusFilter}
                onChange={(event) => {
                  setStatusFilter(event.target.value as "all" | BorrowerStatus);
                  setPage(1);
                }}
                className="h-11 min-w-[10rem] rounded-full border border-[#DCE6E0] bg-white px-4 text-sm font-semibold text-auth-text outline-none focus:border-brand-600"
              >
                <option value="all">All Status</option>
                <option value="Active">Active</option>
                <option value="Pending">Pending</option>
                <option value="Overdue">Overdue</option>
                <option value="Inactive">Inactive</option>
                <option value="Rejected">Rejected</option>
              </select>

              <select
                value={areaFilter}
                onChange={(event) => {
                  setAreaFilter(event.target.value);
                  setPage(1);
                }}
                className="h-11 min-w-[10rem] rounded-full border border-[#DCE6E0] bg-white px-4 text-sm font-semibold text-auth-text outline-none focus:border-brand-600"
              >
                <option value="all">All Areas</option>
                {areas.map((area) => (
                  <option key={area} value={area}>
                    {area}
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

              <div className="relative" ref={addMenuRef}>
                {createOptions.canCreateLoan ? (
                  <>
                    <button
                      type="button"
                      onClick={() => setAddOpen((open) => !open)}
                      className="inline-flex h-11 w-full items-center justify-center gap-2 rounded-full bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] px-4 text-sm font-bold text-white shadow-[0_10px_20px_-12px_rgba(8,122,58,0.8)] sm:w-auto"
                      aria-haspopup="menu"
                      aria-expanded={addOpen}
                    >
                      <Plus className="h-4 w-4" />
                      Add Borrower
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
                          onClick={() => {
                            setAddOpen(false);
                            setModal("profile");
                          }}
                        >
                          <UserPlus className="h-4 w-4 text-brand-800" />
                          New Borrower Profile
                        </button>
                        <button
                          type="button"
                          role="menuitem"
                          className="flex w-full items-center gap-2.5 px-3.5 py-2.5 text-left text-sm font-semibold text-auth-text hover:bg-[#F7FBF8]"
                          onClick={() => {
                            setAddOpen(false);
                            setModal("with-loan");
                          }}
                        >
                          <Plus className="h-4 w-4 text-brand-800" />
                          Borrower with New Loan
                        </button>
                      </div>
                    ) : null}
                  </>
                ) : (
                  <button
                    type="button"
                    onClick={() => setModal("profile")}
                    className="inline-flex h-11 w-full items-center justify-center gap-2 rounded-full bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] px-4 text-sm font-bold text-white shadow-[0_10px_20px_-12px_rgba(8,122,58,0.8)] sm:w-auto"
                  >
                    <Plus className="h-4 w-4" />
                    Add Borrower
                  </button>
                )}
              </div>
            </div>
          </div>
        </div>

        <div className="divide-y divide-[#EEF3EF] xl:hidden">
          {pageRows.length === 0 ? (
            <p className="px-4 py-10 text-center text-sm text-auth-muted">
              No borrowers match your filters.
            </p>
          ) : (
            pageRows.map((row) => (
              <MobileBorrowerCard
                key={row.id}
                borrower={row}
                checked={selected.has(row.id)}
                onToggle={() => toggleOne(row.id)}
                onView={() => setViewing(row)}
                onEdit={() => setEditing(row)}
              />
            ))
          )}
        </div>

        <div className="hidden overflow-x-auto xl:block">
          <table className="min-w-[1080px] w-full text-left text-sm">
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
                <th className="px-5 py-3.5 font-bold">Account No.</th>
                <th className="px-5 py-3.5 font-bold">Borrower Name</th>
                <th className="px-5 py-3.5 font-bold">Mobile Number</th>
                <th className="px-5 py-3.5 font-bold">Address / Area</th>
                <th className="px-5 py-3.5 font-bold">Loan Status</th>
                <th className="px-5 py-3.5 font-bold">Outstanding</th>
                <th className="px-5 py-3.5 font-bold">Status</th>
                <th className="px-5 py-3.5 font-bold">Actions</th>
              </tr>
            </thead>
            <tbody>
              {pageRows.length === 0 ? (
                <tr>
                  <td colSpan={9} className="px-5 py-12 text-center text-auth-muted">
                    No borrowers match your filters.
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
                        aria-label={`Select ${row.fullName}`}
                      />
                    </td>
                    <td className="px-5 py-3.5 font-semibold text-auth-text">{row.accountNo}</td>
                    <td className="px-5 py-3.5">
                      <div className="flex items-center gap-3">
                        <Avatar name={row.fullName} color={row.avatarColor} />
                        <div className="min-w-0">
                          <p className="font-semibold text-auth-text">{row.fullName}</p>
                          {row.forRenewal ? (
                            <p className="text-xs font-semibold text-violet-700">For renewal</p>
                          ) : null}
                        </div>
                      </div>
                    </td>
                    <td className="px-5 py-3.5 whitespace-nowrap text-auth-muted">
                      {mobileLabel(row)}
                    </td>
                    <td className="px-5 py-3.5 text-auth-muted">{placeLabel(row)}</td>
                    <td className="px-5 py-3.5">
                      <LoanPill status={row.loanStatus} />
                    </td>
                    <td className="px-5 py-3.5 font-bold text-auth-text">
                      {pesos.format(row.outstanding)}
                    </td>
                    <td className="px-5 py-3.5">
                      <StatusDot status={row.status} />
                    </td>
                    <td className="px-5 py-3.5">
                      <RowActions
                        borrower={row}
                        onView={() => setViewing(row)}
                        onEdit={() => setEditing(row)}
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
            of <span className="font-semibold text-auth-text">{filtered.length}</span> borrowers.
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

      {modal === "profile" ? (
        <AddBorrowerModal
          collectors={createOptions.collectors}
          linkedCollectorId={createOptions.linkedCollectorId}
          viewerIsCollector={createOptions.viewerIsCollector}
          onClose={() => setModal(null)}
        />
      ) : null}

      {modal === "with-loan" ? (
        <AddBorrowerWithLoanModal
          collectors={createOptions.collectors}
          linkedCollectorId={createOptions.linkedCollectorId}
          viewerIsCollector={createOptions.viewerIsCollector}
          canCreateLoan={createOptions.canCreateLoan}
          onClose={() => setModal(null)}
        />
      ) : null}

      {viewing ? (
        <BorrowerViewModal
          borrower={viewing}
          onClose={() => setViewing(null)}
          onEdit={() => {
            setViewing(null);
            setEditing(viewing);
          }}
        />
      ) : null}

      {editing ? (
        <BorrowerEditModal
          borrower={editing}
          collectors={createOptions.collectors}
          linkedCollectorId={createOptions.linkedCollectorId}
          viewerIsCollector={createOptions.viewerIsCollector}
          onClose={() => setEditing(null)}
        />
      ) : null}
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
  accent: "teal" | "green" | "amber" | "purple" | "red";
}) {
  const accents = {
    teal: { icon: "bg-[#E6F7F4] text-[#0F766E]", wash: "from-[#E6F7F4]/70" },
    green: { icon: "bg-[#E8F8EC] text-[#0A7A3B]", wash: "from-[#E8F8EC]/80" },
    amber: { icon: "bg-[#FFF7E6] text-[#D97706]", wash: "from-[#FFF7E6]/80" },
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
      {borrowerInitials(name)}
    </span>
  );
}

function LoanPill({ status }: { status: BorrowerLoanStatus }) {
  const withLoan = status === "With Loan";
  return (
    <span
      className={`inline-flex rounded-full px-2.5 py-1 text-xs font-bold ${
        withLoan ? "bg-[#E8F8EC] text-brand-800" : "bg-[#F3E8FF] text-violet-700"
      }`}
    >
      {status}
    </span>
  );
}

function StatusDot({ status }: { status: BorrowerStatus }) {
  const color =
    status === "Active"
      ? "bg-brand-600"
      : status === "Pending"
        ? "bg-amber-500"
        : status === "Overdue"
          ? "bg-red-500"
          : status === "Rejected"
            ? "bg-slate-400"
            : "bg-orange-500";

  return (
    <span className="inline-flex items-center gap-2 text-sm font-semibold text-auth-text">
      <span className={`h-2.5 w-2.5 rounded-full ${color}`} />
      {status}
    </span>
  );
}

function RowActions({
  borrower,
  onView,
  onEdit,
}: {
  borrower: BorrowerRecord;
  onView: () => void;
  onEdit: () => void;
}) {
  const router = useRouter();
  const [open, setOpen] = useState(false);
  const [pending, startTransition] = useTransition();
  const [error, setError] = useState<string | null>(null);
  const menuRef = useRef<HTMLDivElement>(null);
  const canToggleStatus =
    borrower.status === "Active" ||
    borrower.status === "Inactive" ||
    borrower.status === "Overdue";

  useEffect(() => {
    if (!open) return;
    const onPointerDown = (event: MouseEvent) => {
      if (!menuRef.current?.contains(event.target as Node)) setOpen(false);
    };
    const onKeyDown = (event: KeyboardEvent) => {
      if (event.key === "Escape") setOpen(false);
    };
    window.addEventListener("mousedown", onPointerDown);
    window.addEventListener("keydown", onKeyDown);
    return () => {
      window.removeEventListener("mousedown", onPointerDown);
      window.removeEventListener("keydown", onKeyDown);
    };
  }, [open]);

  function toggleStatus(next: "active" | "inactive") {
    const collectorId = borrower.collectorId;
    if (!collectorId) {
      setError("Assign a collector before changing status.");
      return;
    }
    setError(null);
    setOpen(false);
    startTransition(async () => {
      const result = await saveBorrower({
        borrowerId: borrower.id,
        firstName: borrower.firstName || borrower.fullName.split(/\s+/)[0] || borrower.fullName,
        middleName: borrower.middleName,
        lastName:
          borrower.lastName ||
          borrower.fullName.split(/\s+/).slice(1).join(" ") ||
          borrower.fullName,
        phone: borrower.mobile === "—" ? "" : borrower.mobile,
        address: borrower.address,
        area: borrower.area,
        collectorId,
        status: next,
      });
      if (result.error) {
        setError(result.error);
        return;
      }
      router.refresh();
    });
  }

  return (
    <div className="relative flex items-center gap-1" ref={menuRef}>
      <IconAction label="View" onClick={onView}>
        <Eye className="h-4 w-4" />
      </IconAction>
      <IconAction label="Edit" onClick={onEdit}>
        <Pencil className="h-4 w-4" />
      </IconAction>
      <IconAction
        label="More"
        onClick={() => setOpen((value) => !value)}
        disabled={pending}
      >
        <MoreHorizontal className="h-4 w-4" />
      </IconAction>

      {open ? (
        <div
          role="menu"
          className="absolute top-9 right-0 z-20 w-44 overflow-hidden rounded-2xl border border-[#E4EEE8] bg-white py-1.5 shadow-xl"
        >
          <button
            type="button"
            role="menuitem"
            className="flex w-full px-3.5 py-2 text-left text-sm font-semibold text-auth-text hover:bg-[#F7FBF8]"
            onClick={() => {
              setOpen(false);
              onView();
            }}
          >
            View profile
          </button>
          <button
            type="button"
            role="menuitem"
            className="flex w-full px-3.5 py-2 text-left text-sm font-semibold text-auth-text hover:bg-[#F7FBF8]"
            onClick={() => {
              setOpen(false);
              onEdit();
            }}
          >
            Edit profile
          </button>
          {canToggleStatus ? (
            <button
              type="button"
              role="menuitem"
              className="flex w-full px-3.5 py-2 text-left text-sm font-semibold text-auth-text hover:bg-[#F7FBF8]"
              onClick={() =>
                toggleStatus(borrower.status === "Inactive" ? "active" : "inactive")
              }
            >
              {borrower.status === "Inactive" ? "Set active" : "Set inactive"}
            </button>
          ) : null}
        </div>
      ) : null}

      {error ? (
        <p className="absolute top-10 right-0 z-20 w-52 rounded-xl bg-red-50 px-3 py-2 text-xs font-semibold text-red-700 shadow">
          {error}
        </p>
      ) : null}
    </div>
  );
}

function IconAction({
  label,
  children,
  onClick,
  disabled,
}: {
  label: string;
  children: ReactNode;
  onClick?: () => void;
  disabled?: boolean;
}) {
  return (
    <button
      type="button"
      aria-label={label}
      disabled={disabled}
      onClick={onClick}
      className="inline-flex h-8 w-8 items-center justify-center rounded-lg text-auth-muted hover:bg-[#F3F7F4] hover:text-auth-text disabled:opacity-50"
    >
      {children}
    </button>
  );
}

function MobileBorrowerCard({
  borrower,
  checked,
  onToggle,
  onView,
  onEdit,
}: {
  borrower: BorrowerRecord;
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
          aria-label={`Select ${borrower.fullName}`}
        />
        <Avatar name={borrower.fullName} color={borrower.avatarColor} />
        <div className="min-w-0 flex-1">
          <div className="flex items-start justify-between gap-3">
            <div className="min-w-0">
              <p className="truncate font-bold text-auth-text">{borrower.fullName}</p>
              <p className="mt-0.5 text-xs font-semibold text-auth-muted">{borrower.accountNo}</p>
            </div>
            <RowActions borrower={borrower} onView={onView} onEdit={onEdit} />
          </div>
          <p className="mt-2 text-sm text-auth-muted">{mobileLabel(borrower)}</p>
          <p className="mt-1 text-sm text-auth-muted">{placeLabel(borrower)}</p>
          <div className="mt-3 flex flex-wrap items-center gap-2">
            <LoanPill status={borrower.loanStatus} />
            <StatusDot status={borrower.status} />
            <span className="text-sm font-bold text-auth-text">
              {pesos.format(borrower.outstanding)}
            </span>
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
    const page = sorted[i];
    const prev = sorted[i - 1];
    if (prev && page - prev > 1) result.push("…");
    result.push(page);
  }

  return result;
}
