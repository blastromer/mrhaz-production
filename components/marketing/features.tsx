import { ChartMark } from "@/components/marketing/logo";

const features = [
  {
    title: "Borrowers",
    text: "Keep complete borrower profiles and account details in one place.",
    icon: "users",
  },
  {
    title: "Collections",
    text: "Track daily payments, manage delays, and monitor delinquent accounts.",
    icon: "layers",
  },
  {
    title: "Reports",
    text: "Get clear insights on loans, collections, renewals, and performance.",
    icon: "chart",
  },
  {
    title: "Finance",
    text: "Manage cash, expenses, and profitability with confidence.",
    icon: "wallet",
  },
];

export function Features() {
  return (
    <section id="features" className="scroll-mt-24 bg-white px-5 pt-4 pb-16 lg:px-8">
      <div className="mx-auto grid max-w-7xl gap-8 sm:grid-cols-2 lg:grid-cols-4">
        {features.map((feature) => (
          <article key={feature.title} className="flex gap-3">
            <span className="grid h-12 w-12 shrink-0 place-items-center rounded-2xl bg-mint text-canopy">
              <FeatureIcon name={feature.icon} />
            </span>
            <div>
              <h2 className="text-base font-extrabold text-ink">{feature.title}</h2>
              <p className="mt-1 text-sm leading-relaxed text-neutral-600">{feature.text}</p>
            </div>
          </article>
        ))}
      </div>

      <div className="mx-auto mt-12 flex max-w-5xl flex-col items-center justify-center gap-3 rounded-full bg-forest px-5 py-4 text-white sm:flex-row sm:gap-5 sm:px-8">
        <span className="inline-flex items-center gap-2 font-extrabold">
          <ChartMark className="h-6 w-6" />
          Built for Micro-Lending Businesses
        </span>
        <span className="hidden h-6 w-px bg-white/25 sm:block" />
        <ul className="flex flex-wrap items-center justify-center gap-x-4 gap-y-2 text-sm font-semibold">
          <li className="inline-flex items-center gap-1.5">
            <Check /> Loan Management
          </li>
          <li className="inline-flex items-center gap-1.5">
            <Check /> Collection Tracking
          </li>
          <li className="inline-flex items-center gap-1.5">
            <Check /> Renewal & Financial Reports
          </li>
        </ul>
      </div>
    </section>
  );
}

function Check() {
  return (
    <svg viewBox="0 0 20 20" className="h-4 w-4 text-lime" fill="none" stroke="currentColor" strokeWidth="2.2">
      <circle cx="10" cy="10" r="8" />
      <path d="m6.5 10.2 2.2 2.2 4.8-5" />
    </svg>
  );
}

function FeatureIcon({ name }: { name: string }) {
  return (
    <svg viewBox="0 0 24 24" className="h-6 w-6" fill="none" stroke="currentColor" strokeWidth="1.7">
      {name === "users" ? (
        <path d="M9 11a3 3 0 1 0 0-6 3 3 0 0 0 0 6ZM4 19c.6-2.8 2.6-4.2 5-4.2s4.4 1.4 5 4.2M16.5 8.2a2.3 2.3 0 1 0 0-4.6M16.5 14.8c1.8.2 3.2 1.3 3.7 3.2" />
      ) : null}
      {name === "layers" ? (
        <path d="m12 3 9 5-9 5L3 8l9-5ZM3 12l9 5 9-5M3 16l9 5 9-5" />
      ) : null}
      {name === "chart" ? <path d="M4 19V10M10 19V5M16 19v-7M22 19H2" /> : null}
      {name === "wallet" ? (
        <path d="M3 7.5h16a2 2 0 0 1 2 2v8a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-10Zm13 6.2h4.2V16H16a1.4 1.4 0 0 1 0-2.8Z" />
      ) : null}
    </svg>
  );
}
