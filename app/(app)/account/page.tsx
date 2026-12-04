import { Suspense } from "react";
import { AccountPage } from "@/components/account/account-page";
import { requireAppProfile } from "@/lib/auth/get-current-profile";

async function AccountContent() {
  const profile = await requireAppProfile();
  return <AccountPage profile={profile} />;
}

export default function AccountRoutePage() {
  return (
    <Suspense
      fallback={
        <div className="rounded-[28px] bg-white p-8 text-auth-muted shadow-sm ring-1 ring-[#E4EEE8]">
          Loading account…
        </div>
      }
    >
      <AccountContent />
    </Suspense>
  );
}
