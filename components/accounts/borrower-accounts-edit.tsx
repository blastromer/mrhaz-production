import Link from "next/link";
import { ArrowLeft, Pencil } from "lucide-react";
import {
  accountUnitsFromPrincipal,
  type BorrowerAccountGroup,
} from "@/lib/lending/types";

const pesos = new Intl.NumberFormat("en-PH", {
  style: "currency",
  currency: "PHP",
  minimumFractionDigits: 2,
});

export function BorrowerAccountsEdit({ group }: { group: BorrowerAccountGroup }) {
  return (
    <div className="space-y-4 sm:space-y-5">
      <Link
        href={`/accounts/${group.id}`}
        className="inline-flex h-10 items-center gap-2 rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-bold text-auth-text hover:bg-[#F7FBF8]"
      >
        <ArrowLeft className="h-4 w-4" />
        Back to overview
      </Link>

      <section className="overflow-hidden rounded-[22px] bg-white shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px]">
        <div className="border-b border-[#EEF3EF] px-4 py-4 sm:px-6 sm:py-5">
          <p className="text-xs font-bold tracking-wide text-auth-muted uppercase">
            Edit accounts
          </p>
          <h1 className="mt-1 text-xl font-extrabold text-auth-text sm:text-2xl">
            {group.fullName}
          </h1>
          <p className="mt-1 text-sm text-auth-muted">
            {group.accountNo} · Choose a loan cycle to edit release date, weekly amounts, and
            payment dates.
          </p>
        </div>

        {group.accounts.length === 0 ? (
          <p className="px-4 py-10 text-center text-sm text-auth-muted sm:px-6">
            No loan accounts under this borrower yet.
          </p>
        ) : (
          <div className="divide-y divide-[#EEF3EF]">
            {group.accounts.map((account) => {
              const units = accountUnitsFromPrincipal(account.principal);
              return (
                <div
                  key={account.id}
                  className="flex flex-col gap-3 px-4 py-4 sm:flex-row sm:items-center sm:justify-between sm:px-6"
                >
                  <div className="min-w-0">
                    <p className="font-extrabold text-auth-text">{account.cycleLabel}</p>
                    <p className="mt-0.5 text-sm text-auth-muted">
                      {account.loanNo} · {pesos.format(account.principal)} · Weekly{" "}
                      {account.weeklyDue != null ? pesos.format(account.weeklyDue) : "—"} ·{" "}
                      {units} unit{units === 1 ? "" : "s"}
                    </p>
                    <p className="mt-1 text-xs font-semibold text-auth-muted">
                      {account.releaseDate} → {account.dueDate} · {account.status}
                    </p>
                  </div>
                  <Link
                    href={`/accounts/${group.id}/edit/${account.id}`}
                    className="inline-flex h-11 shrink-0 items-center justify-center gap-2 rounded-xl bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] px-4 text-sm font-bold text-white shadow-sm"
                  >
                    <Pencil className="h-4 w-4" />
                    Edit loan
                  </Link>
                </div>
              );
            })}
          </div>
        )}
      </section>
    </div>
  );
}
