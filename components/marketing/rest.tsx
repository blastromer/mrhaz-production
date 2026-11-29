import Link from "next/link";
import { Logo } from "@/components/marketing/logo";

const benefits = [
  {
    title: "Every borrower in one record",
    text: "Profiles, accounts, and loan cycles stay together, so a collector never has to hunt through separate lists.",
  },
  {
    title: "Collections you can act on",
    text: "See what is due, delayed, or delinquent, and record a payment without losing the installment it belongs to.",
  },
  {
    title: "Renewals that keep history",
    text: "A renewal starts a new loan cycle. The previous loan and its payments stay intact.",
  },
];

const included = [
  "Borrowers, accounts, and loan schedules",
  "Weekly collections and payment history",
  "Renewal preview before any cash moves",
  "Cash, expenses, and capital kept apart from profit",
];

const faqs = [
  {
    question: "Who is MR. HAZ for?",
    answer:
      "Small and growing lending businesses that release loans, collect weekly payments, and renew borrowers without losing the record of what already happened.",
  },
  {
    question: "Does a renewal replace the old loan?",
    answer:
      "No. A renewal settles the current cycle and opens a new one. The old payments stay on the original loan.",
  },
  {
    question: "Can collectors see every borrower?",
    answer:
      "Collectors work with the borrowers assigned to them. Managers and admins keep the wider view. Access is enforced in the database, not only in the screen.",
  },
  {
    question: "Is the cash in the drawer the same as profit?",
    answer:
      "No. Cash on hand, capital put into the business, and income from fees are tracked separately so a full drawer is not mistaken for a profit.",
  },
];

export function Benefits() {
  return (
    <section id="benefits" className="scroll-mt-24 bg-[#f6fbf3] px-5 py-16 lg:px-8">
      <div className="mx-auto max-w-7xl">
        <h2 className="text-3xl font-extrabold tracking-tight text-ink">
          Built around how lending actually runs
        </h2>
        <p className="mt-3 max-w-2xl text-neutral-600">
          The workspace follows the loan, the installment, and the payment — not a single balance that gets overwritten.
        </p>
        <div className="mt-8 grid gap-4 md:grid-cols-3">
          {benefits.map((benefit) => (
            <article key={benefit.title} className="rounded-3xl bg-white p-6 shadow-sm">
              <h3 className="text-lg font-extrabold text-ink">{benefit.title}</h3>
              <p className="mt-2 text-sm leading-relaxed text-neutral-600">{benefit.text}</p>
            </article>
          ))}
        </div>
      </div>
    </section>
  );
}

export function Pricing() {
  return (
    <section id="pricing" className="scroll-mt-24 bg-white px-5 py-16 lg:px-8">
      <div className="mx-auto grid max-w-7xl items-center gap-8 rounded-[2rem] bg-forest px-6 py-10 text-white lg:grid-cols-[1.1fr_0.9fr] lg:px-12">
        <div>
          <h2 className="text-3xl font-extrabold tracking-tight">One workspace for the lending desk</h2>
          <p className="mt-3 max-w-xl text-white/80">
            Pricing is confirmed with your team before an account is opened. There is no public rate card yet.
          </p>
          <Link
            href="/login"
            className="mt-6 inline-flex rounded-full bg-lime px-5 py-3 text-sm font-bold text-forest hover:bg-[#e4ff7a]"
          >
            Get Started
          </Link>
        </div>
        <ul className="space-y-3">
          {included.map((item) => (
            <li key={item} className="flex items-start gap-3 text-sm font-semibold">
              <span className="mt-0.5 text-lime">✓</span>
              {item}
            </li>
          ))}
        </ul>
      </div>
    </section>
  );
}

export function Faq() {
  return (
    <section id="faq" className="scroll-mt-24 bg-white px-5 pb-16 lg:px-8">
      <div className="mx-auto max-w-3xl">
        <h2 className="text-3xl font-extrabold tracking-tight text-ink">Questions</h2>
        <div className="mt-6 divide-y divide-neutral-200 border-y border-neutral-200">
          {faqs.map((faq) => (
            <details key={faq.question} className="group py-4">
              <summary className="cursor-pointer list-none font-bold text-ink [&::-webkit-details-marker]:hidden">
                <span className="flex items-center justify-between gap-4">
                  {faq.question}
                  <span className="text-canopy group-open:rotate-45">+</span>
                </span>
              </summary>
              <p className="mt-2 max-w-2xl text-sm leading-relaxed text-neutral-600">{faq.answer}</p>
            </details>
          ))}
        </div>
      </div>
    </section>
  );
}

export function SiteFooter() {
  return (
    <footer className="mt-auto border-t border-neutral-200 bg-white px-5 py-8 lg:px-8">
      <div className="mx-auto flex max-w-7xl flex-col gap-4 sm:flex-row sm:items-center sm:justify-between">
        <Logo height={96} className="h-[64px] w-auto" />
        <p className="text-sm text-neutral-500">Micro-lending management for growing lending desks.</p>
      </div>
    </footer>
  );
}
