import { Logo } from "@/components/marketing/logo";
import { LoginFeatureList } from "@/components/auth/login-feature-list";

export function LoginHero() {
  return (
    <aside className="relative hidden h-dvh min-h-dvh flex-col overflow-hidden bg-gradient-to-br from-haz-deep to-haz-primary text-white lg:flex">
      <div aria-hidden className="pointer-events-none absolute inset-x-0 bottom-0 h-[38%] w-full">
        {/* eslint-disable-next-line @next/next/no-img-element */}
        <img
          src="/assets/mr-haz/backgrounds/login-green-wave.svg"
          alt=""
          className="h-full w-full object-cover object-bottom opacity-90"
        />
      </div>

      <div
        className="relative z-10 flex h-full flex-col px-12 pt-11 pb-72 xl:px-14"
        style={{ animation: "haz-fade-up 450ms ease-out both" }}
      >
        <Logo
          height={100}
          priority
          className="h-[88px] w-auto max-w-[320px]"
        />

        <div className="mt-10 max-w-lg xl:mt-12">
          <span className="mb-5 block h-[5px] w-[42px] rounded-full bg-haz-lime" />
          <h1 className="text-[2.5rem] leading-[1.05] font-extrabold tracking-tight xl:text-[3rem]">
            <span className="block text-white">Welcome back to</span>
            <span className="mt-1 block text-haz-lime">MR. HAZ</span>
          </h1>
          <p className="mt-4 max-w-md text-base text-white/90 xl:text-lg">
            Manage lending with clarity and confidence.
          </p>
        </div>

        <LoginFeatureList />
      </div>

      {/* eslint-disable-next-line @next/next/no-img-element */}
      <img
        src="/assets/mr-haz/illustrations/lending-overview.svg"
        alt=""
        className="pointer-events-none absolute right-6 bottom-4 z-10 w-[min(340px,58%)] max-w-full drop-shadow-lg xl:right-8"
      />
    </aside>
  );
}
