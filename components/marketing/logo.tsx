import Image from "next/image";

type LogoProps = {
  className?: string;
  /** Fallback height used for Next Image width/height attributes. */
  height?: number;
  priority?: boolean;
};

export function Logo({ className = "", height = 96, priority = false }: LogoProps) {
  const width = Math.round(height * (2172 / 724));

  return (
    <Image
      src="/brand/mr-haz-logo.png"
      alt="MR. HAZ Lending & Collection System"
      width={width}
      height={height}
      priority={priority}
      sizes="(max-width: 640px) 260px, (max-width: 1024px) 360px, 480px"
      className={`object-contain object-left ${className || "h-auto w-auto max-w-full"}`}
    />
  );
}

export function ChartMark({ className = "h-7 w-7" }: { className?: string }) {
  return (
    <svg aria-hidden className={className} viewBox="0 0 32 32" fill="none">
      <rect x="3" y="16" width="5" height="11" rx="1.5" fill="#1c9a46" />
      <rect x="10" y="11" width="5" height="16" rx="1.5" fill="#3dbe4f" />
      <rect x="17" y="6" width="5" height="21" rx="1.5" fill="#8fe04a" />
      <rect x="24" y="3" width="5" height="24" rx="1.5" fill="#d4f562" />
    </svg>
  );
}
