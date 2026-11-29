import Link from "next/link";
import {
  AlertTriangle,
  ArrowLeft,
  CheckCircle2,
  Pencil,
  RefreshCw,
} from "lucide-react";
import {
  accountUnitsFromPrincipal,
  type AccountHealth,
  type BorrowerAccountGroup,
} from "@/lib/lending/types";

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

export function BorrowerAccountsOverview({ group }: { group: BorrowerAccountGroup }) {
  const completedCount = group.accounts.filter((a) => a.status === "Completed").length;
  const forRenewalCount = group.accounts.filter((a) => a.status === "For Renewal").length;
  const totalPayable = group.accounts.reduce(
    (sum, account) => sum + (account.totalPayable ?? 0),
    0,
  );
  const totalIncome = group.accounts.reduce(
    (sum, account) => sum + (account.incomeAmount ?? 0),
    0,
  );

  return (
    <div className="space-y-4 sm:space-y-5">
      <Link
        href="/accounts"
        className="inline-flex h-10 items-center gap-2 rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-bold text-auth-text hover:bg-[#F7FBF8]"
      >
        <ArrowLeft className="h-4 w-4" />
        Back to Accounts
      </Link>

      <section className="overflow-hidden rounded-[22px] bg-white shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px]">
        <div className="flex flex-col gap-4 border-b border-[#EEF3EF] p-4 sm:flex-row sm:items-start sm:justify-between sm:p-6">
          <div className="flex min-w-0 items-start gap-3 sm:gap-4">
            <span
              className="grid h-12 w-12 shrink-0 place-items-center rounded-full text-sm font-bold text-white sm:h-14 sm:w-14 sm:text-base"
              style={{ backgroundColor: group.avatarColor }}
            >
              {initials(group.fullName)}
            </span>
            <div className="min-w-0">
              <p className="text-xs font-bold tracking-wide text-auth-muted uppercase">
                Accounts overview
              </p>
              <h1 className="mt-1 truncate text-xl font-extrabold text-auth-text sm:text-2xl">
                {group.fullName}
              </h1>
              <p className="mt-1 text-sm text-auth-muted">
                {group.accountNo} · {group.mobile}
              </p>
              <div className="mt-3 flex flex-wrap items-center gap-2">
                <HealthBadge status={group.health} />
                <span className="text-xs font-semibold text-auth-muted">
                  Area · {group.area?.trim() ? group.area : "—"}
                </span>
                <span className="text-xs font-semibold text-auth-muted">
                  Collector · {group.collectorName ?? "—"}
                </span>
              </div>
            </div>
          </div>
          <Link
            href={`/accounts/${group.id}/edit`}
            className="inline-flex h-11 shrink-0 items-center justify-center gap-2 rounded-xl bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] px-4 text-sm font-bold text-white shadow-sm"
          >
            <Pencil className="h-4 w-4" />
            Edit
          </Link>
        </div>

        <div className="grid grid-cols-2 gap-3 p-4 sm:grid-cols-3 lg:grid-cols-6 sm:gap-4 sm:p-6">
          <MetricCard label="Account units" value={String(group.accountUnits)} />
          <MetricCard label="Active units" value={String(group.activeAccountUnits)} />
          <MetricCard label="Principal total" value={pesos.format(group.totalPrincipal)} />
          <MetricCard label="Outstanding" value={pesos.format(group.totalOutstanding)} />
          <MetricCard label="Total payable" value={pesos.format(totalPayable)} />
          <MetricCard label="Income" value={pesos.format(totalIncome)} />
        </div>
      </section>

      <section className="overflow-hidden rounded-[22px] bg-white shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px]">
        <div className="border-b border-[#EEF3EF] px-4 py-4 sm:px-6">
          <h2 className="text-base font-extrabold text-auth-text">Status matrix</h2>
          <p className="mt-1 text-sm text-auth-muted">
            Snapshot of cycle health for this borrower. Read-only.
          </p>
        </div>
        <div className="grid grid-cols-2 gap-3 p-4 sm:grid-cols-4 sm:gap-4 sm:p-6">
          <MetricCard label="Loan cycles" value={String(group.accountCount)} />
          <MetricCard label="Active cycles" value={String(group.activeCount)} />
          <MetricCard label="Renewed cycles" value={String(group.renewedCount)} />
          <MetricCard label="For renewal" value={String(forRenewalCount)} />
          <MetricCard label="Delinquent" value={String(group.delinquentCount)} />
          <MetricCard label="Completed" value={String(completedCount)} />
          <MetricCard label="Overall health" value={group.health} />
          <MetricCard
            label="Collected vs principal"
            value={
              group.totalPrincipal > 0
                ? `${Math.max(
                    0,
                    Math.round(
                      ((group.totalPrincipal - group.totalOutstanding) / group.totalPrincipal) *
                        100,
                    ),
                  )}%`
                : "—"
            }
          />
        </div>
      </section>

      <section className="overflow-hidden rounded-[22px] bg-white shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px]">
        <div className="border-b border-[#EEF3EF] px-4 py-4 sm:px-6">
          <h2 className="text-base font-extrabold text-auth-text">Borrower accounts</h2>
          <p className="mt-1 text-sm text-auth-muted">
            All loan cycles under this borrower.
          </p>
        </div>

        {group.accounts.length === 0 ? (
          <p className="px-4 py-10 text-center text-sm text-auth-muted sm:px-6">
            No loan accounts under this borrower yet.
          </p>
        ) : (
          <>
            <div className="divide-y divide-[#EEF3EF] sm:hidden">
              {group.accounts.map((account) => (
                <div key={account.id} className="space-y-3 p-4">
                  <div className="flex items-start justify-between gap-3">
                    <div className="min-w-0">
                      <p className="font-bold text-auth-text">{account.cycleLabel}</p>
                      <p className="text-xs text-auth-muted">{account.loanNo}</p>
                    </div>
                    <HealthBadge status={account.status} />
                  </div>
                  <div className="grid grid-cols-2 gap-2 text-sm">
                    <Detail label="Principal" value={pesos.format(account.principal)} />
                    <Detail label="Outstanding" value={pesos.format(account.outstanding)} />
                    <Detail
                      label="Weekly"
                      value={account.weeklyDue != null ? pesos.format(account.weeklyDue) : "—"}
                    />
                    <Detail
                      label="Income"
                      value={
                        account.incomeAmount != null ? pesos.format(account.incomeAmount) : "—"
                      }
                    />
                    <Detail
                      label="Schedule"
                      value={`${account.releaseDate} → ${account.dueDate}`}
                    />
                    <Detail
                      label="Units"
                      value={`${accountUnitsFromPrincipal(account.principal)}`}
                    />
                  </div>
                </div>
              ))}
            </div>

            <div className="hidden overflow-x-auto sm:block">
              <table className="min-w-[920px] w-full text-left text-sm">
                <thead className="bg-[#F7FBF8] text-xs tracking-wide text-auth-muted uppercase">
                  <tr>
                    <th className="px-5 py-3.5 font-bold">Cycle</th>
                    <th className="px-5 py-3.5 font-bold">Principal</th>
                    <th className="px-5 py-3.5 font-bold">Outstanding</th>
                    <th className="px-5 py-3.5 font-bold">Weekly</th>
                    <th className="px-5 py-3.5 font-bold">Schedule</th>
                    <th className="px-5 py-3.5 font-bold">Status</th>
                  </tr>
                </thead>
                <tbody>
                  {group.accounts.map((account) => (
                    <tr key={account.id} className="border-t border-[#EEF3EF]">
                      <td className="px-5 py-3.5">
                        <p className="font-semibold text-auth-text">{account.cycleLabel}</p>
                        <p className="text-xs text-auth-muted">
                          {account.loanNo}
                          {account.isRenewed ? " · Renewed" : " · First cycle"}
                          {" · "}
                          {accountUnitsFromPrincipal(account.principal)} unit
                          {accountUnitsFromPrincipal(account.principal) === 1 ? "" : "s"}
                        </p>
                      </td>
                      <td className="px-5 py-3.5 font-bold text-auth-text">
                        {pesos.format(account.principal)}
                      </td>
                      <td className="px-5 py-3.5 font-bold text-auth-text">
                        {pesos.format(account.outstanding)}
                      </td>
                      <td className="px-5 py-3.5 text-auth-text">
                        {account.weeklyDue != null ? pesos.format(account.weeklyDue) : "—"}
                      </td>
                      <td className="px-5 py-3.5 text-auth-muted">
                        {account.releaseDate} → {account.dueDate}
                      </td>
                      <td className="px-5 py-3.5">
                        <HealthBadge status={account.status} />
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
  );
}

function MetricCard({ label, value }: { label: string; value: string }) {
  return (
    <div className="rounded-2xl bg-[#F7FBF8] p-3.5 ring-1 ring-[#E4EEE8]">
      <p className="text-xs font-semibold text-auth-muted">{label}</p>
      <p className="mt-1 truncate text-base font-extrabold text-auth-text">{value}</p>
    </div>
  );
}

function Detail({ label, value }: { label: string; value: string }) {
  return (
    <div>
      <p className="text-xs text-auth-muted">{label}</p>
      <p className="font-semibold text-auth-text">{value}</p>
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
