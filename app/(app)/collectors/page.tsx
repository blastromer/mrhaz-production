import { Suspense } from "react";
import { CollectorsPage } from "@/components/collectors/collectors-page";
import { getCollectors } from "@/lib/lending/queries";

async function CollectorsContent() {
  const collectors = await getCollectors();
  return <CollectorsPage collectors={collectors} />;
}

export default function CollectorsRoutePage() {
  return (
    <Suspense
      fallback={
        <div className="rounded-[28px] bg-white p-8 text-auth-muted shadow-sm ring-1 ring-[#E4EEE8]">
          Loading collectors…
        </div>
      }
    >
      <CollectorsContent />
    </Suspense>
  );
}
