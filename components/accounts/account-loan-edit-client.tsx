"use client";

import { useRouter } from "next/navigation";
import { LoanEditPanel } from "@/components/loans/loan-edit-panel";

export function AccountLoanEditClient({
  borrowerId,
  loanId,
}: {
  borrowerId: string;
  loanId: string;
}) {
  const router = useRouter();

  return (
    <LoanEditPanel
      loanId={loanId}
      variant="page"
      backHref={`/accounts/${borrowerId}/edit`}
      onSaved={() => router.push(`/accounts/${borrowerId}`)}
    />
  );
}
