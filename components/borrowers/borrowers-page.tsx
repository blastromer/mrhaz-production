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
  Loader2,
  MoreHorizontal,
  Pencil,
  Plus,
  RefreshCw,
  Trash2,
  UserPlus,
  Users,
  XCircle,
} from "lucide-react";
import {
  approveBorrower,
  deleteBorrower,
  rejectBorrower,
  saveBorrower,
} from "@/app/actions/borrowers";
import { MobileCollapsibleStats } from "@/components/app/mobile-collapsible-stats";
import { usePageSearch } from "@/components/app/page-search";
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
  const [rows, setRows] = useState(borrowers);
  const summary = useMemo(() => summarizeBorrowers(rows), [rows]);
  const areas = useMemo(
    () =>
      [...new Set(rows.map((b) => b.area).filter((area) => area && area !== "—"))].sort(),
    [rows],
  );
  const collectors = useMemo(
    () =>
      [
        ...new Set(
          rows
            .map((b) => b.collectorName)
            .filter((name): name is string => Boolean(name && name !== "—")),
        ),
      ].sort(),
    [rows],
  );
  const [tab, setTab] = useState<TabKey>("all");
  const { query, setQuery } = usePageSearch();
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
  const [approvalConfirm, setApprovalConfirm] = useState<{
    borrower: BorrowerRecord;
    action: "approve" | "reject";
  } | null>(null);
  const [deleteConfirm, setDeleteConfirm] = useState<BorrowerRecord | null>(null);
  const addMenuRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    setRows(borrowers);
  }, [borrowers]);

  useEffect(() => {
    setPage(1);
  }, [query]);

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

    return rows.filter((borrower) => {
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
  }, [rows, tab, query, collectorFilter, loanFilter, statusFilter, areaFilter]);

  function applyApprovalStatus(borrowerId: string, status: BorrowerStatus) {
    setRows((prev) =>
      prev.map((row) => (row.id === borrowerId ? { ...row, status } : row)),
    );
    setSelected((prev) => {
      if (!prev.has(borrowerId)) return prev;
      const next = new Set(prev);
      next.delete(borrowerId);
      return next;
    });
  }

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

  function selectTab(next: TabKey) {
    setTab(next);
    // Tab chips advertise global counts — clear dropdowns that would hide those rows.
    setLoanFilter("all");
    setStatusFilter("all");
    setPage(1);
  }

  return (
    <div className="space-y-4 sm:space-y-5">
      <MobileCollapsibleStats className="grid-cols-1 gap-3 sm:grid-cols-2 sm:gap-4 lg:grid-cols-3 xl:grid-cols-5">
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
      </MobileCollapsibleStats>

      <section className="overflow-hidden rounded-[22px] bg-white shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px]">
        <div className="space-y-4 border-b border-[#E4EEE8] p-4 sm:p-5">
          <div className="flex gap-2 overflow-x-auto pb-1 [-ms-overflow-style:none] [scrollbar-width:none] [&::-webkit-scrollbar]:hidden">
            <TabChip
              active={tab === "all"}
              label={`All Borrowers (${summary.total})`}
              onClick={() => selectTab("all")}
            />
            <TabChip
              active={tab === "with-loan"}
              label={`With Loan (${summary.withLoan})`}
              onClick={() => selectTab("with-loan")}
            />
            <TabChip
              active={tab === "no-loan"}
              label={`No Loan (${summary.noLoan})`}
              onClick={() => selectTab("no-loan")}
            />
            <TabChip
              active={tab === "overdue"}
              label={`Overdue (${summary.overdue})`}
              onClick={() => selectTab("overdue")}
            />
          </div>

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
                  const next = event.target.value as "all" | BorrowerLoanStatus;
                  setLoanFilter(next);
                  if (tab === "with-loan" || tab === "no-loan") setTab("all");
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
                  const next = event.target.value as "all" | BorrowerStatus;
                  setStatusFilter(next);
                  if (tab === "overdue") setTab("all");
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
                canApprove={createOptions.canApprove}
                checked={selected.has(row.id)}
                onToggle={() => toggleOne(row.id)}
                onView={() => setViewing(row)}
                onEdit={() => setEditing(row)}
                onDelete={() => setDeleteConfirm(row)}
                onRequestApproval={(action) =>
                  setApprovalConfirm({ borrower: row, action })
                }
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
                      <StatusCell
                        status={row.status}
                        canApprove={createOptions.canApprove}
                        onApprove={() =>
                          setApprovalConfirm({ borrower: row, action: "approve" })
                        }
                        onReject={() =>
                          setApprovalConfirm({ borrower: row, action: "reject" })
                        }
                      />
                    </td>
                    <td className="px-5 py-3.5">
                      <RowActions
                        borrower={row}
                        canDelete={createOptions.canApprove}
                        onView={() => setViewing(row)}
                        onEdit={() => setEditing(row)}
                        onDelete={() => setDeleteConfirm(row)}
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

      {approvalConfirm ? (
        <BorrowerApprovalConfirmModal
          borrower={approvalConfirm.borrower}
          action={approvalConfirm.action}
          onClose={() => setApprovalConfirm(null)}
          onSuccess={(status) => {
            applyApprovalStatus(approvalConfirm.borrower.id, status);
            setApprovalConfirm(null);
          }}
        />
      ) : null}

      {deleteConfirm ? (
        <BorrowerDeleteConfirmModal
          borrower={deleteConfirm}
          onClose={() => setDeleteConfirm(null)}
          onSuccess={() => {
            setRows((current) => current.filter((row) => row.id !== deleteConfirm.id));
            setSelected((current) => {
              const next = new Set(current);
              next.delete(deleteConfirm.id);
              return next;
            });
            setViewing((current) =>
              current?.id === deleteConfirm.id ? null : current,
            );
            setEditing((current) =>
              current?.id === deleteConfirm.id ? null : current,
            );
            setDeleteConfirm(null);
          }}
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

function statusDotColor(status: BorrowerStatus) {
  if (status === "Active") return "bg-brand-600";
  if (status === "Pending") return "bg-amber-500";
  if (status === "Overdue") return "bg-red-500";
  if (status === "Rejected") return "bg-slate-400";
  return "bg-orange-500";
}

function StatusDot({ status }: { status: BorrowerStatus }) {
  return (
    <span className="inline-flex items-center gap-2 text-sm font-semibold text-auth-text">
      <span className={`h-2.5 w-2.5 rounded-full ${statusDotColor(status)}`} />
      {status}
    </span>
  );
}

function StatusCell({
  status,
  canApprove = false,
  onApprove,
  onReject,
}: {
  status: BorrowerStatus;
  canApprove?: boolean;
  onApprove: () => void;
  onReject: () => void;
}) {
  const [open, setOpen] = useState(false);
  const menuRef = useRef<HTMLDivElement>(null);
  const interactive = canApprove && status === "Pending";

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

  if (!interactive) {
    return <StatusDot status={status} />;
  }

  return (
    <div className="relative" ref={menuRef}>
      <button
        type="button"
        aria-haspopup="menu"
        aria-expanded={open}
        onClick={() => setOpen((value) => !value)}
        className="inline-flex items-center gap-1.5 rounded-full border border-amber-200 bg-[#FFF7E6] px-2.5 py-1 text-sm font-semibold text-amber-900 hover:bg-[#FFEFCC]"
      >
        <span className={`h-2.5 w-2.5 rounded-full ${statusDotColor(status)}`} />
        {status}
        <ChevronDown className="h-3.5 w-3.5 opacity-80" />
      </button>

      {open ? (
        <div
          role="menu"
          className="absolute top-9 left-0 z-20 w-40 overflow-hidden rounded-2xl border border-[#E4EEE8] bg-white py-1.5 shadow-xl"
        >
          <button
            type="button"
            role="menuitem"
            className="flex w-full items-center gap-2 px-3.5 py-2 text-left text-sm font-semibold text-brand-800 hover:bg-[#F7FBF8]"
            onClick={() => {
              setOpen(false);
              onApprove();
            }}
          >
            <CheckCircle2 className="h-4 w-4" />
            Approve
          </button>
          <button
            type="button"
            role="menuitem"
            className="flex w-full items-center gap-2 px-3.5 py-2 text-left text-sm font-semibold text-red-700 hover:bg-[#F7FBF8]"
            onClick={() => {
              setOpen(false);
              onReject();
            }}
          >
            <XCircle className="h-4 w-4" />
            Reject
          </button>
        </div>
      ) : null}
    </div>
  );
}

function RowActions({
  borrower,
  canDelete = false,
  onView,
  onEdit,
  onDelete,
}: {
  borrower: BorrowerRecord;
  canDelete?: boolean;
  onView: () => void;
  onEdit: () => void;
  onDelete?: () => void;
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
          className="absolute top-9 right-0 z-20 w-48 overflow-hidden rounded-2xl border border-[#E4EEE8] bg-white py-1.5 shadow-xl"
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
          {canDelete && onDelete ? (
            <button
              type="button"
              role="menuitem"
              className="flex w-full items-center gap-2 px-3.5 py-2 text-left text-sm font-semibold text-red-700 hover:bg-red-50"
              onClick={() => {
                setOpen(false);
                onDelete();
              }}
            >
              <Trash2 className="h-4 w-4" />
              Delete permanently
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

function BorrowerDeleteConfirmModal({
  borrower,
  onClose,
  onSuccess,
}: {
  borrower: BorrowerRecord;
  onClose: () => void;
  onSuccess: () => void;
}) {
  const router = useRouter();
  const [pending, startTransition] = useTransition();
  const [error, setError] = useState<string | null>(null);
  const submittingRef = useRef(false);

  useEffect(() => {
    const previous = document.body.style.overflow;
    document.body.style.overflow = "hidden";
    const onKeyDown = (event: KeyboardEvent) => {
      if (event.key === "Escape" && !pending) onClose();
    };
    window.addEventListener("keydown", onKeyDown);
    return () => {
      document.body.style.overflow = previous;
      window.removeEventListener("keydown", onKeyDown);
    };
  }, [onClose, pending]);

  function confirm() {
    if (submittingRef.current || pending) return;
    submittingRef.current = true;
    setError(null);
    startTransition(async () => {
      try {
        const result = await deleteBorrower(borrower.id);
        if (result.error) {
          setError(result.error);
          submittingRef.current = false;
          return;
        }
        onSuccess();
        router.refresh();
      } catch {
        setError("Something went wrong. Please try again.");
        submittingRef.current = false;
      }
    });
  }

  return (
    <div
      className="fixed inset-0 z-50 flex items-end justify-center bg-black/40 p-4 sm:items-center"
      role="dialog"
      aria-modal="true"
      aria-labelledby="borrower-delete-title"
      onClick={() => {
        if (!pending) onClose();
      }}
    >
      <div
        className="w-full max-w-md overflow-hidden rounded-[28px] bg-white shadow-xl ring-1 ring-[#E4EEE8]"
        onClick={(event) => event.stopPropagation()}
      >
        <div className="border-b border-[#EEF3EF] px-5 py-4 sm:px-6">
          <p className="text-xs font-bold tracking-wide text-red-700 uppercase">
            Delete permanently
          </p>
          <h2 id="borrower-delete-title" className="mt-1 text-lg font-extrabold text-auth-text">
            {borrower.fullName}
          </h2>
          <p className="mt-1 text-sm text-auth-muted">
            {borrower.accountNo} will be removed completely. This cannot be undone.
          </p>
        </div>

        <div className="space-y-4 px-5 py-5 sm:px-6">
          <p className="rounded-2xl bg-red-50 px-4 py-3 text-sm font-semibold text-red-800">
            Only borrowers with no loan history can be deleted. Use this for duplicates
            or mistaken entries.
          </p>
          {error ? (
            <p className="rounded-2xl bg-red-50 px-4 py-3 text-sm font-semibold text-red-700">
              {error}
            </p>
          ) : null}
          <div className="flex justify-end gap-2">
            <button
              type="button"
              disabled={pending}
              onClick={onClose}
              className="h-11 rounded-xl border border-[#DCE6E0] bg-white px-4 text-sm font-bold text-auth-text hover:bg-[#F7FBF8] disabled:opacity-50"
            >
              Cancel
            </button>
            <button
              type="button"
              disabled={pending}
              onClick={confirm}
              className="inline-flex h-11 items-center justify-center gap-2 rounded-xl bg-red-600 px-4 text-sm font-bold text-white hover:bg-red-700 disabled:opacity-60"
            >
              {pending ? <Loader2 className="h-4 w-4 animate-spin" /> : <Trash2 className="h-4 w-4" />}
              Delete forever
            </button>
          </div>
        </div>
      </div>
    </div>
  );
}

function BorrowerApprovalConfirmModal({
  borrower,
  action,
  onClose,
  onSuccess,
}: {
  borrower: BorrowerRecord;
  action: "approve" | "reject";
  onClose: () => void;
  onSuccess: (status: BorrowerStatus) => void;
}) {
  const router = useRouter();
  const [pending, startTransition] = useTransition();
  const [error, setError] = useState<string | null>(null);
  const submittingRef = useRef(false);
  const isApprove = action === "approve";

  useEffect(() => {
    const previous = document.body.style.overflow;
    document.body.style.overflow = "hidden";
    const onKeyDown = (event: KeyboardEvent) => {
      if (event.key === "Escape" && !pending) onClose();
    };
    window.addEventListener("keydown", onKeyDown);
    return () => {
      document.body.style.overflow = previous;
      window.removeEventListener("keydown", onKeyDown);
    };
  }, [onClose, pending]);

  function confirm() {
    if (submittingRef.current || pending) return;
    submittingRef.current = true;
    setError(null);
    startTransition(async () => {
      try {
        const result = isApprove
          ? await approveBorrower(borrower.id)
          : await rejectBorrower(borrower.id);
        if (result.error) {
          setError(result.error);
          submittingRef.current = false;
          return;
        }
        onSuccess(isApprove ? "Active" : "Rejected");
        router.refresh();
      } catch {
        setError("Something went wrong. Please try again.");
        submittingRef.current = false;
      }
    });
  }

  return (
    <div
      className="fixed inset-0 z-50 flex items-end justify-center bg-black/40 p-4 sm:items-center"
      role="dialog"
      aria-modal="true"
      aria-labelledby="borrower-approval-title"
      onClick={() => {
        if (!pending) onClose();
      }}
    >
      <div
        className="w-full max-w-md overflow-hidden rounded-[28px] bg-white shadow-xl ring-1 ring-[#E4EEE8]"
        onClick={(event) => event.stopPropagation()}
      >
        <div className="border-b border-[#EEF3EF] px-5 py-4 sm:px-6">
          <p className="text-xs font-bold tracking-wide text-auth-muted uppercase">
            {isApprove ? "Approve borrower" : "Reject borrower"}
          </p>
          <h2 id="borrower-approval-title" className="mt-1 text-lg font-extrabold text-auth-text">
            {borrower.fullName}
          </h2>
          <p className="mt-1 text-sm text-auth-muted">
            {borrower.accountNo}
            {isApprove
              ? " will become Active and available for loans."
              : " will be marked Rejected."}
          </p>
        </div>

        <div className="space-y-4 px-5 py-5 sm:px-6">
          <p className="text-sm font-semibold text-auth-text">
            {isApprove
              ? "Are you sure you want to approve this pending borrower?"
              : "Are you sure you want to reject this pending borrower?"}
          </p>
          {error ? (
            <p className="rounded-2xl bg-red-50 px-4 py-3 text-sm font-semibold text-red-700">
              {error}
            </p>
          ) : null}
          <div className="flex justify-end gap-2">
            <button
              type="button"
              disabled={pending}
              onClick={onClose}
              className="h-11 rounded-xl border border-[#DCE6E0] bg-white px-4 text-sm font-bold text-auth-text hover:bg-[#F7FBF8] disabled:opacity-50"
            >
              Cancel
            </button>
            <button
              type="button"
              disabled={pending}
              onClick={confirm}
              className={`inline-flex h-11 items-center justify-center gap-2 rounded-xl px-4 text-sm font-bold text-white disabled:opacity-60 ${
                isApprove
                  ? "bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)]"
                  : "bg-red-600 hover:bg-red-700"
              }`}
            >
              {pending ? <Loader2 className="h-4 w-4 animate-spin" /> : null}
              {isApprove ? "Confirm approve" : "Confirm reject"}
            </button>
          </div>
        </div>
      </div>
    </div>
  );
}

function MobileBorrowerCard({
  borrower,
  canApprove = false,
  checked,
  onToggle,
  onView,
  onEdit,
  onDelete,
  onRequestApproval,
}: {
  borrower: BorrowerRecord;
  canApprove?: boolean;
  checked: boolean;
  onToggle: () => void;
  onView: () => void;
  onEdit: () => void;
  onDelete?: () => void;
  onRequestApproval: (action: "approve" | "reject") => void;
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
            <RowActions
              borrower={borrower}
              canDelete={canApprove}
              onView={onView}
              onEdit={onEdit}
              onDelete={onDelete}
            />
          </div>
          <p className="mt-2 text-sm text-auth-muted">{mobileLabel(borrower)}</p>
          <p className="mt-1 text-sm text-auth-muted">{placeLabel(borrower)}</p>
          <div className="mt-3 flex flex-wrap items-center gap-2">
            <LoanPill status={borrower.loanStatus} />
            <StatusCell
              status={borrower.status}
              canApprove={canApprove}
              onApprove={() => onRequestApproval("approve")}
              onReject={() => onRequestApproval("reject")}
            />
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
