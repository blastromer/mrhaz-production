import { Suspense } from "react";
import { connection } from "next/server";
import { FinancePage } from "@/components/finance/finance-page";
import { requireAdminProfile } from "@/lib/auth/get-current-profile";
import { getFinanceOverview } from "@/lib/lending/queries";

async function FinanceContent({
  searchParams,
}: {
  searchParams: Promise<Record<string, string | string[] | undefined>>;
}) {
  await connection();
  await requireAdminProfile();

  const params = await searchParams;
  const period = typeof params.period === "string" ? params.period : "month";
  const anchor = typeof params.anchor === "string" ? params.anchor : null;
  const collectorId =
    typeof params.collector === "string" ? params.collector : null;

  const data = await getFinanceOverview({ period, anchor, collectorId });
  return <FinancePage data={data} />;
}

export default function FinanceRoutePage({
  searchParams,
}: {
  searchParams: Promise<Record<string, string | string[] | undefined>>;
}) {
  return (
    <Suspense
      fallback={
        <div className="rounded-[28px] bg-white p-8 text-auth-muted shadow-sm ring-1 ring-[#E4EEE8]">
          Loading finance…
        </div>
      }
    >
      <FinanceContent searchParams={searchParams} />
    </Suspense>
  );
}
