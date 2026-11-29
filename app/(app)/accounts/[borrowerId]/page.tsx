import { Suspense } from "react";
import { notFound } from "next/navigation";
import { BorrowerAccountsOverview } from "@/components/accounts/borrower-accounts-overview";
import { getBorrowerAccountGroup } from "@/lib/lending/queries";

async function OverviewContent({ borrowerId }: { borrowerId: string }) {
  const group = await getBorrowerAccountGroup(borrowerId);
  if (!group) notFound();
  return <BorrowerAccountsOverview group={group} />;
}

export default async function BorrowerAccountsOverviewPage({
  params,
}: {
  params: Promise<{ borrowerId: string }>;
}) {
  const { borrowerId } = await params;

  return (
    <Suspense
      fallback={
        <div className="rounded-[28px] bg-white p-8 text-auth-muted shadow-sm ring-1 ring-[#E4EEE8]">
          Loading accounts overview…
        </div>
      }
    >
      <OverviewContent borrowerId={borrowerId} />
    </Suspense>
  );
}
