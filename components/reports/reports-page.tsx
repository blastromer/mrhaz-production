"use client";

import {
  useEffect,
  useMemo,
  useRef,
  useState,
  useTransition,
  type ReactNode,
} from "react";
import { useRouter } from "next/navigation";
import {
  Download,
  Eye,
  FileSpreadsheet,
  Loader2,
  Percent,
  PiggyBank,
  RefreshCw,
  TrendingDown,
  TrendingUp,
  Wallet,
  X,
} from "lucide-react";
import { MobileCollapsibleStats } from "@/components/app/mobile-collapsible-stats";
import { usePageSearch } from "@/components/app/page-search";
import type {
  ReportsIncomeStatement,
  ReportsOverview,
  ReportsPeriod,
} from "@/lib/lending/types";

const pesos = new Intl.NumberFormat("en-PH", {
  style: "currency",
  currency: "PHP",
  minimumFractionDigits: 2,
});

type ReportTabId =
  | "overview"
  | "earnings"
  | "collectors"
  | "loan-status"
  | "delinquent"
  | "inactive"
  | "custom";

const REPORT_TABS: { id: ReportTabId; label: string }[] = [
  { id: "overview", label: "Overview" },
  { id: "earnings", label: "Earnings & Expenses" },
  { id: "collectors", label: "Collector Performance" },
  { id: "loan-status", label: "Loan Status" },
  { id: "delinquent", label: "Delinquent" },
  { id: "inactive", label: "Inactive" },
  { id: "custom", label: "Custom Report" },
];

const CATALOG: {
  id: ReportTabId;
  name: string;
  description: string;
}[] = [
  {
    id: "earnings",
    name: "Earnings & Expenses",
    description: "Collections vs operational costs for the selected period.",
  },
  {
    id: "collectors",
    name: "Collector Performance",
    description: "Collected amounts and accounts handled by each collector.",
  },
  {
    id: "loan-status",
    name: "Loan Status",
    description: "Active, delinquent, and inactive loan portfolio mix.",
  },
  {
    id: "delinquent",
    name: "Delinquent Accounts",
    description: "Overdue loans and borrowers needing follow-up.",
  },
  {
    id: "inactive",
    name: "Inactive Accounts",
    description: "Completed or inactive loans and borrower accounts.",
  },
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

/** Stable month options from an anchor YYYY-MM (avoids locale/timezone hydration drift). */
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
    const value = `${year}-${String(month).padStart(2, "0")}`;
    options.push({
      value,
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

function initials(name: string) {
  return name
    .split(/\s+/)
    .slice(0, 2)
    .map((part) => part[0]?.toUpperCase() ?? "")
    .join("");
}

function deltaLabel(value: number | null, previousLabel: string) {
  if (value == null) return `vs ${previousLabel}`;
  const sign = value > 0 ? "+" : "";
  return `${sign}${value.toFixed(1)}% vs ${previousLabel}`;
}

function downloadCsv(filename: string, rows: string[][]) {
  const body = rows
    .map((row) =>
      row
        .map((cell) => {
          const value = String(cell ?? "");
          if (/[",\n]/.test(value)) return `"${value.replace(/"/g, '""')}"`;
          return value;
        })
        .join(","),
    )
    .join("\n");
  const blob = new Blob([body], { type: "text/csv;charset=utf-8" });
  const url = URL.createObjectURL(blob);
  const anchor = document.createElement("a");
  anchor.href = url;
  anchor.download = filename;
  anchor.click();
  URL.revokeObjectURL(url);
}

export function ReportsPage({ data }: { data: ReportsOverview }) {
  const router = useRouter();
  const { query } = usePageSearch();
  const [pending, startTransition] = useTransition();
  const [tab, setTab] = useState<ReportTabId>("overview");
  const [period, setPeriod] = useState<ReportsPeriod>(data.period);
  const [anchor, setAnchor] = useState(data.anchor);
  const [collectorId, setCollectorId] = useState(data.collectorId ?? "all");
  const [incomeOpen, setIncomeOpen] = useState(false);
  const catalogRef = useRef<HTMLElement | null>(null);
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

  const filteredCatalog = useMemo(() => {
    const q = query.trim().toLowerCase();
    if (!q) return CATALOG;
    return CATALOG.filter(
      (row) =>
        row.name.toLowerCase().includes(q) ||
        row.description.toLowerCase().includes(q),
    );
  }, [query]);

  const peakTrend = Math.max(
    1,
    ...data.trend.map((point) => Math.max(point.earnings, point.expenses)),
  );

  function applyFilters() {
    const params = new URLSearchParams();
    params.set("period", period);
    params.set("anchor", anchor);
    if (collectorId !== "all") params.set("collector", collectorId);
    startTransition(() => {
      router.push(`/reports?${params.toString()}`);
    });
  }

  function selectTab(next: ReportTabId) {
    setTab(next);
    if (next !== "overview" && next !== "custom") {
      catalogRef.current?.scrollIntoView({ behavior: "smooth", block: "start" });
    }
  }

  function exportOverviewCsv() {
    downloadCsv(`mrhaz-reports-${data.anchor}.csv`, [
      ["Report", "Overview"],
      ["Period", data.periodLabel],
      ["Collector", collectorId === "all" ? "All Collectors" : collectorId],
      [],
      ["Metric", "Value"],
      ["Total Collections (cash)", String(data.kpis.earnings)],
      ["Principal recovered (cost)", String(data.kpis.principalRecovered)],
      ["Income from collections", String(data.kpis.collectedIncome)],
      ["Operational Expenses", String(data.kpis.expenses)],
      ["Net Profit", String(data.kpis.netProfit)],
      ["Collection Rate %", String(data.kpis.collectionRatePct)],
      ["Collected", String(data.kpis.collected)],
      ["Expected", String(data.kpis.expected)],
      [],
      ["Loan Status", "Count", "Pct"],
      ...data.loanStatus.slices.map((slice) => [
        slice.label,
        String(slice.count),
        String(slice.pct),
      ]),
      [],
      ["Top Collector", "Amount", "Accounts"],
      ...data.topCollectors.map((row) => [
        row.fullName,
        String(row.amount),
        String(row.accountCount),
      ]),
    ]);
  }

  function exportCatalogCsv(reportId: ReportTabId) {
    const item = CATALOG.find((row) => row.id === reportId);
    if (!item) {
      exportOverviewCsv();
      return;
    }
    if (reportId === "collectors") {
      downloadCsv(`mrhaz-${reportId}-${data.anchor}.csv`, [
        ["Collector", "Amount Collected", "Accounts"],
        ...data.topCollectors.map((row) => [
          row.fullName,
          String(row.amount),
          String(row.accountCount),
        ]),
      ]);
      return;
    }
    if (reportId === "loan-status" || reportId === "delinquent" || reportId === "inactive") {
      downloadCsv(`mrhaz-${reportId}-${data.anchor}.csv`, [
        ["Status", "Count", "Pct"],
        ...data.loanStatus.slices.map((slice) => [
          slice.label,
          String(slice.count),
          String(slice.pct),
        ]),
        [],
        ["Summary", "Count"],
        ["Total Accounts", String(data.summary.totalAccounts)],
        ["Active", String(data.summary.activeAccounts)],
        ["Delinquent", String(data.summary.delinquentAccounts)],
        ["Inactive", String(data.summary.inactiveAccounts)],
      ]);
      return;
    }
    downloadCsv(`mrhaz-${reportId}-${data.anchor}.csv`, [
      ["Report", item.name],
      ["Description", item.description],
      ["Period", data.periodLabel],
      ["Collections (cash)", String(data.kpis.earnings)],
      ["Principal recovered (cost)", String(data.kpis.principalRecovered)],
      ["Income from collections", String(data.kpis.collectedIncome)],
      ["Operational Expenses", String(data.kpis.expenses)],
      ["Net Profit", String(data.kpis.netProfit)],
      ["Collection Rate %", String(data.kpis.collectionRatePct)],
      [],
      ["Bucket", "Collections", "Principal cost"],
      ...data.trend.map((point) => [
        point.label,
        String(point.earnings),
        String(point.expenses),
      ]),
    ]);
  }

  const activeStop = data.loanStatus.slices[0]?.pct ?? 0;
  const delinquentStop = activeStop + (data.loanStatus.slices[1]?.pct ?? 0);

  return (
    <div className="space-y-4 sm:space-y-5">
      <section className="overflow-hidden rounded-[22px] bg-white shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px]">
        <div className="space-y-4 border-b border-[#E4EEE8] p-4 sm:p-5">
          <div className="flex gap-2 overflow-x-auto pb-1 [-ms-overflow-style:none] [scrollbar-width:none] [&::-webkit-scrollbar]:hidden">
            {REPORT_TABS.map((item) => (
              <button
                key={item.id}
                type="button"
                onClick={() => selectTab(item.id)}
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
                      setAnchor(
                        /^\d{4}-\d{2}$/.test(data.anchor)
                          ? data.anchor
                          : monthOptions[0]?.value ?? data.anchor,
                      );
                    } else if (value === "year") {
                      setAnchor(
                        /^\d{4}$/.test(data.anchor)
                          ? data.anchor
                          : yearOptions[0] ?? String(new Date().getFullYear()),
                      );
                    } else {
                      const today = new Date();
                      const iso = `${today.getFullYear()}-${String(today.getMonth() + 1).padStart(2, "0")}-${String(today.getDate()).padStart(2, "0")}`;
                      setAnchor(iso);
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
              className="inline-flex h-11 items-center justify-center gap-2 rounded-full bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] px-4 text-sm font-bold text-white shadow-[0_10px_20px_-12px_rgba(8,122,58,0.8)] disabled:opacity-60"
            >
              {pending ? (
                <Loader2 className="h-4 w-4 animate-spin" />
              ) : (
                <RefreshCw className="h-4 w-4" />
              )}
              Generate Report
            </button>
          </div>
        </div>
      </section>

      <MobileCollapsibleStats className="grid-cols-1 gap-3 sm:grid-cols-2 xl:grid-cols-4">
        <KpiCard
          label="Total Collections"
          value={pesos.format(data.kpis.earnings)}
          hint={deltaLabel(data.kpis.earningsDeltaPct, data.previousPeriodLabel)}
          tone={
            data.kpis.earningsDeltaPct == null
              ? "neutral"
              : data.kpis.earningsDeltaPct >= 0
                ? "up"
                : "down"
          }
          icon={<TrendingUp className="h-5 w-5" />}
          accent="green"
        />
        <KpiCard
          label="Principal Recovered"
          value={pesos.format(data.kpis.principalRecovered)}
          hint="Cost inside collections (e.g. ₱416.67 of ₱550)"
          tone="neutral"
          icon={<Wallet className="h-5 w-5" />}
          accent="amber"
        />
        <KpiCard
          label="Net Profit"
          value={pesos.format(data.kpis.netProfit)}
          hint={
            data.kpis.netProfitDeltaPct == null
              ? `Income ${pesos.format(data.kpis.collectedIncome)} − ops ${pesos.format(data.kpis.expenses)}`
              : deltaLabel(data.kpis.netProfitDeltaPct, data.previousPeriodLabel)
          }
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
          label="Collection Rate"
          value={`${data.kpis.collectionRatePct.toFixed(1)}%`}
          hint={`${pesos.format(data.kpis.collected)} / ${pesos.format(data.kpis.expected)}`}
          tone="neutral"
          icon={<Percent className="h-5 w-5" />}
          accent="purple"
        />
      </MobileCollapsibleStats>

      <div className="grid gap-4 xl:grid-cols-[minmax(0,1fr)_280px]">
        <div className="space-y-4 sm:space-y-5">
          <div className="grid gap-4 lg:grid-cols-[minmax(0,1.4fr)_minmax(240px,0.9fr)]">
            <section className="rounded-[22px] bg-white p-4 shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px] sm:p-5">
              <div className="flex flex-col gap-2 sm:flex-row sm:items-start sm:justify-between">
                <div>
                  <h3 className="text-base font-extrabold text-auth-text">
                    Collections vs Principal Cost
                  </h3>
                  <p className="text-sm text-auth-muted">
                    Cash in vs capital recovered · {data.periodLabel}
                  </p>
                </div>
                <div className="flex flex-wrap gap-3 text-xs font-bold">
                  <span className="inline-flex items-center gap-1.5 text-brand-800">
                    <span className="h-2 w-2 rounded-full bg-[#19A84A]" />
                    Collections
                  </span>
                  <span className="inline-flex items-center gap-1.5 text-auth-muted">
                    <span className="h-2 w-2 rounded-full bg-[#EF4444]" />
                    Principal cost
                  </span>
                </div>
              </div>

              <TrendChart points={data.trend} peak={peakTrend} />
            </section>

            <section className="rounded-[22px] bg-white p-4 shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px] sm:p-5">
              <h3 className="text-base font-extrabold text-auth-text">Loan Status Overview</h3>
              <p className="text-sm text-auth-muted">Portfolio mix by loan status</p>
              <div className="mt-5 flex flex-col items-center gap-5 sm:flex-row sm:items-center">
                <div
                  className="relative h-36 w-36 shrink-0 rounded-full"
                  style={{
                    background:
                      data.loanStatus.total === 0
                        ? "conic-gradient(#E4EEE8 0 100%)"
                        : `conic-gradient(#19A84A 0 ${activeStop}%, #F59E0B ${activeStop}% ${delinquentStop}%, #94A3B8 ${delinquentStop}% 100%)`,
                  }}
                >
                  <div className="absolute inset-5 grid place-items-center rounded-full bg-white text-center">
                    <div>
                      <p className="text-2xl font-extrabold text-auth-text">
                        {data.loanStatus.total}
                      </p>
                      <p className="text-xs font-semibold text-auth-muted">Total Loans</p>
                    </div>
                  </div>
                </div>
                <ul className="w-full space-y-2.5 text-sm">
                  {data.loanStatus.slices.map((slice) => (
                    <li key={slice.key} className="flex items-center justify-between gap-3">
                      <span className="inline-flex items-center gap-2 font-semibold text-auth-text">
                        <span
                          className="h-2.5 w-2.5 rounded-full"
                          style={{ backgroundColor: slice.color }}
                        />
                        {slice.label}
                      </span>
                      <span className="font-bold text-auth-muted">
                        {slice.count} · {slice.pct}%
                      </span>
                    </li>
                  ))}
                </ul>
              </div>
            </section>
          </div>

          <section className="rounded-[22px] bg-white p-4 shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px] sm:p-5">
            <div className="flex items-center justify-between gap-3">
              <div>
                <h3 className="text-base font-extrabold text-auth-text">Top Collectors</h3>
                <p className="text-sm text-auth-muted">
                  Highest collections in {data.periodLabel}
                </p>
              </div>
              <button
                type="button"
                onClick={() => selectTab("collectors")}
                className="text-sm font-bold text-brand-800 hover:underline"
              >
                View all
              </button>
            </div>
            {data.topCollectors.length === 0 ? (
              <p className="mt-6 text-sm text-auth-muted">
                No collections recorded for this period.
              </p>
            ) : (
              <ul className="mt-4 divide-y divide-[#EEF3EF]">
                {data.topCollectors.map((collector, index) => (
                  <li
                    key={collector.id}
                    className="flex items-center gap-3 py-3 first:pt-0 last:pb-0"
                  >
                    <span className="w-6 text-sm font-extrabold text-auth-muted">
                      {index + 1}
                    </span>
                    <span
                      className="grid h-10 w-10 shrink-0 place-items-center rounded-full text-xs font-bold text-white"
                      style={{ backgroundColor: collector.avatarColor }}
                    >
                      {initials(collector.fullName)}
                    </span>
                    <div className="min-w-0 flex-1">
                      <p className="truncate text-sm font-bold text-auth-text">
                        {collector.fullName}
                      </p>
                      <p className="text-xs text-auth-muted">
                        {collector.accountCount} account
                        {collector.accountCount === 1 ? "" : "s"}
                      </p>
                    </div>
                    <p className="text-sm font-extrabold text-auth-text">
                      {pesos.format(collector.amount)}
                    </p>
                  </li>
                ))}
              </ul>
            )}
          </section>

          <section
            ref={catalogRef}
            className="overflow-hidden rounded-[22px] bg-white shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px]"
          >
            <div className="flex items-center justify-between gap-3 border-b border-[#EEF3EF] px-4 py-4 sm:px-5">
              <div>
                <h3 className="text-base font-extrabold text-auth-text">Report Catalog</h3>
                <p className="text-sm text-auth-muted">
                  View a section or export the current period slice
                </p>
              </div>
              <button
                type="button"
                onClick={exportOverviewCsv}
                className="inline-flex h-10 items-center gap-2 rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-bold text-auth-text hover:bg-[#F7FBF8]"
              >
                <Download className="h-4 w-4" />
                Export overview
              </button>
            </div>

            <div className="divide-y divide-[#EEF3EF] xl:hidden">
              {filteredCatalog.length === 0 ? (
                <p className="px-4 py-8 text-center text-sm text-auth-muted">
                  No reports match your search.
                </p>
              ) : (
                filteredCatalog.map((row) => (
                  <div
                    key={row.id}
                    className={`px-4 py-4 ${tab === row.id ? "bg-[#F7FBF8]" : ""}`}
                  >
                    <p className="text-sm font-extrabold text-auth-text">{row.name}</p>
                    <p className="mt-1 text-sm text-auth-muted">{row.description}</p>
                    <div className="mt-3 flex gap-2">
                      <button
                        type="button"
                        onClick={() => selectTab(row.id)}
                        className="inline-flex h-9 items-center gap-1.5 rounded-lg border border-[#DCE6E0] bg-white px-3 text-xs font-bold text-auth-text"
                      >
                        <Eye className="h-3.5 w-3.5" />
                        View
                      </button>
                      <button
                        type="button"
                        onClick={() => exportCatalogCsv(row.id)}
                        className="inline-flex h-9 items-center gap-1.5 rounded-lg border border-[#DCE6E0] bg-white px-3 text-xs font-bold text-auth-text"
                      >
                        <Download className="h-3.5 w-3.5" />
                        Export
                      </button>
                    </div>
                  </div>
                ))
              )}
            </div>

            <div className="hidden overflow-x-auto xl:block">
              <table className="min-w-full text-left text-sm">
                <thead className="bg-[#F7FBF8] text-xs tracking-wide text-auth-muted uppercase">
                  <tr>
                    <th className="px-5 py-3 font-bold">Report Name</th>
                    <th className="px-5 py-3 font-bold">Description</th>
                    <th className="px-5 py-3 font-bold">Actions</th>
                  </tr>
                </thead>
                <tbody className="divide-y divide-[#EEF3EF]">
                  {filteredCatalog.length === 0 ? (
                    <tr>
                      <td
                        colSpan={3}
                        className="px-5 py-10 text-center text-sm text-auth-muted"
                      >
                        No reports match your search.
                      </td>
                    </tr>
                  ) : (
                    filteredCatalog.map((row) => (
                      <tr
                        key={row.id}
                        className={tab === row.id ? "bg-[#F7FBF8]" : "bg-white"}
                      >
                        <td className="px-5 py-4 font-bold text-auth-text">{row.name}</td>
                        <td className="px-5 py-4 text-auth-muted">{row.description}</td>
                        <td className="px-5 py-4">
                          <div className="flex gap-2">
                            <button
                              type="button"
                              onClick={() => selectTab(row.id)}
                              className="inline-flex h-9 items-center gap-1.5 rounded-lg border border-[#DCE6E0] bg-white px-3 text-xs font-bold text-auth-text hover:bg-[#F7FBF8]"
                            >
                              <Eye className="h-3.5 w-3.5" />
                              View
                            </button>
                            <button
                              type="button"
                              onClick={() => exportCatalogCsv(row.id)}
                              className="inline-flex h-9 items-center gap-1.5 rounded-lg border border-[#DCE6E0] bg-white px-3 text-xs font-bold text-auth-text hover:bg-[#F7FBF8]"
                            >
                              <Download className="h-3.5 w-3.5" />
                              Export
                            </button>
                          </div>
                        </td>
                      </tr>
                    ))
                  )}
                </tbody>
              </table>
            </div>
          </section>
        </div>

        <aside className="h-fit rounded-[22px] bg-white p-4 shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px] sm:p-5 xl:sticky xl:top-24">
          <div className="flex items-start justify-between gap-2">
            <h3 className="text-base font-extrabold text-auth-text">
              Summary ({data.periodLabel})
            </h3>
            <button
              type="button"
              onClick={() => setIncomeOpen(true)}
              className="inline-flex h-9 shrink-0 items-center gap-1.5 rounded-xl border border-[#DCE6E0] bg-white px-2.5 text-xs font-bold text-brand-800 hover:bg-[#F7FBF8]"
              title="Income statement"
            >
              <FileSpreadsheet className="h-3.5 w-3.5" />
              Income
            </button>
          </div>
          <dl className="mt-4 space-y-3 text-sm">
            <SummaryRow label="Total Accounts" value={String(data.summary.totalAccounts)} />
            <SummaryRow label="Active" value={String(data.summary.activeAccounts)} />
            <SummaryRow
              label="Delinquent"
              value={String(data.summary.delinquentAccounts)}
            />
            <SummaryRow label="Inactive" value={String(data.summary.inactiveAccounts)} />
            <div className="border-t border-[#EEF3EF] pt-3" />
            <SummaryRow
              label="Collections (cash)"
              value={pesos.format(data.kpis.earnings)}
            />
            <SummaryRow
              label="Principal recovered"
              value={pesos.format(data.kpis.principalRecovered)}
            />
            <SummaryRow
              label="Income in collections"
              value={pesos.format(data.kpis.collectedIncome)}
            />
            <SummaryRow
              label="Net Profit"
              value={pesos.format(data.kpis.netProfit)}
              emphasize
            />
          </dl>
          <button
            type="button"
            onClick={() => setIncomeOpen(true)}
            className="mt-4 inline-flex h-10 w-full items-center justify-center gap-2 rounded-xl bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] px-3 text-sm font-bold text-white"
          >
            <FileSpreadsheet className="h-4 w-4" />
            View income statement
          </button>
        </aside>
      </div>

      {incomeOpen ? (
        <IncomeStatementModal
          statement={data.incomeStatement}
          onClose={() => setIncomeOpen(false)}
        />
      ) : null}
    </div>
  );
}

function IncomeStatementModal({
  statement,
  onClose,
}: {
  statement: ReportsIncomeStatement;
  onClose: () => void;
}) {
  useEffect(() => {
    const previous = document.body.style.overflow;
    document.body.style.overflow = "hidden";
    const onKeyDown = (event: KeyboardEvent) => {
      if (event.key === "Escape") onClose();
    };
    window.addEventListener("keydown", onKeyDown);
    return () => {
      document.body.style.overflow = previous;
      window.removeEventListener("keydown", onKeyDown);
    };
  }, [onClose]);

  function exportStatement() {
    downloadCsv(`mrhaz-income-statement-${statement.periodLabel.replace(/\s+/g, "-")}.csv`, [
      ["Income Statement", statement.periodLabel],
      [],
      ["Line", "Amount"],
      ...statement.lines.map((line) => [line.label, String(line.amount)]),
      [],
      ["Period bucket", "Amount", "Share %"],
      ...statement.byPeriod.map((row) => [
        row.label,
        String(row.amount),
        String(row.sharePct),
      ]),
      [],
      ["Collector", "Amount", "Share %"],
      ...statement.byCollector.map((row) => [
        row.label,
        String(row.amount),
        String(row.sharePct),
      ]),
      [],
      ["Collection posts", String(statement.collectionCount)],
      ["Expected dues", String(statement.expectedDues)],
      ["Collected cash", String(statement.collectedCash)],
      ["Principal recovered", String(statement.principalRecovered)],
      ["Income in collections", String(statement.collectedIncome)],
      ["Principal released", String(statement.principalReleased)],
      ["Processing fees (releases)", String(statement.processingFees)],
      ["Interest income (releases)", String(statement.interestIncome)],
      ["Loan income (fee not itemized)", String(statement.undisclosedFeeIncome)],
      ["Recognized loan income", String(statement.recognizedLoanIncome)],
      ["Loans with fee recorded", String(statement.loansWithFeeRecorded)],
      ["Loans released", String(statement.loansReleased)],
    ]);
  }

  return (
    <div
      className="fixed inset-0 z-50 flex items-end justify-center bg-black/40 p-4 sm:items-center"
      role="dialog"
      aria-modal="true"
      aria-labelledby="income-statement-title"
      onClick={onClose}
    >
      <div
        className="flex max-h-[92vh] w-full max-w-2xl flex-col overflow-hidden rounded-[28px] bg-white shadow-xl ring-1 ring-[#E4EEE8]"
        onClick={(event) => event.stopPropagation()}
      >
        <div className="flex items-start justify-between gap-4 border-b border-[#EEF3EF] px-5 py-4 sm:px-6">
          <div className="min-w-0">
            <p className="text-xs font-bold tracking-wide text-auth-muted uppercase">
              Income statement
            </p>
            <h2
              id="income-statement-title"
              className="mt-1 text-lg font-extrabold text-auth-text"
            >
              {statement.periodLabel}
            </h2>
            <p className="mt-1 text-sm text-auth-muted">
              Each ₱550 collection includes ~₱416.67 principal cost and ~₱133.33 income.
              Net profit uses only the income portion.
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

        <div className="flex-1 space-y-5 overflow-y-auto px-5 py-5 sm:px-6">
          <section className="overflow-hidden rounded-2xl ring-1 ring-[#E4EEE8]">
            <table className="w-full text-sm">
              <tbody className="divide-y divide-[#EEF3EF]">
                {statement.lines.map((line) => (
                  <tr
                    key={line.label}
                    className={
                      line.kind === "total"
                        ? "bg-[#E8F8EC]"
                        : line.kind === "subtotal"
                          ? "bg-[#F7FBF8]"
                          : "bg-white"
                    }
                  >
                    <td
                      className={`px-4 py-3 ${
                        line.kind === "total" || line.kind === "subtotal"
                          ? "font-extrabold text-auth-text"
                          : "font-semibold text-auth-muted"
                      }`}
                    >
                      {line.label}
                    </td>
                    <td
                      className={`px-4 py-3 text-right font-extrabold ${
                        line.kind === "total"
                          ? "text-brand-800"
                          : line.kind === "expense"
                            ? "text-red-600"
                            : "text-auth-text"
                      }`}
                    >
                      {pesos.format(line.amount)}
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </section>

          <div className="grid gap-4 sm:grid-cols-2">
            <section className="rounded-2xl bg-[#F7FBF8] p-4 ring-1 ring-[#E4EEE8]">
              <h3 className="text-sm font-extrabold text-auth-text">By period</h3>
              {statement.byPeriod.every((row) => row.amount <= 0) ? (
                <p className="mt-3 text-sm text-auth-muted">No collections in this period.</p>
              ) : (
                <ul className="mt-3 space-y-2 text-sm">
                  {statement.byPeriod.map((row) => (
                    <li key={row.label} className="flex items-center justify-between gap-3">
                      <span className="font-semibold text-auth-muted">{row.label}</span>
                      <span className="font-extrabold text-auth-text">
                        {pesos.format(row.amount)}
                        <span className="ml-2 text-xs font-bold text-auth-muted">
                          {row.sharePct}%
                        </span>
                      </span>
                    </li>
                  ))}
                </ul>
              )}
            </section>

            <section className="rounded-2xl bg-[#F7FBF8] p-4 ring-1 ring-[#E4EEE8]">
              <h3 className="text-sm font-extrabold text-auth-text">By collector</h3>
              {statement.byCollector.length === 0 ? (
                <p className="mt-3 text-sm text-auth-muted">No collector collections yet.</p>
              ) : (
                <ul className="mt-3 space-y-2 text-sm">
                  {statement.byCollector.map((row) => (
                    <li key={row.label} className="flex items-center justify-between gap-3">
                      <span className="truncate font-semibold text-auth-muted">
                        {row.label}
                      </span>
                      <span className="shrink-0 font-extrabold text-auth-text">
                        {pesos.format(row.amount)}
                        <span className="ml-2 text-xs font-bold text-auth-muted">
                          {row.sharePct}%
                        </span>
                      </span>
                    </li>
                  ))}
                </ul>
              )}
            </section>
          </div>

          <section className="rounded-2xl bg-[#F7FBF8] p-4 ring-1 ring-[#E4EEE8]">
            <h3 className="text-sm font-extrabold text-auth-text">
              Fee & interest (loans released)
            </h3>
            <dl className="mt-3 space-y-2 text-sm">
              <div className="flex items-center justify-between gap-3">
                <dt className="font-semibold text-auth-muted">Processing fees</dt>
                <dd className="font-extrabold text-auth-text">
                  {pesos.format(statement.processingFees)}
                </dd>
              </div>
              <div className="flex items-center justify-between gap-3">
                <dt className="font-semibold text-auth-muted">Interest income</dt>
                <dd className="font-extrabold text-auth-text">
                  {pesos.format(statement.interestIncome)}
                </dd>
              </div>
              {statement.undisclosedFeeIncome > 0 ? (
                <div className="flex items-center justify-between gap-3">
                  <dt className="font-semibold text-auth-muted">
                    Income without fee split
                  </dt>
                  <dd className="font-extrabold text-auth-text">
                    {pesos.format(statement.undisclosedFeeIncome)}
                  </dd>
                </div>
              ) : null}
              <div className="flex items-center justify-between gap-3 border-t border-[#E4EEE8] pt-2">
                <dt className="font-extrabold text-auth-text">Total contractual income</dt>
                <dd className="font-extrabold text-brand-800">
                  {pesos.format(statement.recognizedLoanIncome)}
                </dd>
              </div>
            </dl>
            <p className="mt-2 text-xs text-auth-muted">
              Every new account and renewal deducts a flat ₱350 processing fee. Interest =
              contractual income − fee ({statement.loansWithFeeRecorded}/
              {statement.loansReleased} released loans in this period).
            </p>
          </section>

          <section className="grid grid-cols-2 gap-3 sm:grid-cols-4">
            <MetaStat label="Collection posts" value={String(statement.collectionCount)} />
            <MetaStat
              label="Expected dues"
              value={pesos.format(statement.expectedDues)}
            />
            <MetaStat
              label="Principal released"
              value={pesos.format(statement.principalReleased)}
            />
            <MetaStat
              label="Loans released"
              value={String(statement.loansReleased)}
            />
          </section>
          <p className="text-xs text-auth-muted">
            Principal recovered is capital returned (cost of the collected amount), not
            profit. Fee/interest on newly released loans are contractual totals for the
            period and are tracked separately from cash splits above.
          </p>
        </div>

        <div className="flex items-center justify-end gap-2 border-t border-[#EEF3EF] px-5 py-4 sm:px-6">
          <button
            type="button"
            onClick={onClose}
            className="h-11 rounded-xl border border-[#DCE6E0] bg-white px-4 text-sm font-bold text-auth-text hover:bg-[#F7FBF8]"
          >
            Close
          </button>
          <button
            type="button"
            onClick={exportStatement}
            className="inline-flex h-11 items-center gap-2 rounded-xl bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] px-4 text-sm font-bold text-white"
          >
            <Download className="h-4 w-4" />
            Export CSV
          </button>
        </div>
      </div>
    </div>
  );
}

function MetaStat({ label, value }: { label: string; value: string }) {
  return (
    <div className="rounded-2xl border border-[#E4EEE8] bg-white px-3 py-3">
      <p className="text-[11px] font-bold tracking-wide text-auth-muted uppercase">
        {label}
      </p>
      <p className="mt-1 text-sm font-extrabold text-auth-text">{value}</p>
    </div>
  );
}

function KpiCard({
  label,
  value,
  hint,
  icon,
  accent,
  tone,
}: {
  label: string;
  value: string;
  hint: string;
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
    <div className="relative overflow-hidden rounded-[22px] bg-white p-4 shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px] sm:p-5">
      <div className="flex items-start justify-between gap-3">
        <div className="min-w-0">
          <p className="text-xs font-bold tracking-wide text-auth-muted uppercase">
            {label}
          </p>
          <p className="mt-2 text-xl font-extrabold tracking-tight text-auth-text sm:text-2xl">
            {value}
          </p>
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
            {hint}
          </p>
        </div>
        <span className={`grid h-10 w-10 shrink-0 place-items-center rounded-2xl ${accents}`}>
          {icon}
        </span>
      </div>
    </div>
  );
}

function SummaryRow({
  label,
  value,
  emphasize = false,
}: {
  label: string;
  value: string;
  emphasize?: boolean;
}) {
  return (
    <div className="flex items-center justify-between gap-3">
      <dt className="text-auth-muted">{label}</dt>
      <dd
        className={`font-extrabold ${
          emphasize ? "text-brand-800" : "text-auth-text"
        }`}
      >
        {value}
      </dd>
    </div>
  );
}

function TrendChart({
  points,
  peak,
}: {
  points: ReportsOverview["trend"];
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
    const y = padY + innerH - (point.earnings / peak) * innerH;
    return { x, y, ...point };
  });

  const line = coords
    .map((point, index) => `${index === 0 ? "M" : "L"} ${point.x} ${point.y}`)
    .join(" ");

  const expenseLine = coords
    .map((point, index) => {
      const y = padY + innerH - (point.expenses / peak) * innerH;
      return `${index === 0 ? "M" : "L"} ${point.x} ${y}`;
    })
    .join(" ");

  return (
    <div className="mt-4">
      <svg
        viewBox={`0 0 ${width} ${height}`}
        className="h-44 w-full overflow-visible sm:h-48"
        role="img"
        aria-label="Earnings versus expenses trend"
      >
        <path
          d={line}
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
          opacity={0.85}
        />
        {coords.map((point) => (
          <circle
            key={point.label}
            cx={point.x}
            cy={point.y}
            r="4"
            fill="#0A7A3B"
            stroke="#fff"
            strokeWidth="2"
            aria-label={`${point.label}: ${point.earnings.toFixed(2)}`}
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
