import { BarChart3, Layers, Zap } from "lucide-react";
import type { ReactNode } from "react";
import { Logo } from "@/components/marketing/logo";
import { LoginIllustration } from "@/components/auth/LoginIllustration";

type AuthBrandPanelProps = {
  title?: string;
  highlight?: string;
  tagline?: string;
};

const features = [
  { label: "Fast Release", icon: Zap, tone: "lime" as const },
  { label: "Easy Collection", icon: Layers, tone: "white" as const },
  { label: "Clear Reports", icon: BarChart3, tone: "lime" as const },
];

export function AuthBrandPanel({
  title = "Welcome back to",
  highlight = "MR. HAZ",
  tagline = "Manage lending with clarity and confidence.",
}: AuthBrandPanelProps) {
  return (
    <div className="auth-motion relative z-10 flex h-full flex-col px-[5.5vw] pt-10 pb-8 [@media(max-height:760px)]:pt-7 [@media(max-height:760px)]:pb-5">
      <Logo
        height={120}
        priority
        className="h-auto w-[clamp(220px,28vw,340px)] max-w-full"
      />

      <div className="mt-10 max-w-xl [@media(max-height:760px)]:mt-6">
        <span className="mb-6 block h-2 w-[70px] rounded bg-auth-lime" />
        <h1 className="text-[clamp(2.75rem,4.2vw,4.25rem)] leading-[1.05] font-extrabold tracking-tight">
          <span className="block text-white">{title}</span>
          <span className="mt-1 block text-auth-lime">{highlight}</span>
        </h1>
        <p className="mt-3 max-w-lg text-[clamp(1.125rem,1.5vw,1.625rem)] font-normal text-white/95">
          {tagline}
        </p>
      </div>

      <ul className="mt-10 flex max-w-xl items-stretch [@media(max-height:760px)]:mt-6">
        {features.map((feature, index) => {
          const Icon = feature.icon;
          return (
            <li key={feature.label} className="flex flex-1 items-stretch">
              {index > 0 ? (
                <span className="mx-3 w-px self-stretch bg-white/20 sm:mx-4" aria-hidden="true" />
              ) : null}
              <FeatureTile
                label={feature.label}
                icon={
                  <Icon
                    className={`h-9 w-9 ${feature.tone === "lime" ? "text-auth-lime" : "text-white"}`}
                    strokeWidth={2.1}
                    aria-hidden="true"
                  />
                }
              />
            </li>
          );
        })}
      </ul>

      <div className="relative mt-auto flex justify-center pt-6 lg:justify-start xl:pl-4">
        <div className="auth-float relative w-[clamp(280px,34vw,480px)] [@media(max-height:760px)]:w-[clamp(220px,28vw,340px)]">
          <div
            aria-hidden="true"
            className="absolute -bottom-2 left-1/2 h-10 w-[78%] -translate-x-1/2 rounded-[100%] bg-brand-950/45 blur-md"
          />
          <LoginIllustration className="relative drop-shadow-xl" />
        </div>
      </div>
    </div>
  );
}

function FeatureTile({ icon, label }: { icon: ReactNode; label: string }) {
  return (
    <div className="flex flex-1 flex-col items-center gap-3 text-center">
      <span className="grid h-20 w-20 place-items-center rounded-[22px] border border-white/20 bg-white/[0.08] shadow-[inset_0_1px_0_rgba(255,255,255,0.18)]">
        {icon}
      </span>
      <span className="text-xl font-bold text-white">{label}</span>
    </div>
  );
}
