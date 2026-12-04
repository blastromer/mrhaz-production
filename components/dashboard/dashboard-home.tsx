"use client";

import Link from "next/link";
import { useMemo, type ReactNode } from "react";
import {
  ArrowDownRight,
  ArrowUpRight,
  Banknote,
  CircleAlert,
  Plus,
  RefreshCw,
  UserPlus,
  WalletCards,
} from "lucide-react";
import { usePageSearch } from "@/components/app/page-search";
import {
  firstNameFromProfile,
  type CurrentProfile,
} from "@/lib/auth/profile";
import type { DashboardData } from "@/lib/lending/types";

const pesos = new Intl.NumberFormat("en-PH", {
  style: "currency",
  currency: "PHP",
  minimumFractionDigits: 2,
});

export function DashboardHome({
  profile,
  data,
}: {
  profile: CurrentProfile;
  data: DashboardData;
}) {
  const { query } = usePageSearch();
  const firstName = firstNameFromProfile(profile);
  const recentTransactions = useMemo(() => {
    const q = query.trim().toLowerCase();
    if (!q) return data.recentTransactions;
    return data.recentTransactions.filter(
      (row) =>
        row.borrower.toLowerCase().includes(q) ||
        row.account.toLowerCase().includes(q) ||
        row.type.toLowerCase().includes(q) ||
        row.method.toLowerCase().includes(q) ||
        row.status.toLowerCase().includes(q),
    );
  }, [data.recentTransactions, query]);
  const maxTrend = Math.max(data.collectionTrendPeak, 1);
  const todayVsYesterday =
    data.yesterdayCollection > 0
      ? ((data.todayCollection - data.yesterdayCollection) / data.yesterdayCollection) * 100
      : data.todayCollection > 0
        ? 100
        : 0;
  const overdueShare =
    data.activeLoans > 0
      ? Math.round((data.overdueAccounts / data.activeLoans) * 1000) / 10
      : 0;

  const onTime = data.repayment.onTimePct;
  const late1 = data.repayment.late1to7Pct;
  const late8 = data.repayment.late8to30Pct;
  const over30 = data.repayment.over30Pct;
  const stop1 = onTime;
  const stop2 = stop1 + late1;
  const stop3 = stop2 + late8;

  return (
    <div className="space-y-4 sm:space-y-5">
      <section className="overflow-hidden rounded-[22px] bg-[linear-gradient(135deg,#E8F8EC_0%,#F7FFF9_55%,#FFFFFF_100%)] ring-1 ring-[#D7EBDD] sm:rounded-[28px]">
        <div className="flex flex-col gap-4 px-4 py-4 sm:flex-row sm:items-center sm:justify-between sm:px-6 sm:py-5">
          <div className="min-w-0">
            <p className="text-sm font-semibold text-brand-800">Welcome back</p>
            <h2 className="mt-1 text-xl font-extrabold tracking-tight break-words text-auth-text sm:text-2xl lg:text-3xl">
              Maayong adlaw, {firstName}! 👋
            </h2>
            <p className="mt-1 text-sm text-auth-muted">
              Here’s a snapshot of your lending desk today.
            </p>
          </div>
          <div className="flex w-full items-center gap-3 rounded-3xl bg-white/80 px-4 py-3 shadow-sm ring-1 ring-[#DCE9E0] sm:w-auto sm:self-auto">
            <div className="grid h-11 w-11 shrink-0 place-items-center rounded-2xl bg-[#FFF4CC] text-xl sm:h-12 sm:w-12">
              ₱
            </div>
            <div>
              <p className="text-xs font-semibold tracking-wide text-auth-muted uppercase">
                Desk status
              </p>
              <p className="text-sm font-bold text-auth-text">Collections open</p>
            </div>
          </div>
        </div>
      </section>

      <section className="grid grid-cols-1 gap-3 sm:grid-cols-2 sm:gap-4 xl:grid-cols-4">
        <MetricCard
          label="Active Loans"
          value={String(data.activeLoans)}
          hint={`${data.portfolio.activeAccounts} active account units`}
        />
        <MetricCard
          label="Total Outstanding"
          value={pesos.format(data.totalOutstanding)}
          hint={`Across ${data.activeLoans} active loan${data.activeLoans === 1 ? "" : "s"}`}
        />
        <MetricCard
          label="Today’s Collection"
          value={pesos.format(data.todayCollection)}
          hint={
            data.yesterdayCollection > 0 || data.todayCollection > 0
              ? `${todayVsYesterday >= 0 ? "+" : ""}${todayVsYesterday.toFixed(1)}% vs yesterday`
              : "No collections yet today"
          }
          tone={todayVsYesterday >= 0 && data.todayCollection > 0 ? "up" : undefined}
        />
        <MetricCard
          label="Overdue Accounts"
          value={String(data.overdueAccounts)}
          hint={
            data.activeLoans > 0
              ? `${overdueShare}% of active`
              : "No active loans"
          }
          tone={data.overdueAccounts > 0 ? "danger" : undefined}
        />
      </section>

      <div className="grid gap-4 sm:gap-5 xl:grid-cols-[minmax(0,1.7fr)_minmax(260px,0.9fr)]">
        <div className="space-y-4 sm:space-y-5">
          <section className="grid gap-4 sm:gap-5 lg:grid-cols-2">
            <div className="rounded-[22px] bg-white p-4 shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px] sm:p-5">
              <div className="flex flex-col gap-2 sm:flex-row sm:items-start sm:justify-between sm:gap-3">
                <div className="min-w-0">
                  <h3 className="text-base font-extrabold text-auth-text">Collections Trend</h3>
                  <p className="text-sm text-auth-muted">Daily collections · last 14 days</p>
                </div>
                <p className="w-fit rounded-full bg-[#E8F8EC] px-2.5 py-1 text-xs font-bold text-brand-800">
                  Peak {pesos.format(data.collectionTrendPeak)}
                </p>
              </div>
              <div className="-mx-1 mt-5 overflow-x-auto px-1">
                <div className="flex h-40 min-w-[18rem] items-end gap-1 sm:h-44 sm:min-w-0 sm:gap-1.5">
                  {data.collectionTrend.map((value, index) => (
                    <div
                      key={index}
                      className="flex min-w-0 flex-1 flex-col items-center justify-end gap-1"
                    >
                      <div
                        className="w-full rounded-t-md bg-[linear-gradient(180deg,#35C85A_0%,#0A7A3B_100%)]"
                        style={{
                          height: `${value <= 0 ? 4 : Math.max(12, (value / maxTrend) * 100)}%`,
                          opacity: value <= 0 ? 0.25 : 1,
                        }}
                        title={pesos.format(value)}
                      />
                    </div>
                  ))}
                </div>
              </div>
              <div className="mt-3 flex justify-between text-[11px] font-semibold text-auth-muted">
                <span>14 days ago</span>
                <span>Today</span>
              </div>
            </div>

            <div className="rounded-[22px] bg-white p-4 shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px] sm:p-5">
              <h3 className="text-base font-extrabold text-auth-text">Repayment Performance</h3>
              <p className="text-sm text-auth-muted">
                {data.repayment.dueCount > 0
                  ? `Share of ${data.repayment.dueCount} due installment${data.repayment.dueCount === 1 ? "" : "s"}`
                  : "No due installments yet"}
              </p>
              <div className="mt-5 flex flex-col items-center gap-5 sm:flex-row sm:items-center">
                <div
                  className="relative h-32 w-32 shrink-0 rounded-full sm:h-36 sm:w-36"
                  style={{
                    background:
                      data.repayment.dueCount === 0
                        ? "conic-gradient(#E4EEE8 0 100%)"
                        : `conic-gradient(#19A84A 0 ${stop1}%, #F0C43A ${stop1}% ${stop2}%, #F59E0B ${stop2}% ${stop3}%, #EF4444 ${stop3}% 100%)`,
                  }}
                >
                  <div className="absolute inset-4 grid place-items-center rounded-full bg-white text-center">
                    <div>
                      <p className="text-2xl font-extrabold text-auth-text">
                        {data.repayment.dueCount === 0 ? "—" : `${onTime}%`}
                      </p>
                      <p className="text-xs font-semibold text-auth-muted">On-Time</p>
                    </div>
                  </div>
                </div>
                <ul className="w-full space-y-2.5 text-sm">
                  <Legend color="#19A84A" label="On-Time" value={`${onTime}%`} />
                  <Legend color="#F0C43A" label="Late 1–7 days" value={`${late1}%`} />
                  <Legend color="#F59E0B" label="Late 8–30 days" value={`${late8}%`} />
                  <Legend color="#EF4444" label="Over 30 days" value={`${over30}%`} />
                </ul>
              </div>
            </div>
          </section>

          <section className="overflow-hidden rounded-[22px] bg-white shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px]">
            <div className="flex items-center justify-between gap-3 border-b border-[#E4EEE8] px-4 py-4 sm:px-5">
              <div className="min-w-0">
                <h3 className="text-base font-extrabold text-auth-text">Recent Transactions</h3>
                <p className="text-sm text-auth-muted">Latest desk activity</p>
              </div>
              <Link
                href="/collections"
                className="shrink-0 text-sm font-bold text-brand-800 hover:text-brand-950"
              >
                View all
              </Link>
            </div>

            {recentTransactions.length === 0 ? (
              <p className="px-4 py-10 text-center text-sm text-auth-muted sm:px-5">
                {query.trim()
                  ? "No transactions match your search."
                  : "No recent collections or releases yet."}
              </p>
            ) : (
              <>
                <div className="divide-y divide-[#EEF3EF] md:hidden">
                  {recentTransactions.map((row) => (
                    <article key={row.id} className="px-4 py-3.5">
                      <div className="flex items-start justify-between gap-3">
                        <div className="min-w-0">
                          <p className="font-bold text-auth-text">{row.borrower}</p>
                          <p className="mt-0.5 text-xs text-auth-muted">
                            {row.type} · {row.account}
                          </p>
                        </div>
                        <p className="shrink-0 text-sm font-extrabold text-auth-text">
                          {pesos.format(row.amount)}
                        </p>
                      </div>
                      <div className="mt-2 flex flex-wrap items-center gap-2 text-xs text-auth-muted">
                        <span>{row.when}</span>
                        <span>·</span>
                        <span>{row.method}</span>
                        <span className="inline-flex rounded-full bg-[#E8F8EC] px-2 py-0.5 font-bold text-brand-800">
                          {row.status}
                        </span>
                      </div>
                    </article>
                  ))}
                </div>

                <div className="hidden overflow-x-auto md:block">
                  <table className="min-w-[720px] w-full text-left text-sm">
                    <thead className="bg-[#F7FBF8] text-xs tracking-wide text-auth-muted uppercase">
                      <tr>
                        <th className="px-5 py-3 font-bold">Date &amp; Time</th>
                        <th className="px-5 py-3 font-bold">Transaction</th>
                        <th className="px-5 py-3 font-bold">Borrower</th>
                        <th className="px-5 py-3 font-bold">Account</th>
                        <th className="px-5 py-3 font-bold">Amount</th>
                        <th className="px-5 py-3 font-bold">Method</th>
                        <th className="px-5 py-3 font-bold">Status</th>
                      </tr>
                    </thead>
                    <tbody>
                      {recentTransactions.map((row) => (
                        <tr key={row.id} className="border-t border-[#EEF3EF]">
                          <td className="px-5 py-3.5 whitespace-nowrap text-auth-muted">
                            {row.when}
                          </td>
                          <td className="px-5 py-3.5 font-semibold text-auth-text">{row.type}</td>
                          <td className="px-5 py-3.5 text-auth-text">{row.borrower}</td>
                          <td className="px-5 py-3.5 text-auth-muted">{row.account}</td>
                          <td className="px-5 py-3.5 font-bold text-auth-text">
                            {pesos.format(row.amount)}
                          </td>
                          <td className="px-5 py-3.5 text-auth-muted">{row.method}</td>
                          <td className="px-5 py-3.5">
                            <span className="inline-flex rounded-full bg-[#E8F8EC] px-2.5 py-1 text-xs font-bold text-brand-800">
                              {row.status}
                            </span>
                          </td>
                        </tr>
                      ))}
                    </tbody>
                  </table>
                </div>
              </>
            )}
          </section>
        </div>

        <aside className="space-y-4 sm:space-y-5">
          <section className="rounded-[22px] bg-white p-4 shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px] sm:p-5">
            <h3 className="text-base font-extrabold text-auth-text">Quick Actions</h3>
            <div className="mt-4 grid grid-cols-1 gap-3 min-[420px]:grid-cols-2 xl:grid-cols-1">
              <QuickAction href="/new-renewal" icon={<Plus className="h-4 w-4" />} label="New Loan" />
              <QuickAction
                href="/new-renewal"
                icon={<RefreshCw className="h-4 w-4" />}
                label="Renewal"
              />
              <QuickAction
                href="/collections"
                icon={<Banknote className="h-4 w-4" />}
                label="Collect Payment"
              />
              <QuickAction
                href="/borrowers"
                icon={<UserPlus className="h-4 w-4" />}
                label="Add Borrower"
              />
            </div>
          </section>

          <section className="rounded-[22px] bg-white p-4 shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px] sm:p-5">
            <div className="flex items-center gap-2">
              <WalletCards className="h-4 w-4 shrink-0 text-brand-800" />
              <h3 className="text-base font-extrabold text-auth-text">Portfolio Summary</h3>
            </div>
            <dl className="mt-4 space-y-3 text-sm">
              <SummaryRow label="Total Accounts" value={String(data.portfolio.totalAccounts)} />
              <SummaryRow label="Active" value={String(data.portfolio.activeAccounts)} />
              <SummaryRow label="Inactive" value={String(data.portfolio.inactiveAccounts)} />
              <SummaryRow
                label="Total Disbursed"
                value={pesos.format(data.portfolio.totalDisbursed)}
              />
              <SummaryRow
                label="Total Collections"
                value={pesos.format(data.portfolio.totalCollections)}
              />
              <SummaryRow
                label="Outstanding Balance"
                value={pesos.format(data.portfolio.outstandingBalance)}
                emphasize
              />
            </dl>
          </section>
        </aside>
      </div>
    </div>
  );
}

function MetricCard({
  label,
  value,
  hint,
  tone,
}: {
  label: string;
  value: string;
  hint: string;
  tone?: "up" | "danger";
}) {
  return (
    <div className="rounded-[22px] bg-white p-4 shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px] sm:p-5">
      <p className="text-sm font-semibold text-auth-muted">{label}</p>
      <p
        className={`mt-2 text-xl font-extrabold tracking-tight break-words sm:text-2xl ${
          tone === "danger" ? "text-red-600" : "text-auth-text"
        }`}
      >
        {value}
      </p>
      <p
        className={`mt-2 inline-flex items-center gap-1 text-xs font-semibold ${
          tone === "danger"
            ? "text-red-600"
            : tone === "up"
              ? "text-brand-800"
              : "text-auth-muted"
        }`}
      >
        {tone === "up" ? <ArrowUpRight className="h-3.5 w-3.5 shrink-0" /> : null}
        {tone === "danger" ? <CircleAlert className="h-3.5 w-3.5 shrink-0" /> : null}
        {tone !== "up" && tone !== "danger" ? (
          <ArrowDownRight className="h-3.5 w-3.5 opacity-0" aria-hidden />
        ) : null}
        <span className="min-w-0">{hint}</span>
      </p>
    </div>
  );
}

function Legend({ color, label, value }: { color: string; label: string; value: string }) {
  return (
    <li className="flex items-center gap-2.5">
      <span className="h-2.5 w-2.5 shrink-0 rounded-full" style={{ backgroundColor: color }} />
      <span className="min-w-0 flex-1 text-auth-muted">{label}</span>
      <span className="shrink-0 font-bold text-auth-text">{value}</span>
    </li>
  );
}

function QuickAction({
  href,
  icon,
  label,
}: {
  href: string;
  icon: ReactNode;
  label: string;
}) {
  return (
    <Link
      href={href}
      className="flex min-h-12 items-center gap-3 rounded-2xl bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] px-4 py-3.5 text-sm font-bold text-white shadow-[0_10px_20px_-12px_rgba(8,122,58,0.8)] transition hover:brightness-105"
    >
      <span className="grid h-8 w-8 shrink-0 place-items-center rounded-xl bg-white/15">{icon}</span>
      <span className="truncate">{label}</span>
    </Link>
  );
}

function SummaryRow({
  label,
  value,
  emphasize,
}: {
  label: string;
  value: string;
  emphasize?: boolean;
}) {
  return (
    <div className="flex items-center justify-between gap-3 border-b border-[#EEF3EF] pb-3 last:border-b-0 last:pb-0">
      <dt className="min-w-0 text-auth-muted">{label}</dt>
      <dd
        className={`shrink-0 text-right font-bold ${emphasize ? "text-brand-800" : "text-auth-text"}`}
      >
        {value}
      </dd>
    </div>
  );
}
