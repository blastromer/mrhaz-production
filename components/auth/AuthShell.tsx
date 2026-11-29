import type { ReactNode } from "react";
import { Logo } from "@/components/marketing/logo";
import { AuthBrandPanel } from "@/components/auth/AuthBrandPanel";

type AuthShellProps = {
  children: ReactNode;
  brandTitle?: string;
  brandHighlight?: string;
  brandTagline?: string;
  /** Wider card for multi-field forms like register */
  wide?: boolean;
  /** Allow vertical scroll on desktop when the form is tall */
  scrollable?: boolean;
};

export function AuthShell({
  children,
  brandTitle,
  brandHighlight,
  brandTagline,
  wide = false,
  scrollable = false,
}: AuthShellProps) {
  return (
    <main className="relative min-h-dvh overflow-x-hidden bg-white lg:h-dvh lg:overflow-hidden">
      {/* Desktop green canvas */}
      <div
        aria-hidden="true"
        className="absolute inset-0 hidden bg-[linear-gradient(145deg,var(--brand-800)_0%,var(--brand-900)_48%,var(--brand-950)_100%)] lg:block"
      />
      <div
        aria-hidden="true"
        className="pointer-events-none absolute top-[18%] left-[18%] hidden h-[42%] w-[42%] rounded-full bg-[radial-gradient(circle,rgba(183,232,26,0.18),transparent_68%)] lg:block"
      />

      <LimeRibbons />
      <DotClusters />

      {/* Desktop brand content — left ~56% */}
      <div className="relative z-10 hidden h-full w-[min(56%,720px)] lg:block">
        <AuthBrandPanel
          title={brandTitle}
          highlight={brandHighlight}
          tagline={brandTagline}
        />
      </div>

      <svg width="0" height="0" aria-hidden="true" className="absolute">
        <defs>
          <clipPath id="auth-curve-clip" clipPathUnits="objectBoundingBox">
            <path d="M0.56,0 C0.50,0.28 0.50,0.72 0.56,1 L1,1 L1,0 Z" />
          </clipPath>
        </defs>
      </svg>

      {/* Desktop white curved wash (no children — avoids duplicate forms) */}
      <div
        aria-hidden="true"
        className="absolute inset-0 z-20 hidden bg-white bg-[radial-gradient(ellipse_at_70%_40%,var(--wash),transparent_55%)] lg:block"
        style={{ clipPath: "url(#auth-curve-clip)" }}
      >
        <RightDecor />
      </div>

      {/* Mobile header */}
      <header className="relative z-10 rounded-b-[28px] bg-[linear-gradient(145deg,var(--brand-800),var(--brand-950))] px-5 pt-8 pb-16 lg:hidden">
        <Logo height={88} priority className="mx-auto h-auto w-[min(260px,78vw)]" />
      </header>

      {/* Single auth card — mobile stacked / desktop centered in right zone */}
      <div
        className={`relative z-30 -mt-8 px-5 pb-10 lg:absolute lg:inset-y-0 lg:right-0 lg:mt-0 lg:flex lg:w-[44%] lg:justify-center lg:px-[2.5vw] lg:pb-0 ${
          scrollable ? "lg:items-start lg:overflow-y-auto lg:py-10" : "lg:items-center"
        }`}
      >
        <div
          className={`auth-motion w-full max-w-[420px] ${wide ? "lg:max-w-[460px]" : "lg:max-w-[400px]"}`}
          style={{ animationDelay: "70ms" }}
        >
          <div className="rounded-[28px] bg-white p-6 shadow-[0_24px_60px_rgba(4,71,42,0.12),0_2px_8px_rgba(4,71,42,0.06)] sm:p-8 lg:px-9 lg:py-8 [@media(max-height:760px)]:lg:px-7 [@media(max-height:760px)]:lg:py-6">
            {children}
          </div>
        </div>

        <svg
          aria-hidden="true"
          className="pointer-events-none absolute right-0 bottom-0 h-40 w-56 opacity-70 lg:hidden"
          viewBox="0 0 220 160"
          fill="none"
        >
          <path
            d="M-10 120C50 70 110 140 230 40"
            stroke="url(#m-wave)"
            strokeWidth="18"
            strokeLinecap="round"
          />
          <path
            d="M20 150C90 100 140 150 230 80"
            stroke="#DDF5A6"
            strokeWidth="10"
            strokeLinecap="round"
            opacity="0.7"
          />
          <defs>
            <linearGradient id="m-wave" x1="0" y1="0" x2="1" y2="1">
              <stop stopColor="#B7E81A" />
              <stop offset="1" stopColor="#DDF5A6" />
            </linearGradient>
          </defs>
        </svg>
      </div>
    </main>
  );
}

function LimeRibbons() {
  return (
    <svg
      aria-hidden="true"
      className="pointer-events-none absolute inset-0 z-[5] hidden h-full w-full lg:block"
      viewBox="0 0 1440 900"
      preserveAspectRatio="none"
      fill="none"
    >
      <path
        d="M-40 820 C280 640 420 760 720 520 C900 400 980 430 1180 300"
        stroke="#B7E81A"
        strokeWidth="54"
        strokeLinecap="round"
        opacity="0.55"
      />
      <path
        d="M-60 880 C260 700 460 820 760 580 C940 460 1040 500 1220 360"
        stroke="#16A34A"
        strokeWidth="36"
        strokeLinecap="round"
        opacity="0.45"
      />
    </svg>
  );
}

function DotClusters() {
  return (
    <div aria-hidden="true" className="pointer-events-none absolute inset-0 z-[6] hidden lg:block">
      <DotGrid className="absolute top-[8%] left-[48%] h-40 w-36 opacity-[0.15]" />
      <DotGrid className="absolute bottom-[6%] left-[4%] h-44 w-44 opacity-[0.15]" />
      <DotGrid className="absolute right-[46%] bottom-[10%] h-36 w-40 opacity-[0.12]" />
    </div>
  );
}

function DotGrid({ className }: { className?: string }) {
  return (
    <svg className={className} viewBox="0 0 120 120" aria-hidden="true">
      {Array.from({ length: 10 }).map((_, row) =>
        Array.from({ length: 10 }).map((__, col) => (
          <circle
            key={`${row}-${col}`}
            cx={6 + col * 12}
            cy={6 + row * 12}
            r="2"
            fill="#fff"
          />
        )),
      )}
    </svg>
  );
}

function RightDecor() {
  return (
    <>
      {/* Same curve style — widened left so strokes reach the blank area near the card */}
      <svg
        aria-hidden="true"
        className="pointer-events-none absolute -top-10 right-0 h-[340px] w-[min(52vw,560px)]"
        viewBox="0 0 560 340"
        fill="none"
        preserveAspectRatio="xMaxYMin meet"
      >
        <path
          d="M580 10C420 -20 260 40 200 160C150 260 180 320 280 380"
          stroke="url(#r-top)"
          strokeWidth="36"
          strokeLinecap="round"
        />
        <path
          d="M590 50C450 20 310 70 255 170C210 255 240 310 330 360"
          stroke="#DDF5A6"
          strokeWidth="20"
          strokeLinecap="round"
          opacity="0.9"
        />
        <defs>
          <linearGradient id="r-top" x1="1" y1="0" x2="0" y2="1">
            <stop stopColor="#B7E81A" />
            <stop offset="1" stopColor="#DDF5A6" />
          </linearGradient>
        </defs>
      </svg>
      <svg
        aria-hidden="true"
        className="pointer-events-none absolute right-0 bottom-0 h-[280px] w-[min(58vw,640px)]"
        viewBox="0 0 640 280"
        fill="none"
        preserveAspectRatio="xMaxYMax meet"
      >
        <path
          d="M-40 200C140 90 280 220 420 140C520 80 580 70 680 20"
          stroke="url(#r-bot)"
          strokeWidth="30"
          strokeLinecap="round"
        />
        <path
          d="M-10 240C160 130 300 250 430 175C525 120 590 110 690 60"
          stroke="#DDF5A6"
          strokeWidth="16"
          strokeLinecap="round"
          opacity="0.85"
        />
        <defs>
          <linearGradient id="r-bot" x1="0" y1="0" x2="1" y2="1">
            <stop stopColor="#B7E81A" />
            <stop offset="1" stopColor="#DDF5A6" />
          </linearGradient>
        </defs>
      </svg>
      <DotGrid className="absolute top-10 right-16 h-32 w-32 opacity-[0.18]" />
      <DotGrid className="absolute top-1/3 right-2 h-40 w-28 opacity-[0.12]" />
    </>
  );
}
