const features = [
  {
    label: "Fast Release",
    icon: "/assets/mr-haz/icons/fast-release.svg",
  },
  {
    label: "Easy Collection",
    icon: "/assets/mr-haz/icons/easy-collection.svg",
  },
  {
    label: "Clear Reports",
    icon: "/assets/mr-haz/icons/clear-reports.svg",
  },
] as const;

export function LoginFeatureList() {
  return (
    <ul className="mt-9 flex max-w-md items-stretch gap-2 sm:gap-4">
      {features.map((feature, index) => (
        <li key={feature.label} className="flex flex-1 items-stretch gap-2 sm:gap-4">
          {index > 0 ? <span className="w-px self-stretch bg-white/25" aria-hidden /> : null}
          <div className="flex flex-1 flex-col items-center gap-2.5 text-center">
            <span className="grid h-14 w-14 place-items-center rounded-2xl bg-white/10 ring-1 ring-white/15 sm:h-16 sm:w-16">
              {/* eslint-disable-next-line @next/next/no-img-element */}
              <img src={feature.icon} alt="" className="h-7 w-7 sm:h-8 sm:w-8" />
            </span>
            <span className="text-[13px] font-semibold text-white sm:text-sm">{feature.label}</span>
          </div>
        </li>
      ))}
    </ul>
  );
}
