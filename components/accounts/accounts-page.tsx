"use client";

import { useEffect, useMemo, useRef, useState, useTransition, type ReactNode } from "react";
import { useRouter } from "next/navigation";
import {
  AlertTriangle,
  CheckCircle2,
  ChevronDown,
  ChevronLeft,
  ChevronRight,
  ChevronRight as ChevronCollapsed,
  Eye,
  Loader2,
  MoreHorizontal,
  Pencil,
  Plus,
  RefreshCw,
  Search,
  Trash2,
  Users,
  Wallet,
  X,
} from "lucide-react";
import { deleteLoanAccount } from "@/app/actions/loans";
import { AddAccountModal } from "@/components/accounts/add-account-modal";
import { LoanEditModal } from "@/components/loans/loan-edit-modal";
import { LoanPaymentsViewModal } from "@/components/loans/loan-payments-view-modal";
import {
  accountUnitsFromPrincipal,
  type AccountHealth,
  type BorrowerAccountGroup,
  type BorrowerAccountItem,
} from "@/lib/lending/types";

type TabKey = "all" | "with-accounts" | "renewed" | "delinquent" | "inactive";

const PAGE_SIZE = 10;

const pesos = new Intl.NumberFormat("en-PH", {
  style: "currency",
  currency: "PHP",
  minimumFractionDigits: 2,
});

function initials(name: string) {
  return name
    .split(/\s+/)
    .slice(0, 2)
    .map((part) => part[0]?.toUpperCase() ?? "")
    .join("");
}

function summarizeGroups(groups: BorrowerAccountGroup[]) {
  return {
    borrowers: groups.length,
    accounts: groups.reduce((sum, g) => sum + g.accountUnits, 0),
    accountsActive: groups.reduce((sum, g) => sum + g.activeAccountUnits, 0),
    withAccounts: groups.filter((g) => g.accountCount > 0).length,
    renewed: groups.filter((g) => g.renewedCount > 0).length,
    delinquent: groups.filter((g) => g.delinquentCount > 0).length,
    inactive: groups.filter((g) => g.health === "Inactive" || g.health === "Completed").length,
  };
}

export function AccountsPage({ groups }: { groups: BorrowerAccountGroup[] }) {
  const summary = useMemo(() => summarizeGroups(groups), [groups]);
  const collectors = useMemo(
    () =>
      [
        ...new Set(
          groups
            .map((g) => g.collectorName)
            .filter((name): name is string => Boolean(name && name !== "—")),
        ),
      ].sort(),
    [groups],
  );

  const [tab, setTab] = useState<TabKey>("all");
  const [query, setQuery] = useState("");
  const [collectorFilter, setCollectorFilter] = useState("all");
  const [healthFilter, setHealthFilter] = useState<"all" | AccountHealth>("all");
  const [page, setPage] = useState(1);
  const [expanded, setExpanded] = useState<Set<string>>(new Set());
  const [deletingAccount, setDeletingAccount] = useState<BorrowerAccountItem | null>(null);
  const [viewingLoanId, setViewingLoanId] = useState<string | null>(null);
  const [editingLoanId, setEditingLoanId] = useState<string | null>(null);
  const [addingAccount, setAddingAccount] = useState(false);
  const [addBorrowerId, setAddBorrowerId] = useState<string | null>(null);

  const filtered = useMemo(() => {
    const q = query.trim().toLowerCase();
    return groups.filter((group) => {
      if (tab === "with-accounts" && group.accountCount === 0) return false;
      if (tab === "renewed" && group.renewedCount === 0) return false;
      if (tab === "delinquent" && group.delinquentCount === 0) return false;
      if (
        tab === "inactive" &&
        group.health !== "Inactive" &&
        group.health !== "Completed"
      ) {
        return false;
      }

      if (collectorFilter !== "all" && group.collectorName !== collectorFilter) return false;
      if (healthFilter !== "all" && group.health !== healthFilter) return false;

      if (!q) return true;
      return (
        group.fullName.toLowerCase().includes(q) ||
        group.accountNo.toLowerCase().includes(q) ||
        group.mobile.replace(/\s+/g, "").includes(q.replace(/\s+/g, "")) ||
        group.accounts.some(
          (account) =>
            account.loanNo.toLowerCase().includes(q) ||
            account.accountNo.toLowerCase().includes(q),
        )
      );
    });
  }, [groups, tab, query, collectorFilter, healthFilter]);

  const totalPages = Math.max(1, Math.ceil(filtered.length / PAGE_SIZE));
  const currentPage = Math.min(page, totalPages);
  const pageRows = filtered.slice((currentPage - 1) * PAGE_SIZE, currentPage * PAGE_SIZE);
  const rangeStart = filtered.length === 0 ? 0 : (currentPage - 1) * PAGE_SIZE + 1;
  const rangeEnd = Math.min(currentPage * PAGE_SIZE, filtered.length);
  const pageButtons = buildPageButtons(currentPage, totalPages);

  function resetFilters() {
    setTab("all");
    setQuery("");
    setCollectorFilter("all");
    setHealthFilter("all");
    setPage(1);
  }

  function toggleExpanded(id: string) {
    setExpanded((prev) => {
      const next = new Set(prev);
      if (next.has(id)) next.delete(id);
      else next.add(id);
      return next;
    });
  }

  return (
    <div className="space-y-4 sm:space-y-5">
      <section className="grid grid-cols-1 gap-3 sm:grid-cols-2 xl:grid-cols-5 sm:gap-4">
        <StatCard
          label="Borrowers"
          value={String(summary.borrowers)}
          icon={<Users className="h-5 w-5" />}
          accent="teal"
        />
        <StatCard
          label="Total Accounts Active"
          value={String(summary.accountsActive)}
          icon={<CheckCircle2 className="h-5 w-5" />}
          accent="green"
        />
        <StatCard
          label="Total Accounts"
          value={String(summary.accounts)}
          icon={<Wallet className="h-5 w-5" />}
          accent="amber"
          badge="~₱5,000 each"
        />
        <StatCard
          label="With Renewal"
          value={String(summary.renewed)}
          icon={<RefreshCw className="h-5 w-5" />}
          accent="purple"
        />
        <StatCard
          label="Delinquent"
          value={String(summary.delinquent)}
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
                label={`All Borrowers (${summary.borrowers})`}
                onClick={() => {
                  setTab("all");
                  setPage(1);
                }}
              />
              <TabChip
                active={tab === "with-accounts"}
                label={`With Accounts (${summary.withAccounts})`}
                onClick={() => {
                  setTab("with-accounts");
                  setPage(1);
                }}
              />
              <TabChip
                active={tab === "renewed"}
                label={`Renewed (${summary.renewed})`}
                onClick={() => {
                  setTab("renewed");
                  setPage(1);
                }}
              />
              <TabChip
                active={tab === "delinquent"}
                label={`Delinquent (${summary.delinquent})`}
                onClick={() => {
                  setTab("delinquent");
                  setPage(1);
                }}
              />
              <TabChip
                active={tab === "inactive"}
                label={`Inactive / Done (${summary.inactive})`}
                onClick={() => {
                  setTab("inactive");
                  setPage(1);
                }}
              />
            </div>

            <button
              type="button"
              onClick={() => {
                const preferred =
                  filtered.length === 1
                    ? filtered[0].id
                    : filtered.find((group) => group.accountCount === 0)?.id ?? null;
                setAddBorrowerId(preferred);
                setAddingAccount(true);
              }}
              className="inline-flex h-11 items-center justify-center gap-2 rounded-full bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] px-4 text-sm font-bold text-white shadow-[0_10px_20px_-12px_rgba(8,122,58,0.8)]"
            >
              <Plus className="h-4 w-4" />
              Add Account
            </button>
          </div>

          <div className="flex flex-col gap-3 xl:flex-row xl:items-center">
            <label className="relative min-w-0 flex-1">
              <span className="sr-only">Search borrowers</span>
              <Search className="pointer-events-none absolute top-1/2 left-3.5 h-4 w-4 -translate-y-1/2 text-auth-muted" />
              <input
                type="search"
                value={query}
                onChange={(event) => {
                  setQuery(event.target.value);
                  setPage(1);
                }}
                placeholder="Search borrower, account no., or loan no..."
                className="h-11 w-full rounded-full border border-[#DCE6E0] bg-[#F7FBF8] pr-4 pl-10 text-sm text-auth-text outline-none placeholder:text-auth-muted/70 focus:border-brand-600 focus:ring-4 focus:ring-[rgba(22,163,74,0.12)]"
              />
            </label>

            <div className="flex flex-col gap-3 sm:flex-row sm:flex-wrap sm:items-center">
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

              <select
                value={healthFilter}
                onChange={(event) => {
                  setHealthFilter(event.target.value as "all" | AccountHealth);
                  setPage(1);
                }}
                className="h-11 min-w-[10rem] rounded-full border border-[#DCE6E0] bg-white px-4 text-sm font-semibold text-auth-text outline-none focus:border-brand-600"
              >
                <option value="all">All Health</option>
                <option value="Active">Active</option>
                <option value="For Renewal">For Renewal</option>
                <option value="Delinquent">Delinquent</option>
                <option value="Completed">Completed</option>
                <option value="Inactive">Inactive</option>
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
            <p className="px-4 py-10 text-center text-sm text-auth-muted">
              No borrowers match your filters.
            </p>
          ) : (
            pageRows.map((group) => {
              const open = expanded.has(group.id);
              return (
                <div key={group.id}>
                  <button
                    type="button"
                    onClick={() => toggleExpanded(group.id)}
                    className="flex w-full items-start gap-3 px-4 py-4 text-left"
                  >
                    <span className="mt-2 text-auth-muted">
                      {open ? (
                        <ChevronDown className="h-4 w-4" />
                      ) : (
                        <ChevronCollapsed className="h-4 w-4" />
                      )}
                    </span>
                    <Avatar name={group.fullName} color={group.avatarColor} />
                    <div className="min-w-0 flex-1">
                      <p className="font-bold text-auth-text">{group.fullName}</p>
                      <p className="mt-0.5 text-xs font-semibold text-auth-muted">
                        {group.accountNo} · {group.accountUnits} account
                        {group.accountUnits === 1 ? "" : "s"}
                      </p>
                      <div className="mt-2 flex flex-wrap items-center gap-2">
                        <HealthBadge status={group.health} />
                        {group.renewedCount > 0 ? (
                          <span className="rounded-full bg-[#F3E8FF] px-2.5 py-1 text-xs font-bold text-violet-700">
                            {group.renewedCount} renewed
                          </span>
                        ) : null}
                        <span className="text-sm font-bold text-auth-text">
                          {pesos.format(group.totalOutstanding)}
                        </span>
                      </div>
                    </div>
                  </button>
                  {open ? (
                    <div className="space-y-2 bg-[#F7FBF8] px-4 py-3">
                      {group.accounts.length === 0 ? (
                        <p className="text-sm text-auth-muted">No accounts yet.</p>
                      ) : (
                        group.accounts.map((account) => (
                          <AccountCard
                            key={account.id}
                            account={account}
                            onView={() => setViewingLoanId(account.id)}
                            onEdit={() => setEditingLoanId(account.id)}
                            onDelete={() => setDeletingAccount(account)}
                          />
                        ))
                      )}
                    </div>
                  ) : null}
                </div>
              );
            })
          )}
        </div>

        <div className="hidden overflow-x-auto xl:block">
          <table className="min-w-[1080px] w-full text-left text-sm">
            <thead className="bg-[#F7FBF8] text-xs tracking-wide text-auth-muted uppercase">
              <tr>
                <th className="w-12 px-5 py-3.5" />
                <th className="px-5 py-3.5 font-bold">Borrower</th>
                <th className="px-5 py-3.5 font-bold">Accounts</th>
                <th className="px-5 py-3.5 font-bold">Principal Total</th>
                <th className="px-5 py-3.5 font-bold">Outstanding</th>
                <th className="px-5 py-3.5 font-bold">Renewals</th>
                <th className="px-5 py-3.5 font-bold">Collector</th>
                <th className="px-5 py-3.5 font-bold">Health</th>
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
                pageRows.map((group) => {
                  const open = expanded.has(group.id);
                  return (
                    <BorrowerExpandableRow
                      key={group.id}
                      group={group}
                      open={open}
                      onToggle={() => toggleExpanded(group.id)}
                      onViewAccount={(account) => setViewingLoanId(account.id)}
                      onEditAccount={(account) => setEditingLoanId(account.id)}
                      onDeleteAccount={setDeletingAccount}
                    />
                  );
                })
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

      {addingAccount ? (
        <AddAccountModal
          groups={groups}
          initialBorrowerId={addBorrowerId}
          onClose={() => {
            setAddingAccount(false);
            setAddBorrowerId(null);
          }}
        />
      ) : null}

      {viewingLoanId && !editingLoanId ? (
        <LoanPaymentsViewModal
          loanId={viewingLoanId}
          onClose={() => setViewingLoanId(null)}
          onEdit={() => {
            setEditingLoanId(viewingLoanId);
            setViewingLoanId(null);
          }}
        />
      ) : null}

      {editingLoanId ? (
        <LoanEditModal loanId={editingLoanId} onClose={() => setEditingLoanId(null)} />
      ) : null}

      {deletingAccount ? (
        <DeleteAccountModal
          account={deletingAccount}
          onClose={() => setDeletingAccount(null)}
        />
      ) : null}
    </div>
  );
}

function BorrowerExpandableRow({
  group,
  open,
  onToggle,
  onViewAccount,
  onEditAccount,
  onDeleteAccount,
}: {
  group: BorrowerAccountGroup;
  open: boolean;
  onToggle: () => void;
  onViewAccount: (account: BorrowerAccountItem) => void;
  onEditAccount: (account: BorrowerAccountItem) => void;
  onDeleteAccount: (account: BorrowerAccountItem) => void;
}) {
  return (
    <>
      <tr
        className="cursor-pointer border-t border-[#EEF3EF] hover:bg-[#FBFDFC]"
        onClick={onToggle}
      >
        <td className="px-5 py-3.5 text-auth-muted">
          {open ? <ChevronDown className="h-4 w-4" /> : <ChevronCollapsed className="h-4 w-4" />}
        </td>
        <td className="px-5 py-3.5">
          <div className="flex items-center gap-3">
            <Avatar name={group.fullName} color={group.avatarColor} />
            <div className="min-w-0">
              <p className="font-semibold text-auth-text">{group.fullName}</p>
              <p className="text-xs text-auth-muted">
                {group.accountNo} · {group.mobile}
              </p>
            </div>
          </div>
        </td>
        <td className="px-5 py-3.5">
          <span className="inline-flex rounded-full bg-[#E8F8EC] px-2.5 py-1 text-xs font-bold text-brand-800">
            {group.accountUnits} account{group.accountUnits === 1 ? "" : "s"}
          </span>
        </td>
        <td className="px-5 py-3.5 font-bold text-auth-text">
          {pesos.format(group.totalPrincipal)}
        </td>
        <td className="px-5 py-3.5 font-bold text-auth-text">
          {pesos.format(group.totalOutstanding)}
        </td>
        <td className="px-5 py-3.5">
          {group.renewedCount > 0 ? (
            <span className="inline-flex rounded-full bg-[#F3E8FF] px-2.5 py-1 text-xs font-bold text-violet-700">
              {group.renewedCount} renewed
            </span>
          ) : (
            <span className="text-auth-muted">None yet</span>
          )}
        </td>
        <td className="px-5 py-3.5 text-auth-muted">{group.collectorName ?? "—"}</td>
        <td className="px-5 py-3.5">
          <HealthBadge status={group.health} />
        </td>
        <td className="px-5 py-3.5" onClick={(event) => event.stopPropagation()}>
          <RowActions borrowerId={group.id} />
        </td>
      </tr>

      {open ? (
        group.accounts.length === 0 ? (
          <tr className="bg-[#F7FBF8]">
            <td colSpan={9} className="px-5 py-4 text-sm text-auth-muted">
              No loan accounts under this borrower yet.
            </td>
          </tr>
        ) : (
          group.accounts.map((account) => (
            <tr key={account.id} className="bg-[#F7FBF8]">
              <td className="px-5 py-3" />
              <td className="px-5 py-3 pl-14" colSpan={2}>
                <div className="min-w-0">
                  <p className="font-semibold text-auth-text">{account.cycleLabel}</p>
                  <p className="text-xs text-auth-muted">
                    {account.loanNo} · Weekly {account.weeklyDue != null ? pesos.format(account.weeklyDue) : "—"}
                    {account.incomeAmount != null
                      ? ` · Income ${pesos.format(account.incomeAmount)}`
                      : ""}
                  </p>
                </div>
              </td>
              <td className="px-5 py-3 font-bold text-auth-text">
                <p>{pesos.format(account.principal)}</p>
                <p className="text-xs font-semibold text-auth-muted">
                  {accountUnitsFromPrincipal(account.principal)} account
                  {accountUnitsFromPrincipal(account.principal) === 1 ? "" : "s"}
                </p>
              </td>
              <td className="px-5 py-3 font-bold text-auth-text">
                {pesos.format(account.outstanding)}
              </td>
              <td className="px-5 py-3">
                {account.isRenewed ? (
                  <span className="inline-flex items-center gap-1.5 rounded-full bg-[#F3E8FF] px-2.5 py-1 text-xs font-bold text-violet-700">
                    <RefreshCw className="h-3.5 w-3.5" />
                    {account.isLatest ? "Latest renewal" : "Renewed"}
                  </span>
                ) : (
                  <span className="inline-flex rounded-full bg-[#E8F8EC] px-2.5 py-1 text-xs font-bold text-brand-800">
                    First cycle
                  </span>
                )}
              </td>
              <td className="px-5 py-3 text-xs text-auth-muted">
                {account.releaseDate} → {account.dueDate}
                {account.totalPayable != null
                  ? ` · Total ${pesos.format(account.totalPayable)}`
                  : ""}
              </td>
              <td className="px-5 py-3">
                <HealthBadge status={account.status} />
              </td>
              <td className="px-5 py-3">
                <CycleRowActions
                  onView={() => onViewAccount(account)}
                  onEdit={() => onEditAccount(account)}
                  onDelete={() => onDeleteAccount(account)}
                />
              </td>
            </tr>
          ))
        )
      ) : null}
    </>
  );
}

function AccountCard({
  account,
  onView,
  onEdit,
  onDelete,
}: {
  account: BorrowerAccountItem;
  onView: () => void;
  onEdit: () => void;
  onDelete: () => void;
}) {
  return (
    <div className="rounded-2xl bg-white p-3 ring-1 ring-[#E4EEE8]">
      <div className="flex items-start justify-between gap-3">
        <div>
          <p className="font-bold text-auth-text">{account.cycleLabel}</p>
          <p className="text-xs text-auth-muted">{account.loanNo}</p>
        </div>
        <div className="flex items-center gap-2">
          <HealthBadge status={account.status} />
          <CycleRowActions onView={onView} onEdit={onEdit} onDelete={onDelete} />
        </div>
      </div>
      <div className="mt-3 grid grid-cols-2 gap-2 text-sm">
        <div>
          <p className="text-xs text-auth-muted">Principal</p>
          <p className="font-bold text-auth-text">{pesos.format(account.principal)}</p>
        </div>
        <div>
          <p className="text-xs text-auth-muted">Outstanding</p>
          <p className="font-bold text-auth-text">{pesos.format(account.outstanding)}</p>
        </div>
        <div>
          <p className="text-xs text-auth-muted">Weekly</p>
          <p className="font-semibold text-auth-text">
            {account.weeklyDue != null ? pesos.format(account.weeklyDue) : "—"}
          </p>
        </div>
        <div>
          <p className="text-xs text-auth-muted">Income</p>
          <p className="font-semibold text-auth-text">
            {account.incomeAmount != null ? pesos.format(account.incomeAmount) : "—"}
          </p>
        </div>
      </div>
    </div>
  );
}

function DeleteAccountModal({
  account,
  onClose,
}: {
  account: BorrowerAccountItem;
  onClose: () => void;
}) {
  const router = useRouter();
  const [pending, startTransition] = useTransition();
  const [error, setError] = useState<string | null>(null);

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

  function handleDelete() {
    setError(null);
    startTransition(async () => {
      const result = await deleteLoanAccount(account.id);
      if (result.error) {
        setError(result.error);
        return;
      }
      router.refresh();
      onClose();
    });
  }

  return (
    <div
      className="fixed inset-0 z-50 flex items-end justify-center bg-black/40 p-4 sm:items-center"
      role="dialog"
      aria-modal="true"
      aria-labelledby="delete-account-title"
      onClick={() => {
        if (!pending) onClose();
      }}
    >
      <div
        className="w-full max-w-md overflow-hidden rounded-[28px] bg-white shadow-xl ring-1 ring-[#E4EEE8]"
        onClick={(event) => event.stopPropagation()}
      >
        <div className="flex items-start justify-between gap-4 border-b border-[#EEF3EF] px-5 py-4">
          <div className="min-w-0">
            <p className="text-xs font-bold tracking-wide text-auth-muted uppercase">
              Delete account cycle
            </p>
            <h2 id="delete-account-title" className="mt-1 text-lg font-extrabold text-auth-text">
              {account.loanNo}
            </h2>
            <p className="mt-0.5 text-sm text-auth-muted">{account.cycleLabel}</p>
          </div>
          <button
            type="button"
            aria-label="Close"
            disabled={pending}
            onClick={onClose}
            className="inline-flex h-9 w-9 shrink-0 items-center justify-center rounded-xl text-auth-muted hover:bg-[#F3F7F4] hover:text-auth-text disabled:opacity-50"
          >
            <X className="h-5 w-5" />
          </button>
        </div>

        <div className="space-y-3 px-5 py-5">
          <p className="text-sm text-auth-text">
            This permanently removes this loan cycle and all of its payment dates. Use this for
            copy-pasted or mistaken cycles that should not exist.
          </p>
          <div className="rounded-2xl bg-[#FEF2F2] px-4 py-3 text-sm font-semibold text-red-700">
            Principal {pesos.format(account.principal)} · Outstanding{" "}
            {pesos.format(account.outstanding)}
          </div>
          {error ? (
            <p className="rounded-2xl bg-red-50 px-4 py-3 text-sm font-semibold text-red-700">
              {error}
            </p>
          ) : null}
        </div>

        <div className="flex items-center justify-end gap-2 border-t border-[#EEF3EF] px-5 py-4">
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
            onClick={handleDelete}
            className="inline-flex h-11 items-center justify-center gap-2 rounded-xl bg-red-600 px-5 text-sm font-bold text-white shadow-sm hover:bg-red-700 disabled:opacity-50"
          >
            {pending ? <Loader2 className="h-4 w-4 animate-spin" /> : <Trash2 className="h-4 w-4" />}
            Delete cycle
          </button>
        </div>
      </div>
    </div>
  );
}

function HealthBadge({ status }: { status: AccountHealth }) {
  const styles: Record<AccountHealth, string> = {
    Active: "bg-[#E8F8EC] text-brand-800",
    "For Renewal": "bg-[#F3E8FF] text-violet-700",
    Delinquent: "bg-[#FEE2E2] text-red-600",
    Completed: "bg-[#E0F2FE] text-sky-700",
    Inactive: "bg-[#FFF1E6] text-orange-700",
  };

  const icon =
    status === "Delinquent" ? (
      <AlertTriangle className="h-3.5 w-3.5" />
    ) : status === "For Renewal" ? (
      <RefreshCw className="h-3.5 w-3.5" />
    ) : status === "Completed" ? (
      <CheckCircle2 className="h-3.5 w-3.5" />
    ) : (
      <span
        className={`h-2 w-2 rounded-full ${
          status === "Active" ? "bg-brand-600" : "bg-orange-500"
        }`}
      />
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

function StatCard({
  label,
  value,
  icon,
  accent,
  badge,
}: {
  label: string;
  value: string;
  icon: ReactNode;
  accent: "teal" | "green" | "amber" | "purple" | "red";
  badge?: string;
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
          {badge ? (
            <span className="mt-3 inline-flex rounded-full bg-[#E8F8EC] px-2.5 py-1 text-xs font-bold text-brand-800">
              {badge}
            </span>
          ) : null}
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
      {initials(name)}
    </span>
  );
}

function RowActions({ borrowerId }: { borrowerId: string }) {
  const router = useRouter();
  const [open, setOpen] = useState(false);
  const menuRef = useRef<HTMLDivElement>(null);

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

  return (
    <div className="relative" ref={menuRef}>
      <IconAction
        label="More actions"
        onClick={() => setOpen((value) => !value)}
      >
        <MoreHorizontal className="h-4 w-4" />
      </IconAction>

      {open ? (
        <div
          role="menu"
          className="absolute top-9 right-0 z-20 w-40 overflow-hidden rounded-2xl border border-[#E4EEE8] bg-white py-1.5 shadow-xl"
        >
          <button
            type="button"
            role="menuitem"
            className="flex w-full items-center gap-2.5 px-3.5 py-2 text-left text-sm font-semibold text-auth-text hover:bg-[#F7FBF8]"
            onClick={() => {
              setOpen(false);
              router.push(`/accounts/${borrowerId}`);
            }}
          >
            <Eye className="h-4 w-4 text-auth-muted" />
            View
          </button>
          <button
            type="button"
            role="menuitem"
            className="flex w-full items-center gap-2.5 px-3.5 py-2 text-left text-sm font-semibold text-auth-text hover:bg-[#F7FBF8]"
            onClick={() => {
              setOpen(false);
              router.push(`/accounts/${borrowerId}/edit`);
            }}
          >
            <Pencil className="h-4 w-4 text-auth-muted" />
            Edit
          </button>
        </div>
      ) : null}
    </div>
  );
}

function CycleRowActions({
  onView,
  onEdit,
  onDelete,
}: {
  onView: () => void;
  onEdit: () => void;
  onDelete: () => void;
}) {
  return (
    <div className="flex items-center gap-1">
      <IconAction label="View payments" onClick={onView}>
        <Eye className="h-4 w-4" />
      </IconAction>
      <IconAction label="Edit payments" onClick={onEdit}>
        <Pencil className="h-4 w-4" />
      </IconAction>
      <IconAction label="Delete cycle" onClick={onDelete} danger>
        <Trash2 className="h-4 w-4" />
      </IconAction>
    </div>
  );
}

function IconAction({
  label,
  children,
  onClick,
  danger = false,
}: {
  label: string;
  children: ReactNode;
  onClick?: () => void;
  danger?: boolean;
}) {
  return (
    <button
      type="button"
      aria-label={label}
      onClick={onClick}
      className={`inline-flex h-8 w-8 items-center justify-center rounded-lg hover:bg-[#F3F7F4] ${
        danger
          ? "text-red-500 hover:bg-red-50 hover:text-red-600"
          : "text-auth-muted hover:text-auth-text"
      }`}
    >
      {children}
    </button>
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
