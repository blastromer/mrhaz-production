import Link from "next/link";

export function PlaceholderPage({
  title,
  description,
}: {
  title: string;
  description: string;
}) {
  return (
    <div className="rounded-[22px] bg-white p-5 shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px] sm:p-8">
      <p className="text-sm font-semibold tracking-wide text-brand-800 uppercase">Coming next</p>
      <h2 className="mt-2 text-xl font-extrabold text-auth-text sm:text-2xl">{title}</h2>
      <p className="mt-2 max-w-2xl text-sm text-auth-muted sm:text-base">{description}</p>
      <Link
        href="/dashboard"
        className="mt-6 inline-flex rounded-full bg-brand-800 px-4 py-2 text-sm font-bold text-white hover:bg-brand-950"
      >
        Back to Dashboard
      </Link>
    </div>
  );
}
