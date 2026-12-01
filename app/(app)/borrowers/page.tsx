import { Suspense } from "react";
import { BorrowersPage } from "@/components/borrowers/borrowers-page";
import { getCurrentProfile } from "@/lib/auth/get-current-profile";
import { getBorrowerCreateOptions, getBorrowers } from "@/lib/lending/queries";

async function BorrowersContent() {
  const profile = await getCurrentProfile();
  const [borrowers, createOptions] = await Promise.all([
    getBorrowers(profile.roleCode),
    getBorrowerCreateOptions(profile.roleCode),
  ]);
  return <BorrowersPage borrowers={borrowers} createOptions={createOptions} />;
}

export default function BorrowersRoutePage() {
  return (
    <Suspense
      fallback={
        <div className="rounded-[28px] bg-white p-8 text-auth-muted shadow-sm ring-1 ring-[#E4EEE8]">
          Loading borrowers…
        </div>
      }
    >
      <BorrowersContent />
    </Suspense>
  );
}
