"use client";

import {
  useEffect,
  useMemo,
  useState,
  useTransition,
  type ReactNode,
} from "react";
import { useRouter } from "next/navigation";
import {
  Banknote,
  Briefcase,
  Loader2,
  Percent,
  PiggyBank,
  Plus,
  RefreshCw,
  Trash2,
  TrendingDown,
  TrendingUp,
  Wallet,
  X,
} from "lucide-react";
import {
  createFinanceExpense,
  deleteFinanceExpense,
} from "@/app/actions/finance";
import { MobileCollapsibleStats } from "@/components/app/mobile-collapsible-stats";
import { usePageSearch } from "@/components/app/page-search";
import { fridaysInMonth } from "@/lib/lending/finance-dates";
import { COMMISSION_PER_RELEASE } from "@/lib/lending/fees";
import type {
  FinanceExpenseCategory,
  FinanceOverview,
  ReportsPeriod,
} from "@/lib/lending/types";

const pesos = new Intl.NumberFormat("en-PH", {
  style: "currency",
  currency: "PHP",
  minimumFractionDigits: 2,
});

type FinanceTab =
  | "overview"
  | "expenses"
  | "commissions"
  | "salaries"
  | "transactions"
  | "categories";

const TABS: { id: FinanceTab; label: string }[] = [
  { id: "overview", label: "Overview" },
  { id: "expenses", label: "Expenses" },
  { id: "commissions", label: "Commissions" },
  { id: "salaries", label: "Salaries" },
  { id: "transactions", label: "Transactions" },
  { id: "categories", label: "Categories" },
];

const MONTH_NAMES = [
  "January",
  "February",
  "March",
  "April",
  "May",
  "June",
  "July",
  "August",
  "September",
  "October",
  "November",
  "December",
] as const;

function buildMonthOptions(anchorYyyyMm: string) {
  const match = /^(\d{4})-(\d{2})$/.exec(anchorYyyyMm);
  let year = match ? Number(match[1]) : 2026;
  let month = match ? Number(match[2]) : 1;
  if (!Number.isFinite(year) || !Number.isFinite(month) || month < 1 || month > 12) {
    year = 2026;
    month = 1;
  }
  const options: { value: string; label: string }[] = [];
  for (let i = 0; i < 24; i += 1) {
    options.push({
      value: `${year}-${String(month).padStart(2, "0")}`,
      label: `${MONTH_NAMES[month - 1]} ${year}`,
    });
    month -= 1;
    if (month < 1) {
      month = 12;
      year -= 1;
    }
  }
  return options;
}

function buildYearOptions(anchor: string) {
  const parsed = Number(/^\d{4}/.exec(anchor)?.[0]);
  const year = Number.isFinite(parsed) ? parsed : 2026;
  return Array.from({ length: 6 }, (_, index) => String(year - index));
}

function deltaLabel(value: number | null, previousLabel: string) {
  if (value == null) return `vs ${previousLabel}`;
  const sign = value > 0 ? "+" : "";
  return `${sign}${value.toFixed(1)}% vs ${previousLabel}`;
}

function formatShortDate(iso: string) {
  const date = new Date(`${iso}T00:00:00`);
  if (Number.isNaN(date.getTime())) return iso;
  return `${MONTH_NAMES[date.getMonth()].slice(0, 3)} ${String(date.getDate()).padStart(2, "0")}, ${date.getFullYear()}`;
}

function todayIso() {
  const now = new Date();
  return `${now.getFullYear()}-${String(now.getMonth() + 1).padStart(2, "0")}-${String(now.getDate()).padStart(2, "0")}`;
}

export function FinancePage({ data }: { data: FinanceOverview }) {
  const router = useRouter();
  const { query } = usePageSearch();
  const [pending, startTransition] = useTransition();
  const [tab, setTab] = useState<FinanceTab>("overview");
  const [txFilter, setTxFilter] = useState<"all" | FinanceExpenseCategory>("all");
  const [period, setPeriod] = useState<ReportsPeriod>(data.period);
  const [anchor, setAnchor] = useState(data.anchor);
  const [collectorId, setCollectorId] = useState(data.collectorId ?? "all");
  const [addOpen, setAddOpen] = useState(false);

  const monthOptions = useMemo(
    () =>
      buildMonthOptions(
        /^\d{4}-\d{2}$/.test(data.anchor) ? data.anchor : `${data.anchor.slice(0, 4)}-01`,
      ),
    [data.anchor],
  );
  const yearOptions = useMemo(() => buildYearOptions(data.anchor), [data.anchor]);

  useEffect(() => {
    setPeriod(data.period);
    setAnchor(data.anchor);
    setCollectorId(data.collectorId ?? "all");
  }, [data.period, data.anchor, data.collectorId]);

  useEffect(() => {
    if (tab === "expenses" || tab === "transactions") setTxFilter("all");
    if (tab === "commissions") setTxFilter("commission");
    if (tab === "salaries") setTxFilter("salary");
  }, [tab]);

  const filteredTransactions = useMemo(() => {
    const q = query.trim().toLowerCase();
    return data.transactions.filter((row) => {
      if (txFilter !== "all" && row.category !== txFilter) return false;
      if (!q) return true;
      return (
        row.description.toLowerCase().includes(q) ||
        row.category.toLowerCase().includes(q) ||
        (row.collectorName?.toLowerCase().includes(q) ?? false) ||
        (row.accountNo?.toLowerCase().includes(q) ?? false)
      );
    });
  }, [data.transactions, query, txFilter]);

  const peakTrend = Math.max(
    1,
    ...data.trend.map((point) => Math.max(point.income, point.expenses)),
  );

  const salaryStop = data.expenseBreakdown.slices[0]?.pct ?? 0;
  const commissionStop = salaryStop + (data.expenseBreakdown.slices[1]?.pct ?? 0);

  function applyFilters() {
    const params = new URLSearchParams();
    params.set("period", period);
    params.set("anchor", anchor);
    if (collectorId !== "all") params.set("collector", collectorId);
    startTransition(() => {
      router.push(`/finance?${params.toString()}`);
    });
  }

  function removeExpense(id: string) {
    startTransition(async () => {
      await deleteFinanceExpense(id);
      router.refresh();
    });
  }

  return (
    <div className="space-y-4 sm:space-y-5">
      <section className="overflow-hidden rounded-[22px] bg-white shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px]">
        <div className="space-y-4 border-b border-[#E4EEE8] p-4 sm:p-5">
          <div className="flex gap-2 overflow-x-auto pb-1 [-ms-overflow-style:none] [scrollbar-width:none] [&::-webkit-scrollbar]:hidden">
            {TABS.map((item) => (
              <button
                key={item.id}
                type="button"
                onClick={() => setTab(item.id)}
                className={`shrink-0 rounded-full px-4 py-2 text-sm font-bold transition ${
                  tab === item.id
                    ? "bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] text-white shadow-sm"
                    : "bg-[#F3F7F4] text-auth-muted hover:text-auth-text"
                }`}
              >
                {item.label}
              </button>
            ))}
          </div>

          <div className="flex flex-col gap-3 lg:flex-row lg:flex-wrap lg:items-center">
            <div className="inline-flex rounded-full border border-[#DCE6E0] bg-[#F7FBF8] p-1">
              {(["week", "month", "year"] as ReportsPeriod[]).map((value) => (
                <button
                  key={value}
                  type="button"
                  onClick={() => {
                    setPeriod(value);
                    if (value === "month") {
                      setAnchor(monthOptions[0]?.value ?? data.anchor);
                    } else if (value === "year") {
                      setAnchor(yearOptions[0] ?? String(new Date().getFullYear()));
                    } else {
                      setAnchor(todayIso());
                    }
                  }}
                  className={`rounded-full px-3.5 py-1.5 text-sm font-bold capitalize ${
                    period === value
                      ? "bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] text-white"
                      : "text-auth-muted hover:text-auth-text"
                  }`}
                >
                  {value}
                </button>
              ))}
            </div>

            {period === "month" ? (
              <select
                value={anchor}
                onChange={(event) => setAnchor(event.target.value)}
                className="h-11 min-w-[11rem] rounded-full border border-[#DCE6E0] bg-white px-4 text-sm font-semibold text-auth-text outline-none focus:border-brand-600"
              >
                {monthOptions.map((option) => (
                  <option key={option.value} value={option.value}>
                    {option.label}
                  </option>
                ))}
              </select>
            ) : null}

            {period === "year" ? (
              <select
                value={anchor}
                onChange={(event) => setAnchor(event.target.value)}
                className="h-11 min-w-[8rem] rounded-full border border-[#DCE6E0] bg-white px-4 text-sm font-semibold text-auth-text outline-none focus:border-brand-600"
              >
                {yearOptions.map((year) => (
                  <option key={year} value={year}>
                    {year}
                  </option>
                ))}
              </select>
            ) : null}

            <select
              value={collectorId}
              onChange={(event) => setCollectorId(event.target.value)}
              className="h-11 min-w-[11rem] rounded-full border border-[#DCE6E0] bg-white px-4 text-sm font-semibold text-auth-text outline-none focus:border-brand-600"
            >
              <option value="all">All Collectors</option>
              {data.collectors.map((collector) => (
                <option key={collector.id} value={collector.id}>
                  {collector.fullName}
                </option>
              ))}
            </select>

            <button
              type="button"
              disabled={pending}
              onClick={applyFilters}
              className="inline-flex h-11 items-center justify-center gap-2 rounded-full bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] px-4 text-sm font-bold text-white disabled:opacity-60"
            >
              {pending ? <Loader2 className="h-4 w-4 animate-spin" /> : <RefreshCw className="h-4 w-4" />}
              Refresh
            </button>

            <button
              type="button"
              onClick={() => setAddOpen(true)}
              className="inline-flex h-11 items-center justify-center gap-2 rounded-full border border-[#DCE6E0] bg-white px-4 text-sm font-bold text-auth-text hover:bg-[#F7FBF8]"
            >
              <Plus className="h-4 w-4" />
              Add expense
            </button>
          </div>
        </div>
      </section>

      <MobileCollapsibleStats className="grid-cols-1 gap-3 sm:grid-cols-2 xl:grid-cols-4">
        <KpiCard
          label="Total Income"
          value={pesos.format(data.kpis.totalIncome)}
          hint="Collections / Receipts"
          sub={deltaLabel(data.kpis.incomeDeltaPct, data.previousPeriodLabel)}
          tone={
            data.kpis.incomeDeltaPct == null
              ? "neutral"
              : data.kpis.incomeDeltaPct >= 0
                ? "up"
                : "down"
          }
          icon={<Banknote className="h-5 w-5" />}
          accent="green"
        />
        <KpiCard
          label="Operational Expenses"
          value={pesos.format(data.kpis.operationalExpenses)}
          hint="Salaries, Commissions, Others"
          sub={deltaLabel(data.kpis.expensesDeltaPct, data.previousPeriodLabel)}
          tone="neutral"
          icon={<Wallet className="h-5 w-5" />}
          accent="amber"
        />
        <KpiCard
          label="Net Profit"
          value={pesos.format(data.kpis.netProfit)}
          hint="Income − operational expenses"
          sub={deltaLabel(data.kpis.netProfitDeltaPct, data.previousPeriodLabel)}
          tone={
            data.kpis.netProfitDeltaPct == null
              ? "up"
              : data.kpis.netProfitDeltaPct >= 0
                ? "up"
                : "down"
          }
          icon={<PiggyBank className="h-5 w-5" />}
          accent="teal"
        />
        <KpiCard
          label={`Commission (₱${COMMISSION_PER_RELEASE})`}
          value={pesos.format(data.kpis.commissionTotal)}
          hint={`${data.kpis.commissionCount} accounts New/Renewal`}
          sub="₱50 per release"
          tone="neutral"
          icon={<Percent className="h-5 w-5" />}
          accent="purple"
        />
      </MobileCollapsibleStats>

      {(tab === "overview" || tab === "categories") && (
        <div className="grid gap-4 lg:grid-cols-[minmax(0,1.4fr)_minmax(260px,0.9fr)]">
          <section className="rounded-[22px] bg-white p-4 shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px] sm:p-5">
            <div className="flex flex-col gap-2 sm:flex-row sm:items-start sm:justify-between">
              <div>
                <h3 className="text-base font-extrabold text-auth-text">
                  Income vs Operational Expenses
                </h3>
                <p className="text-sm text-auth-muted">{data.periodLabel}</p>
              </div>
              <div className="flex flex-wrap gap-3 text-xs font-bold">
                <span className="inline-flex items-center gap-1.5 text-brand-800">
                  <span className="h-2 w-2 rounded-full bg-[#19A84A]" />
                  Income
                </span>
                <span className="inline-flex items-center gap-1.5 text-auth-muted">
                  <span className="h-2 w-2 rounded-full bg-[#EF4444]" />
                  Expenses
                </span>
              </div>
            </div>
            <TrendChart points={data.trend} peak={peakTrend} />
          </section>

          <section className="rounded-[22px] bg-white p-4 shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px] sm:p-5">
            <h3 className="text-base font-extrabold text-auth-text">Expense Breakdown</h3>
            <p className="text-sm text-auth-muted">
              Total {pesos.format(data.expenseBreakdown.total)}
            </p>
            <div className="mt-5 flex flex-col items-center gap-5 sm:flex-row">
              <div
                className="relative h-36 w-36 shrink-0 rounded-full"
                style={{
                  background:
                    data.expenseBreakdown.total === 0
                      ? "conic-gradient(#E4EEE8 0 100%)"
                      : `conic-gradient(#19A84A 0 ${salaryStop}%, #F59E0B ${salaryStop}% ${commissionStop}%, #94A3B8 ${commissionStop}% 100%)`,
                }}
              >
                <div className="absolute inset-5 grid place-items-center rounded-full bg-white text-center">
                  <div>
                    <p className="text-lg font-extrabold text-auth-text">
                      {pesos.format(data.expenseBreakdown.total)}
                    </p>
                    <p className="text-xs font-semibold text-auth-muted">Expenses</p>
                  </div>
                </div>
              </div>
              <ul className="w-full space-y-2.5 text-sm">
                {data.expenseBreakdown.slices.map((slice) => (
                  <li key={slice.key} className="flex items-center justify-between gap-3">
                    <span className="inline-flex items-center gap-2 font-semibold text-auth-text">
                      <span
                        className="h-2.5 w-2.5 rounded-full"
                        style={{ backgroundColor: slice.color }}
                      />
                      {slice.label}
                    </span>
                    <span className="font-bold text-auth-muted">
                      {pesos.format(slice.amount)} · {slice.pct}%
                    </span>
                  </li>
                ))}
              </ul>
            </div>
          </section>
        </div>
      )}

      <section className="overflow-hidden rounded-[22px] bg-white shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px]">
        <div className="flex flex-col gap-3 border-b border-[#EEF3EF] px-4 py-4 sm:flex-row sm:items-center sm:justify-between sm:px-5">
          <div>
            <h3 className="text-base font-extrabold text-auth-text">Transactions</h3>
            <p className="text-sm text-auth-muted">
              Salaries, commissions, and operational spend for {data.periodLabel}
            </p>
          </div>
          <div className="flex flex-wrap gap-2">
            {(
              [
                ["all", "All Transactions"],
                ["operational", "Expenses"],
                ["commission", "Commissions"],
                ["salary", "Salaries"],
              ] as const
            ).map(([value, label]) => (
              <button
                key={value}
                type="button"
                onClick={() => setTxFilter(value)}
                className={`rounded-full px-3 py-1.5 text-xs font-bold ${
                  txFilter === value
                    ? "bg-brand-800 text-white"
                    : "bg-[#F3F7F4] text-auth-muted hover:text-auth-text"
                }`}
              >
                {label}
              </button>
            ))}
          </div>
        </div>

        <div className="divide-y divide-[#EEF3EF] xl:hidden">
          {filteredTransactions.length === 0 ? (
            <p className="px-4 py-10 text-center text-sm text-auth-muted">
              No transactions for this filter. Add salaries or operational expenses to
              populate the ledger.
            </p>
          ) : (
            filteredTransactions.map((row) => (
              <div key={row.id} className="flex items-start justify-between gap-3 px-4 py-4">
                <div className="min-w-0">
                  <p className="text-sm font-extrabold text-auth-text">{row.description}</p>
                  <p className="mt-1 text-xs text-auth-muted">
                    {formatShortDate(row.date)} · {row.category}
                    {row.collectorName ? ` · ${row.collectorName}` : ""}
                  </p>
                </div>
                <div className="text-right">
                  <p className="text-sm font-extrabold text-auth-text">
                    {pesos.format(row.amount)}
                  </p>
                  {!row.id.startsWith("commission-") ? (
                    <button
                      type="button"
                      disabled={pending}
                      onClick={() => removeExpense(row.id)}
                      className="mt-1 text-xs font-bold text-red-600 disabled:opacity-50"
                    >
                      Delete
                    </button>
                  ) : null}
                </div>
              </div>
            ))
          )}
        </div>

        <div className="hidden overflow-x-auto xl:block">
          <table className="min-w-full text-left text-sm">
            <thead className="bg-[#F7FBF8] text-xs tracking-wide text-auth-muted uppercase">
              <tr>
                <th className="px-5 py-3 font-bold">Date</th>
                <th className="px-5 py-3 font-bold">Description</th>
                <th className="px-5 py-3 font-bold">Category</th>
                <th className="px-5 py-3 font-bold">Collector</th>
                <th className="px-5 py-3 font-bold text-right">Amount</th>
                <th className="px-5 py-3 font-bold">Actions</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-[#EEF3EF]">
              {filteredTransactions.length === 0 ? (
                <tr>
                  <td colSpan={6} className="px-5 py-10 text-center text-auth-muted">
                    No transactions for this filter. Add salaries or operational expenses to
                    populate the ledger.
                  </td>
                </tr>
              ) : (
                filteredTransactions.map((row) => (
                  <tr key={row.id}>
                    <td className="px-5 py-4 font-semibold text-auth-muted">
                      {formatShortDate(row.date)}
                    </td>
                    <td className="px-5 py-4 font-bold text-auth-text">{row.description}</td>
                    <td className="px-5 py-4">
                      <CategoryPill category={row.category} />
                    </td>
                    <td className="px-5 py-4 text-auth-muted">
                      {row.collectorName ?? "—"}
                    </td>
                    <td className="px-5 py-4 text-right font-extrabold text-auth-text">
                      {pesos.format(row.amount)}
                    </td>
                    <td className="px-5 py-4">
                      {!row.id.startsWith("commission-") ? (
                        <button
                          type="button"
                          disabled={pending}
                          onClick={() => removeExpense(row.id)}
                          className="inline-flex h-8 w-8 items-center justify-center rounded-lg text-auth-muted hover:bg-red-50 hover:text-red-600 disabled:opacity-50"
                          aria-label="Delete expense"
                        >
                          <Trash2 className="h-4 w-4" />
                        </button>
                      ) : (
                        <span className="text-xs font-semibold text-auth-muted">Auto</span>
                      )}
                    </td>
                  </tr>
                ))
              )}
            </tbody>
          </table>
        </div>
      </section>

      {addOpen ? (
        <AddExpenseModal
          collectors={data.collectors}
          onClose={() => setAddOpen(false)}
        />
      ) : null}
    </div>
  );
}

function CategoryPill({ category }: { category: FinanceExpenseCategory }) {
  const styles =
    category === "salary"
      ? "bg-[#E8F8EC] text-brand-800"
      : category === "commission"
        ? "bg-[#FFF7E6] text-[#D97706]"
        : "bg-[#F3F7F4] text-auth-muted";
  const label =
    category === "salary"
      ? "Salary"
      : category === "commission"
        ? "Commission"
        : "Operational";
  return (
    <span className={`inline-flex rounded-full px-2.5 py-1 text-xs font-bold ${styles}`}>
      {label}
    </span>
  );
}

function KpiCard({
  label,
  value,
  hint,
  sub,
  icon,
  accent,
  tone,
}: {
  label: string;
  value: string;
  hint: string;
  sub: string;
  icon: ReactNode;
  accent: "green" | "amber" | "teal" | "purple";
  tone: "up" | "down" | "neutral";
}) {
  const accents = {
    green: "bg-[#E8F8EC] text-[#0A7A3B]",
    amber: "bg-[#FFF7E6] text-[#D97706]",
    teal: "bg-[#E6F7F4] text-[#0F766E]",
    purple: "bg-[#F3E8FF] text-[#7C3AED]",
  }[accent];

  return (
    <div className="rounded-[22px] bg-white p-4 shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px] sm:p-5">
      <div className="flex items-start justify-between gap-3">
        <div className="min-w-0">
          <p className="text-xs font-bold tracking-wide text-auth-muted uppercase">
            {label}
          </p>
          <p className="mt-2 text-xl font-extrabold tracking-tight text-auth-text sm:text-2xl">
            {value}
          </p>
          <p className="mt-1 text-xs font-semibold text-auth-muted">{hint}</p>
          <p
            className={`mt-2 inline-flex items-center gap-1 text-xs font-semibold ${
              tone === "up"
                ? "text-[#0A7A3B]"
                : tone === "down"
                  ? "text-red-600"
                  : "text-auth-muted"
            }`}
          >
            {tone === "up" ? <TrendingUp className="h-3.5 w-3.5" /> : null}
            {tone === "down" ? <TrendingDown className="h-3.5 w-3.5" /> : null}
            {sub}
          </p>
        </div>
        <span className={`grid h-10 w-10 shrink-0 place-items-center rounded-2xl ${accents}`}>
          {icon}
        </span>
      </div>
    </div>
  );
}

function TrendChart({
  points,
  peak,
}: {
  points: FinanceOverview["trend"];
  peak: number;
}) {
  const width = 560;
  const height = 180;
  const padX = 12;
  const padY = 16;
  const innerW = width - padX * 2;
  const innerH = height - padY * 2;

  const coords = points.map((point, index) => {
    const x =
      points.length <= 1
        ? padX + innerW / 2
        : padX + (index / (points.length - 1)) * innerW;
    const yIncome = padY + innerH - (point.income / peak) * innerH;
    const yExpense = padY + innerH - (point.expenses / peak) * innerH;
    return { x, yIncome, yExpense, ...point };
  });

  const incomeLine = coords
    .map((point, index) => `${index === 0 ? "M" : "L"} ${point.x} ${point.yIncome}`)
    .join(" ");
  const expenseLine = coords
    .map((point, index) => `${index === 0 ? "M" : "L"} ${point.x} ${point.yExpense}`)
    .join(" ");

  return (
    <div className="mt-4">
      <svg
        viewBox={`0 0 ${width} ${height}`}
        className="h-44 w-full sm:h-48"
        role="img"
        aria-label="Income versus operational expenses"
      >
        <path
          d={incomeLine}
          fill="none"
          stroke="#19A84A"
          strokeWidth="3"
          strokeLinecap="round"
          strokeLinejoin="round"
        />
        <path
          d={expenseLine}
          fill="none"
          stroke="#EF4444"
          strokeWidth="2.5"
          strokeLinecap="round"
          strokeLinejoin="round"
          strokeDasharray="6 6"
        />
        {coords.map((point) => (
          <circle
            key={point.label}
            cx={point.x}
            cy={point.yIncome}
            r="4"
            fill="#0A7A3B"
            stroke="#fff"
            strokeWidth="2"
            aria-label={`${point.label}: ${point.income.toFixed(2)}`}
          />
        ))}
      </svg>
      <div className="mt-1 flex justify-between gap-2 overflow-x-auto text-[11px] font-semibold text-auth-muted">
        {points.map((point) => (
          <span key={point.label} className="shrink-0">
            {point.label}
          </span>
        ))}
      </div>
    </div>
  );
}

function AddExpenseModal({
  collectors,
  onClose,
}: {
  collectors: FinanceOverview["collectors"];
  onClose: () => void;
}) {
  const router = useRouter();
  const [pending, startTransition] = useTransition();
  const [error, setError] = useState<string | null>(null);
  const [expenseDate, setExpenseDate] = useState(todayIso());
  const [category, setCategory] = useState<"salary" | "operational">("salary");
  const [description, setDescription] = useState("");
  const [amount, setAmount] = useState("");
  const [collectorId, setCollectorId] = useState(collectors[0]?.id ?? "");
  const [everyFriday, setEveryFriday] = useState(false);

  const fridayDates = useMemo(
    () => (category === "salary" && everyFriday ? fridaysInMonth(expenseDate) : []),
    [category, everyFriday, expenseDate],
  );
  const fridayTotal =
    fridayDates.length > 0 && Number(amount) > 0
      ? Math.round(fridayDates.length * Number(amount) * 100) / 100
      : 0;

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

  function save() {
    setError(null);
    startTransition(async () => {
      const result = await createFinanceExpense({
        expenseDate,
        category,
        description:
          description.trim() ||
          (category === "salary"
            ? `Collector salary - ${collectors.find((c) => c.id === collectorId)?.fullName ?? "Collector"}`
            : "Operational expense"),
        amount: Number(amount),
        collectorId: category === "salary" ? collectorId : null,
        applyEveryFridayInMonth: category === "salary" && everyFriday,
      });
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
      onClick={() => {
        if (!pending) onClose();
      }}
    >
      <div
        className="w-full max-w-md overflow-hidden rounded-[28px] bg-white shadow-xl ring-1 ring-[#E4EEE8]"
        onClick={(event) => event.stopPropagation()}
      >
        <div className="flex items-start justify-between gap-3 border-b border-[#EEF3EF] px-5 py-4">
          <div>
            <p className="text-xs font-bold tracking-wide text-auth-muted uppercase">
              Finance
            </p>
            <h2 className="mt-1 text-lg font-extrabold text-auth-text">Add expense</h2>
          </div>
          <button
            type="button"
            aria-label="Close"
            disabled={pending}
            onClick={onClose}
            className="inline-flex h-9 w-9 items-center justify-center rounded-xl text-auth-muted hover:bg-[#F3F7F4]"
          >
            <X className="h-5 w-5" />
          </button>
        </div>

        <div className="space-y-3 px-5 py-5">
          <label className="block">
            <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
              {everyFriday && category === "salary" ? "Month" : "Date"}
            </span>
            <input
              type="date"
              value={expenseDate}
              onChange={(event) => setExpenseDate(event.target.value)}
              className="h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold outline-none focus:border-brand-600"
            />
            {everyFriday && category === "salary" ? (
              <span className="mt-1 block text-xs font-medium text-auth-muted">
                Uses every Friday in this month
              </span>
            ) : null}
          </label>

          <label className="block">
            <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
              Category
            </span>
            <select
              value={category}
              onChange={(event) => {
                const next = event.target.value as "salary" | "operational";
                setCategory(next);
                if (next !== "salary") setEveryFriday(false);
              }}
              className="h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold outline-none focus:border-brand-600"
            >
              <option value="salary">Collector salary</option>
              <option value="operational">Other operational</option>
            </select>
          </label>

          {category === "salary" ? (
            <label className="block">
              <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
                Collector
              </span>
              <select
                value={collectorId}
                onChange={(event) => setCollectorId(event.target.value)}
                className="h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold outline-none focus:border-brand-600"
              >
                {collectors.map((collector) => (
                  <option key={collector.id} value={collector.id}>
                    {collector.fullName}
                  </option>
                ))}
              </select>
            </label>
          ) : null}

          {category === "salary" ? (
            <div className="rounded-2xl border border-[#DCE6E0] bg-[#F7FBF8] px-4 py-3">
              <label className="flex cursor-pointer items-start gap-3">
                <input
                  type="checkbox"
                  checked={everyFriday}
                  onChange={(event) => setEveryFriday(event.target.checked)}
                  className="mt-1 h-4 w-4 rounded border-[#DCE6E0] text-[#0A7A3B] focus:ring-[#0A7A3B]"
                />
                <span>
                  <span className="block text-sm font-bold text-auth-text">
                    Apply to every Friday this month
                  </span>
                  <span className="mt-0.5 block text-xs font-medium text-auth-muted">
                    Creates one salary entry per Friday. Existing Friday salaries for
                    this collector are skipped.
                  </span>
                </span>
              </label>
              {everyFriday && fridayDates.length > 0 ? (
                <p className="mt-3 text-xs font-semibold text-auth-text">
                  {fridayDates.length} Friday{fridayDates.length === 1 ? "" : "s"}:{" "}
                  {fridayDates
                    .map((date) =>
                      new Date(`${date}T12:00:00`).toLocaleDateString("en-PH", {
                        month: "short",
                        day: "numeric",
                      }),
                    )
                    .join(", ")}
                  {fridayTotal > 0 ? ` · Total ${pesos.format(fridayTotal)}` : null}
                </p>
              ) : null}
            </div>
          ) : null}

          <label className="block">
            <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
              Description
            </span>
            <input
              type="text"
              value={description}
              onChange={(event) => setDescription(event.target.value)}
              placeholder={
                category === "salary" ? "Collector salary - Name" : "Office supplies"
              }
              className="h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold outline-none focus:border-brand-600"
            />
          </label>

          <label className="block">
            <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
              Amount
            </span>
            <input
              type="number"
              min={1}
              step="0.01"
              value={amount}
              onChange={(event) => setAmount(event.target.value)}
              className="h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold outline-none focus:border-brand-600"
            />
          </label>

          {error ? (
            <p className="rounded-2xl bg-red-50 px-4 py-3 text-sm font-semibold text-red-700">
              {error}
            </p>
          ) : null}
        </div>

        <div className="flex justify-end gap-2 border-t border-[#EEF3EF] px-5 py-4">
          <button
            type="button"
            disabled={pending}
            onClick={onClose}
            className="h-11 rounded-xl border border-[#DCE6E0] bg-white px-4 text-sm font-bold disabled:opacity-50"
          >
            Cancel
          </button>
          <button
            type="button"
            disabled={pending}
            onClick={save}
            className="inline-flex h-11 items-center gap-2 rounded-xl bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] px-4 text-sm font-bold text-white disabled:opacity-50"
          >
            {pending ? <Loader2 className="h-4 w-4 animate-spin" /> : <Briefcase className="h-4 w-4" />}
            Save expense
          </button>
        </div>
      </div>
    </div>
  );
}
