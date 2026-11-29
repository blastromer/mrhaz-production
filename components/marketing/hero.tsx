import type { ReactNode } from "react";
import Link from "next/link";
import { ProductPreview } from "@/components/marketing/product-preview";

export function Hero() {
  return (
    <section id="top" className="relative overflow-hidden bg-forest text-white">
      <div aria-hidden className="pointer-events-none absolute inset-0">
        <div className="absolute -top-24 right-[-8%] h-[540px] w-[540px] rounded-full bg-[#1fa84d]/45 blur-3xl" />
        <div className="absolute top-[18%] right-[6%] h-72 w-[36rem] -rotate-12 rounded-full bg-lime/25 blur-2xl" />
        <div className="absolute bottom-[-8rem] left-[-6rem] h-80 w-80 rounded-full bg-[#0a5a32] blur-2xl" />
        <svg
          className="absolute right-[-5%] bottom-[8%] h-[420px] w-[680px] opacity-80"
          viewBox="0 0 680 420"
          fill="none"
        >
          <path
            d="M40 300C140 180 250 150 360 210C470 270 540 160 680 90"
            stroke="#8fe04a"
            strokeWidth="70"
            strokeLinecap="round"
            opacity="0.35"
          />
          <path
            d="M0 340C160 250 280 280 420 200C540 130 600 180 700 120"
            stroke="#d4f562"
            strokeWidth="36"
            strokeLinecap="round"
            opacity="0.45"
          />
        </svg>
      </div>

      <div className="relative mx-auto grid max-w-7xl items-center gap-12 px-5 pt-14 pb-28 lg:grid-cols-[minmax(0,0.92fr)_minmax(0,1.08fr)] lg:px-8 lg:pt-16 lg:pb-32">
        <div>
          <h1 className="text-5xl leading-[1.02] font-extrabold tracking-tight sm:text-6xl">
            Simple lending.
            <span className="relative mt-1 block text-lime">
              Clear collections.
              <svg
                aria-hidden
                className="absolute -bottom-2 left-0 h-3 w-[16.5rem] max-w-full sm:w-[22rem]"
                viewBox="0 0 360 14"
                fill="none"
              >
                <path
                  d="M4 9C70 3 160 2 356 8"
                  stroke="#d4f562"
                  strokeWidth="5"
                  strokeLinecap="round"
                />
              </svg>
            </span>
          </h1>
          <p className="mt-7 max-w-xl text-base leading-relaxed text-white/85 sm:text-lg">
            A modern micro-lending platform to manage borrowers, loans, collections,
            renewals, and finances — built for small and growing lending businesses
            like yours.
          </p>
          <div className="mt-8 flex flex-wrap gap-3">
            <Link
              href="/login"
              className="inline-flex items-center gap-2 rounded-full bg-lime px-5 py-3 text-sm font-bold text-forest shadow-lg shadow-black/10 hover:bg-[#e4ff7a]"
            >
              <RocketIcon />
              Get Started
              <ArrowIcon />
            </Link>
            <Link
              href="/login"
              className="inline-flex items-center gap-2 rounded-full border border-white/35 bg-white/5 px-5 py-3 text-sm font-bold text-white hover:bg-white/10"
            >
              <UserIcon />
              Sign In
            </Link>
          </div>
          <ul className="mt-10 grid gap-4 sm:grid-cols-3">
            <Trust
              icon={<ShieldIcon />}
              title="Secure & Reliable"
              text="Data Protection"
            />
            <Trust
              icon={<CloudIcon />}
              title="Cloud-Based"
              text="Access Anywhere"
            />
            <Trust
              icon={<BoltIcon />}
              title="Fast to Set Up"
              text="Start in Minutes"
            />
          </ul>
        </div>
        <ProductPreview />
      </div>

      <svg
        aria-hidden
        className="absolute bottom-0 left-0 w-full"
        viewBox="0 0 1440 120"
        preserveAspectRatio="none"
      >
        <path
          fill="#ffffff"
          d="M0 58C180 100 320 18 520 40C760 66 860 118 1100 86C1260 64 1360 40 1440 52V120H0Z"
        />
      </svg>
    </section>
  );
}

function Trust({
  icon,
  title,
  text,
}: {
  icon: ReactNode;
  title: string;
  text: string;
}) {
  return (
    <li className="flex items-center gap-3">
      <span className="text-lime">{icon}</span>
      <span>
        <span className="block text-sm font-bold">{title}</span>
        <span className="block text-xs text-white/70">{text}</span>
      </span>
    </li>
  );
}

function RocketIcon() {
  return (
    <svg viewBox="0 0 24 24" className="h-4 w-4" fill="none" stroke="currentColor" strokeWidth="1.8">
      <path d="M14 10 5 19M14.5 4.5c2.8 0 5 2.2 5 5 0 4.5-6 9-9.5 11 0-4-1-7.5-4-10 3.5-.5 6.5-2 8.5-6Z" />
      <path d="M9 15c-1.5.4-3 1.6-3.5 3.2" />
    </svg>
  );
}

function ArrowIcon() {
  return (
    <svg viewBox="0 0 24 24" className="h-4 w-4" fill="none" stroke="currentColor" strokeWidth="2">
      <path d="M5 12h14M13 6l6 6-6 6" />
    </svg>
  );
}

function UserIcon() {
  return (
    <svg viewBox="0 0 24 24" className="h-4 w-4" fill="none" stroke="currentColor" strokeWidth="1.8">
      <circle cx="12" cy="8" r="3.2" />
      <path d="M5 19c1.2-3 3.4-4.5 7-4.5S17.8 16 19 19" />
    </svg>
  );
}

function ShieldIcon() {
  return (
    <svg viewBox="0 0 24 24" className="h-7 w-7" fill="none" stroke="currentColor" strokeWidth="1.6">
      <path d="M12 3 5 6v6c0 4.2 2.8 7.2 7 8.8 4.2-1.6 7-4.6 7-8.8V6l-7-3Z" />
      <path d="m9 12 2 2 4-4" />
    </svg>
  );
}

function CloudIcon() {
  return (
    <svg viewBox="0 0 24 24" className="h-7 w-7" fill="none" stroke="currentColor" strokeWidth="1.6">
      <path d="M7 18h10a4 4 0 0 0 .4-8 5.5 5.5 0 0 0-10.6-1.4A3.8 3.8 0 0 0 7 18Z" />
    </svg>
  );
}

function BoltIcon() {
  return (
    <svg viewBox="0 0 24 24" className="h-7 w-7" fill="currentColor">
      <path d="M13 2 4 14h7l-1 8 9-12h-7l1-8Z" />
    </svg>
  );
}
