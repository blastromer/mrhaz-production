"use client";

import { useEffect, useMemo, useState, useTransition, type ReactNode } from "react";
import { useRouter } from "next/navigation";
import {
  Banknote,
  CheckCircle2,
  ChevronLeft,
  ChevronRight,
  HandCoins,
  Loader2,
  RefreshCw,
  Users,
  Wallet,
  X,
} from "lucide-react";
import { recordCollectionPayment } from "@/app/actions/collections";
import { MobileCollapsibleStats } from "@/components/app/mobile-collapsible-stats";
import { usePageSearch } from "@/components/app/page-search";
import type {
  CollectionBoard,
  CollectionCollectorTab,
  CollectionLoanItem,
  LoanStatus,
} from "@/lib/lending/types";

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

type CollectTarget = {
  loan: CollectionLoanItem;
  weekNo: number;
  amount: number;
  paidOn: string;
  notes: string;
};

export function CollectionsPage({
  board,
  viewerIsCollector = false,
}: {
  board: CollectionBoard;
  viewerIsCollector?: boolean;
}) {
  const router = useRouter();
  const [collectorId, setCollectorId] = useState(board.collectors[0]?.id ?? "");
  const { query, setQuery } = usePageSearch();
  const [showCollected, setShowCollected] = useState(false);
  const [page, setPage] = useState(1);
  const [collecting, setCollecting] = useState<CollectTarget | null>(null);
  const showCollectorPicker = !viewerIsCollector && board.collectors.length > 1;

  useEffect(() => {
    if (!board.collectors.some((collector) => collector.id === collectorId)) {
      setCollectorId(board.collectors[0]?.id ?? "");
    }
  }, [board.collectors, collectorId]);

  const selectedCollector = board.collectors.find((collector) => collector.id === collectorId);

  const collectorLoans = useMemo(() => {
    const q = query.trim().toLowerCase();
    return board.loans.filter((loan) => {
      if (loan.collectorId !== collectorId) return false;
      const isDue = loan.nextWeekNo !== null;
      if (!showCollected && !isDue) return false;
      if (!q) return true;
      return (
        loan.borrowerName.toLowerCase().includes(q) ||
        loan.accountNo.toLowerCase().includes(q) ||
        loan.loanNo.toLowerCase().includes(q)
      );
    });
  }, [board.loans, collectorId, query, showCollected]);

  const dueLoans = collectorLoans.filter((loan) => loan.nextWeekNo !== null);
  const dueAmount = dueLoans.reduce((sum, loan) => sum + loan.weeklyDue, 0);
  const totalPages = Math.max(1, Math.ceil(collectorLoans.length / PAGE_SIZE));
  const currentPage = Math.min(page, totalPages);
  const pageRows = collectorLoans.slice((currentPage - 1) * PAGE_SIZE, currentPage * PAGE_SIZE);
  const rangeStart = collectorLoans.length === 0 ? 0 : (currentPage - 1) * PAGE_SIZE + 1;
  const rangeEnd = Math.min(currentPage * PAGE_SIZE, collectorLoans.length);
  const pageButtons = buildPageButtons(currentPage, totalPages);

  useEffect(() => {
    setPage(1);
  }, [collectorId, query, showCollected]);

  function openCollect(loan: CollectionLoanItem) {
    if (!loan.nextWeekNo) return;
    setCollecting({
      loan,
      weekNo: loan.nextWeekNo,
      amount: loan.weeklyDue || 0,
      paidOn: board.todayIso,
      notes: "",
    });
  }

  return (
    <div className="space-y-4 sm:space-y-5">
      <MobileCollapsibleStats className="grid-cols-1 gap-3 sm:grid-cols-2 sm:gap-4 xl:grid-cols-4">
        <StatCard
          label={viewerIsCollector ? "Active loans" : "Collectors on route"}
          value={String(
            viewerIsCollector
              ? selectedCollector?.activeLoans ?? 0
              : board.collectors.length,
          )}
          icon={<Users className="h-5 w-5" />}
          accent="teal"
        />
        <StatCard
          label="Due this collector"
          value={String(selectedCollector?.dueCount ?? 0)}
          icon={<HandCoins className="h-5 w-5" />}
          accent="green"
        />
        <StatCard
          label="Expected collection"
          value={pesos.format(selectedCollector?.dueAmount ?? 0)}
          icon={<Wallet className="h-5 w-5" />}
          accent="purple"
        />
        <StatCard
          label="Collected today"
          value={pesos.format(selectedCollector?.collectedToday ?? 0)}
          icon={<Banknote className="h-5 w-5" />}
          accent="amber"
        />
      </MobileCollapsibleStats>

      <section className="overflow-hidden rounded-[22px] bg-white shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px]">
        <div className="border-b border-[#E4EEE8] p-4 sm:p-5">
          <div className="flex flex-col gap-1 sm:flex-row sm:items-end sm:justify-between">
            <div>
              <h2 className="text-base font-extrabold text-auth-text">
                {viewerIsCollector ? "My collections" : "Collection by collector"}
              </h2>
              <p className="text-sm text-auth-muted">
                {viewerIsCollector
                  ? "Post weekly payments for your assigned active loans."
                  : "Pick a collector, then post weekly payments for their active loans."}
              </p>
            </div>
            {selectedCollector ? (
              <p className="text-sm font-semibold text-auth-muted">
                {selectedCollector.area} · {selectedCollector.collectorNo}
              </p>
            ) : null}
          </div>

          {board.collectors.length === 0 ? (
            <p className="mt-4 rounded-2xl bg-[#F7FBF8] px-4 py-6 text-center text-sm text-auth-muted">
              {viewerIsCollector
                ? "No collector profile is linked to your login yet."
                : "No active collectors yet. Add one from the Collectors page."}
            </p>
          ) : showCollectorPicker ? (
            <div className="mt-4 flex gap-2 overflow-x-auto pb-1">
              {board.collectors.map((collector) => (
                <CollectorChip
                  key={collector.id}
                  collector={collector}
                  active={collector.id === collectorId}
                  onClick={() => {
                    setCollectorId(collector.id);
                    setQuery("");
                  }}
                />
              ))}
            </div>
          ) : selectedCollector ? (
            <div className="mt-4">
              <CollectorChip collector={selectedCollector} active onClick={() => undefined} />
            </div>
          ) : null}
        </div>

        <div className="flex flex-col gap-3 border-b border-[#E4EEE8] p-4 sm:flex-row sm:flex-wrap sm:items-center sm:p-5">
          <label className="inline-flex items-center gap-2 rounded-full border border-[#DCE6E0] bg-white px-3 py-2 text-sm font-semibold text-auth-text">
            <input
              type="checkbox"
              checked={showCollected}
              onChange={(event) => setShowCollected(event.target.checked)}
              className="h-4 w-4 rounded border-[#DCE6E0] text-brand-800"
            />
            Show fully dated
          </label>
          <button
            type="button"
            onClick={() => {
              setQuery("");
              setShowCollected(false);
              router.refresh();
            }}
            className="inline-flex h-11 items-center justify-center gap-2 rounded-full border border-[#DCE6E0] bg-white px-4 text-sm font-bold text-auth-text hover:bg-[#F7FBF8]"
          >
            <RefreshCw className="h-4 w-4" />
            Refresh
          </button>
        </div>

        <div className="divide-y divide-[#EEF3EF] xl:hidden">
          {pageRows.length === 0 ? (
            <p className="px-4 py-10 text-center text-sm text-auth-muted">
              No loans to collect for this collector.
            </p>
          ) : (
            pageRows.map((loan) => (
              <MobileCollectionCard key={loan.id} loan={loan} onCollect={() => openCollect(loan)} />
            ))
          )}
        </div>

        <div className="hidden overflow-x-auto xl:block">
          <table className="min-w-[980px] w-full text-left text-sm">
            <thead className="bg-[#F7FBF8] text-xs tracking-wide text-auth-muted uppercase">
              <tr>
                <th className="px-5 py-3.5 font-bold">Borrower</th>
                <th className="px-5 py-3.5 font-bold">Loan</th>
                <th className="px-5 py-3.5 font-bold">Weekly due</th>
                <th className="px-5 py-3.5 font-bold">Next week</th>
                <th className="px-5 py-3.5 font-bold">Last paid</th>
                <th className="px-5 py-3.5 font-bold">Balance</th>
                <th className="px-5 py-3.5 font-bold">Status</th>
                <th className="px-5 py-3.5 font-bold">Action</th>
              </tr>
            </thead>
            <tbody>
              {pageRows.length === 0 ? (
                <tr>
                  <td colSpan={8} className="px-5 py-12 text-center text-auth-muted">
                    No loans to collect for this collector.
                  </td>
                </tr>
              ) : (
                pageRows.map((loan) => (
                  <tr key={loan.id} className="border-t border-[#EEF3EF] hover:bg-[#FBFDFC]">
                    <td className="px-5 py-3.5">
                      <div className="flex items-center gap-3">
                        <Avatar name={loan.borrowerName} color={loan.avatarColor} />
                        <div className="min-w-0">
                          <p className="font-semibold text-auth-text">{loan.borrowerName}</p>
                          <p className="text-xs text-auth-muted">{loan.accountNo}</p>
                        </div>
                      </div>
                    </td>
                    <td className="px-5 py-3.5 font-semibold text-auth-text">{loan.loanNo}</td>
                    <td className="px-5 py-3.5 font-bold text-auth-text">
                      {pesos.format(loan.weeklyDue)}
                    </td>
                    <td className="px-5 py-3.5">
                      {loan.nextWeekNo ? (
                        <span className="inline-flex rounded-full bg-[#E8F8EC] px-2.5 py-1 text-xs font-bold text-brand-800">
                          Week {loan.nextWeekNo}
                        </span>
                      ) : (
                        <span className="text-auth-muted">—</span>
                      )}
                    </td>
                    <td className="px-5 py-3.5 whitespace-nowrap text-auth-muted">
                      {loan.lastPaidOn}
                    </td>
                    <td className="px-5 py-3.5 font-bold text-auth-text">
                      {pesos.format(loan.outstanding)}
                    </td>
                    <td className="px-5 py-3.5">
                      <StatusBadge status={loan.status} />
                    </td>
                    <td className="px-5 py-3.5">
                      {loan.nextWeekNo ? (
                        <button
                          type="button"
                          onClick={() => openCollect(loan)}
                          className="inline-flex h-9 items-center justify-center gap-1.5 rounded-full bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] px-3 text-xs font-bold text-white"
                        >
                          <HandCoins className="h-3.5 w-3.5" />
                          Collect
                        </button>
                      ) : (
                        <span className="inline-flex items-center gap-1 text-xs font-bold text-brand-800">
                          <CheckCircle2 className="h-3.5 w-3.5" />
                          Dated
                        </span>
                      )}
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
            of <span className="font-semibold text-auth-text">{collectorLoans.length}</span> loans
            {dueLoans.length > 0 ? (
              <>
                {" "}
                · due <span className="font-semibold text-auth-text">{pesos.format(dueAmount)}</span>
              </>
            ) : null}
          </p>

          <div className="flex flex-wrap items-center gap-1.5">
            <PagerButton
              label="Previous page"
              disabled={currentPage <= 1}
              onClick={() => setPage((value) => Math.max(1, value - 1))}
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
              onClick={() => setPage((value) => Math.min(totalPages, value + 1))}
            >
              <ChevronRight className="h-4 w-4" />
            </PagerButton>
          </div>
        </div>
      </section>

      {collecting ? (
        <CollectPaymentModal
          target={collecting}
          onChange={setCollecting}
          onClose={() => setCollecting(null)}
          onSaved={() => {
            setCollecting(null);
            router.refresh();
          }}
        />
      ) : null}
    </div>
  );
}

function CollectPaymentModal({
  target,
  onChange,
  onClose,
  onSaved,
}: {
  target: CollectTarget;
  onChange: (next: CollectTarget) => void;
  onClose: () => void;
  onSaved: () => void;
}) {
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

  function handleSave() {
    setError(null);
    startTransition(async () => {
      const result = await recordCollectionPayment({
        loanId: target.loan.id,
        weekNo: target.weekNo,
        amount: target.amount,
        paidOn: target.paidOn,
        notes: target.notes,
      });
      if (result.error) {
        setError(result.error);
        return;
      }
      onSaved();
    });
  }

  return (
    <div
      className="fixed inset-0 z-50 flex items-end justify-center bg-black/40 p-4 sm:items-center"
      role="dialog"
      aria-modal="true"
      aria-labelledby="collect-payment-title"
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
              Record collection
            </p>
            <h2 id="collect-payment-title" className="mt-1 truncate text-lg font-extrabold text-auth-text">
              {target.loan.loanNo}
            </h2>
            <p className="mt-0.5 truncate text-sm text-auth-muted">
              {target.loan.borrowerName} · {target.loan.accountNo}
            </p>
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

        <div className="space-y-4 px-5 py-5">
          <div className="grid grid-cols-2 gap-3 rounded-2xl bg-[#F7FBF8] p-4 ring-1 ring-[#E4EEE8]">
            <div>
              <p className="text-xs font-semibold text-auth-muted">Weekly due</p>
              <p className="mt-1 font-bold text-auth-text">{pesos.format(target.loan.weeklyDue)}</p>
            </div>
            <div>
              <p className="text-xs font-semibold text-auth-muted">Balance</p>
              <p className="mt-1 font-bold text-auth-text">
                {pesos.format(target.loan.outstanding)}
              </p>
            </div>
          </div>

          <div className="grid grid-cols-2 gap-3">
            <label className="block">
              <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
                Week no.
              </span>
              <input
                type="number"
                min={1}
                max={target.loan.termWeeks}
                value={target.weekNo}
                onChange={(event) =>
                  onChange({ ...target, weekNo: Number(event.target.value) })
                }
                className="h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold text-auth-text outline-none focus:border-brand-600"
              />
            </label>
            <label className="block">
              <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
                Paid on
              </span>
              <input
                type="date"
                value={target.paidOn}
                onChange={(event) => onChange({ ...target, paidOn: event.target.value })}
                className="h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold text-auth-text outline-none focus:border-brand-600"
              />
            </label>
          </div>

          <label className="block">
            <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
              Amount
            </span>
            <input
              type="number"
              min={0}
              step="0.01"
              value={target.amount}
              onChange={(event) =>
                onChange({ ...target, amount: Number(event.target.value) })
              }
              className="h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold text-auth-text outline-none focus:border-brand-600"
            />
          </label>

          <label className="block">
            <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
              Notes
            </span>
            <input
              type="text"
              value={target.notes}
              onChange={(event) => onChange({ ...target, notes: event.target.value })}
              placeholder="Optional"
              className="h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold text-auth-text outline-none placeholder:text-auth-muted/70 focus:border-brand-600"
            />
          </label>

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
            onClick={handleSave}
            className="inline-flex h-11 items-center justify-center gap-2 rounded-xl bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] px-5 text-sm font-bold text-white shadow-sm disabled:opacity-50"
          >
            {pending ? <Loader2 className="h-4 w-4 animate-spin" /> : null}
            Post payment
          </button>
        </div>
      </div>
    </div>
  );
}

function CollectorChip({
  collector,
  active,
  onClick,
}: {
  collector: CollectionCollectorTab;
  active: boolean;
  onClick: () => void;
}) {
  return (
    <button
      type="button"
      onClick={onClick}
      className={`flex min-w-[11.5rem] shrink-0 items-center gap-3 rounded-2xl px-3 py-2.5 text-left transition ${
        active
          ? "bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] text-white shadow-sm"
          : "bg-[#F3F7F4] text-auth-text hover:bg-[#E8F0EA]"
      }`}
    >
      <span
        className={`grid h-9 w-9 place-items-center rounded-full text-xs font-bold ${
          active ? "bg-white/20 text-white" : "text-white"
        }`}
        style={active ? undefined : { backgroundColor: collector.avatarColor }}
      >
        {initials(collector.fullName)}
      </span>
      <span className="min-w-0">
        <span className="block truncate text-sm font-bold">{collector.fullName}</span>
        <span className={`block text-xs ${active ? "text-white/80" : "text-auth-muted"}`}>
          {collector.dueCount} due · {pesos.format(collector.dueAmount)}
        </span>
      </span>
    </button>
  );
}

function MobileCollectionCard({
  loan,
  onCollect,
}: {
  loan: CollectionLoanItem;
  onCollect: () => void;
}) {
  return (
    <article className="px-4 py-4">
      <div className="flex items-start gap-3">
        <Avatar name={loan.borrowerName} color={loan.avatarColor} />
        <div className="min-w-0 flex-1">
          <div className="flex items-start justify-between gap-3">
            <div className="min-w-0">
              <p className="truncate font-bold text-auth-text">{loan.borrowerName}</p>
              <p className="mt-0.5 text-xs font-semibold text-auth-muted">
                {loan.loanNo} · {loan.accountNo}
              </p>
            </div>
            <StatusBadge status={loan.status} />
          </div>

          <div className="mt-3 grid grid-cols-2 gap-2 text-sm">
            <div>
              <p className="text-xs text-auth-muted">Weekly due</p>
              <p className="font-bold text-auth-text">{pesos.format(loan.weeklyDue)}</p>
            </div>
            <div>
              <p className="text-xs text-auth-muted">Balance</p>
              <p className="font-bold text-auth-text">{pesos.format(loan.outstanding)}</p>
            </div>
            <div>
              <p className="text-xs text-auth-muted">Next week</p>
              <p className="font-semibold text-auth-text">
                {loan.nextWeekNo ? `Week ${loan.nextWeekNo}` : "—"}
              </p>
            </div>
            <div>
              <p className="text-xs text-auth-muted">Last paid</p>
              <p className="font-semibold text-auth-text">{loan.lastPaidOn}</p>
            </div>
          </div>

          {loan.nextWeekNo ? (
            <button
              type="button"
              onClick={onCollect}
              className="mt-3 inline-flex h-10 w-full items-center justify-center gap-2 rounded-full bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] text-sm font-bold text-white"
            >
              <HandCoins className="h-4 w-4" />
              Collect week {loan.nextWeekNo}
            </button>
          ) : null}
        </div>
      </div>
    </article>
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

function StatusBadge({ status }: { status: LoanStatus }) {
  const styles: Record<LoanStatus, string> = {
    Active: "bg-[#E8F8EC] text-brand-800",
    Completed: "bg-[#E0F2FE] text-sky-700",
    Overdue: "bg-[#FEE2E2] text-red-600",
    "For Renewal": "bg-[#F3E8FF] text-violet-700",
  };

  return (
    <span
      className={`inline-flex items-center rounded-full px-2.5 py-1 text-xs font-bold ${styles[status]}`}
    >
      {status}
    </span>
  );
}

function StatCard({
  label,
  value,
  icon,
  accent,
}: {
  label: string;
  value: string;
  icon: ReactNode;
  accent: "green" | "teal" | "purple" | "amber";
}) {
  const accents = {
    green: { icon: "bg-[#E8F8EC] text-[#0A7A3B]", wash: "from-[#E8F8EC]/80" },
    teal: { icon: "bg-[#E6F7F4] text-[#0F766E]", wash: "from-[#E6F7F4]/70" },
    purple: { icon: "bg-[#F3E8FF] text-[#7C3AED]", wash: "from-[#F3E8FF]/80" },
    amber: { icon: "bg-[#FEF3C7] text-[#B45309]", wash: "from-[#FEF3C7]/80" },
  }[accent];

  return (
    <div className="relative overflow-hidden rounded-[22px] bg-white p-4 shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px] sm:p-5">
      <div
        className={`pointer-events-none absolute inset-x-0 bottom-0 h-16 bg-gradient-to-t ${accents.wash} to-transparent`}
      />
      <div className="relative flex items-start justify-between gap-3">
        <div className="min-w-0">
          <p className="text-sm font-semibold text-auth-muted">{label}</p>
          <p className="mt-2 truncate text-2xl font-extrabold tracking-tight text-auth-text sm:text-3xl">
            {value}
          </p>
        </div>
        <div className={`grid h-11 w-11 shrink-0 place-items-center rounded-2xl ${accents.icon}`}>
          {icon}
        </div>
      </div>
    </div>
  );
}

function PagerButton({
  label,
  disabled,
  onClick,
  children,
}: {
  label: string;
  disabled: boolean;
  onClick: () => void;
  children: ReactNode;
}) {
  return (
    <button
      type="button"
      aria-label={label}
      disabled={disabled}
      onClick={onClick}
      className="inline-flex h-9 w-9 items-center justify-center rounded-xl border border-[#DCE6E0] bg-white text-auth-text hover:bg-[#F7FBF8] disabled:cursor-not-allowed disabled:opacity-40"
    >
      {children}
    </button>
  );
}

function buildPageButtons(current: number, total: number): Array<number | "…"> {
  if (total <= 7) return Array.from({ length: total }, (_, index) => index + 1);

  const pages = new Set<number>([1, total, current, current - 1, current + 1, 2, total - 1]);
  const sorted = [...pages].filter((page) => page >= 1 && page <= total).sort((a, b) => a - b);
  const result: Array<number | "…"> = [];

  for (let index = 0; index < sorted.length; index += 1) {
    const pageNum = sorted[index];
    const prev = sorted[index - 1];
    if (prev && pageNum - prev > 1) result.push("…");
    result.push(pageNum);
  }

  return result;
}
