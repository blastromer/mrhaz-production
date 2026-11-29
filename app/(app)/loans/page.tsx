import { Suspense } from "react";
import { LoansPage } from "@/components/loans/loans-page";
import { getLoans } from "@/lib/lending/queries";

async function LoansContent() {
  const loans = await getLoans();
  return <LoansPage loans={loans} />;
}

export default function LoansRoutePage() {
  return (
    <Suspense
      fallback={
        <div className="rounded-[28px] bg-white p-8 text-auth-muted shadow-sm ring-1 ring-[#E4EEE8]">
          Loading loans…
        </div>
      }
    >
      <LoansContent />
    </Suspense>
  );
}
