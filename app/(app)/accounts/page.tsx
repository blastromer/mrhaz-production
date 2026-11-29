import { Suspense } from "react";
import { AccountsPage } from "@/components/accounts/accounts-page";
import { getBorrowerAccountGroups } from "@/lib/lending/queries";

async function AccountsContent() {
  const groups = await getBorrowerAccountGroups();
  return <AccountsPage groups={groups} />;
}

export default function AccountsRoutePage() {
  return (
    <Suspense
      fallback={
        <div className="rounded-[28px] bg-white p-8 text-auth-muted shadow-sm ring-1 ring-[#E4EEE8]">
          Loading accounts…
        </div>
      }
    >
      <AccountsContent />
    </Suspense>
  );
}
