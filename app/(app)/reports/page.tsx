import { Suspense } from "react";
import { connection } from "next/server";
import { ReportsPage } from "@/components/reports/reports-page";
import { requireAdminProfile } from "@/lib/auth/get-current-profile";
import { getReportsOverview } from "@/lib/lending/queries";

async function ReportsContent({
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

  const data = await getReportsOverview({ period, anchor, collectorId });
  return <ReportsPage data={data} />;
}

export default function ReportsRoutePage({
  searchParams,
}: {
  searchParams: Promise<Record<string, string | string[] | undefined>>;
}) {
  return (
    <Suspense
      fallback={
        <div className="rounded-[28px] bg-white p-8 text-auth-muted shadow-sm ring-1 ring-[#E4EEE8]">
          Loading reports…
        </div>
      }
    >
      <ReportsContent searchParams={searchParams} />
    </Suspense>
  );
}
