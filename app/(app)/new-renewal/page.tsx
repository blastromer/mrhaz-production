import { Suspense } from "react";
import { NewRenewalPage } from "@/components/new-renewal/new-renewal-page";
import { requireAdminProfile } from "@/lib/auth/get-current-profile";
import { getNewRenewalPageData } from "@/lib/lending/queries";

async function NewRenewalContent() {
  const profile = await requireAdminProfile();
  const data = await getNewRenewalPageData(profile.roleCode);
  return <NewRenewalPage data={data} />;
}

export default function NewRenewalRoutePage() {
  return (
    <Suspense
      fallback={
        <div className="rounded-[28px] bg-white p-8 text-auth-muted shadow-sm ring-1 ring-[#E4EEE8]">
          Loading new / renewal…
        </div>
      }
    >
      <NewRenewalContent />
    </Suspense>
  );
}
