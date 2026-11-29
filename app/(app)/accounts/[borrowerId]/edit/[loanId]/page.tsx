import { Suspense } from "react";
import { AccountLoanEditClient } from "@/components/accounts/account-loan-edit-client";

export default async function AccountLoanEditPage({
  params,
}: {
  params: Promise<{ borrowerId: string; loanId: string }>;
}) {
  const { borrowerId, loanId } = await params;

  return (
    <Suspense
      fallback={
        <div className="rounded-[28px] bg-white p-8 text-auth-muted shadow-sm ring-1 ring-[#E4EEE8]">
          Loading loan editor…
        </div>
      }
    >
      <AccountLoanEditClient borrowerId={borrowerId} loanId={loanId} />
    </Suspense>
  );
}