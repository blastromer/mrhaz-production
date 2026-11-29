import { Suspense } from "react";
import { notFound, redirect } from "next/navigation";
import { BorrowerAccountsEdit } from "@/components/accounts/borrower-accounts-edit";
import { getBorrowerAccountGroup } from "@/lib/lending/queries";

async function EditContent({ borrowerId }: { borrowerId: string }) {
  const group = await getBorrowerAccountGroup(borrowerId);
  if (!group) notFound();
  if (group.accounts.length === 1) {
    redirect(`/accounts/${borrowerId}/edit/${group.accounts[0].id}`);
  }
  return <BorrowerAccountsEdit group={group} />;
}

export default async function BorrowerAccountsEditPage({
  params,
}: {
  params: Promise<{ borrowerId: string }>;
}) {
  const { borrowerId } = await params;

  return (
    <Suspense
      fallback={
        <div className="rounded-[28px] bg-white p-8 text-auth-muted shadow-sm ring-1 ring-[#E4EEE8]">
          Loading account editor…
        </div>
      }
    >
      <EditContent borrowerId={borrowerId} />
    </Suspense>
  );
}