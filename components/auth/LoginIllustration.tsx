type LoginIllustrationProps = {
  className?: string;
};

/**
 * Placeholder illustration (clipboard + calendar + ₱ coin + leaves).
 * Drop a transparent PNG at `public/images/login-illustration.png` and ask to wire it.
 */
export function LoginIllustration({ className = "" }: LoginIllustrationProps) {
  return (
    <svg
      viewBox="0 0 520 420"
      className={`h-auto w-full ${className}`}
      fill="none"
      aria-hidden="true"
    >
      <ellipse cx="260" cy="392" rx="180" ry="22" fill="#03452A" opacity="0.35" />
      <g transform="translate(70 40) rotate(-6 110 160)">
        <rect x="20" y="48" width="200" height="280" rx="28" fill="#F7FFF9" stroke="#35C85A" strokeWidth="8" />
        <rect x="78" y="18" width="84" height="54" rx="16" fill="#16A34A" />
        <rect x="96" y="34" width="48" height="22" rx="10" fill="#E9FFF0" />
        {[0, 1, 2].map((i) => {
          const y = 110 + i * 70;
          return (
            <g key={i}>
              <circle cx="70" cy={y} r="16" fill="#16A34A" />
              <path
                d={`M62 ${y}l6 6 12-14`}
                stroke="#fff"
                strokeWidth="4"
                strokeLinecap="round"
                strokeLinejoin="round"
              />
              <path d={`M100 ${y}h90`} stroke="#A5CDB2" strokeWidth="10" strokeLinecap="round" />
            </g>
          );
        })}
      </g>
      <g transform="translate(250 95) rotate(7)">
        <rect width="190" height="210" rx="26" fill="#F7FFF9" stroke="#35C85A" strokeWidth="8" />
        <rect width="190" height="58" rx="26" fill="#087A3A" />
        <rect y="30" width="190" height="28" fill="#087A3A" />
        <circle cx="42" cy="29" r="10" fill="#fff" />
        <circle cx="148" cy="29" r="10" fill="#fff" />
        <g fill="#BFEED0">
          <rect x="24" y="86" width="34" height="26" rx="6" />
          <rect x="68" y="86" width="34" height="26" rx="6" />
          <rect x="112" y="86" width="34" height="26" rx="6" />
          <rect x="24" y="126" width="34" height="26" rx="6" />
          <rect x="68" y="126" width="34" height="26" rx="6" />
          <rect x="112" y="126" width="34" height="26" rx="6" />
        </g>
      </g>
      <g transform="translate(330 280)">
        <ellipse cx="70" cy="48" rx="70" ry="18" fill="#C99300" opacity="0.45" />
        <ellipse cx="70" cy="18" rx="62" ry="22" fill="#FFE77A" stroke="#D49E00" strokeWidth="4" />
        <rect x="12" y="18" width="116" height="28" fill="#FFD84D" stroke="#D49E00" strokeWidth="3" />
        <ellipse cx="70" cy="46" rx="62" ry="18" fill="#F4A900" stroke="#D49E00" strokeWidth="3" />
        <text
          x="70"
          y="28"
          textAnchor="middle"
          fontFamily="Arial, sans-serif"
          fontSize="28"
          fontWeight="900"
          fill="#A56C00"
        >
          ₱
        </text>
      </g>
      <ellipse cx="60" cy="340" rx="28" ry="12" fill="#05572C" opacity="0.5" />
      <path d="M40 300c14-36 34-44 48-20-6 22-18 36-30 44" fill="#35C85A" />
      <ellipse cx="470" cy="350" rx="24" ry="10" fill="#05572C" opacity="0.45" />
      <path d="M450 318c12-28 28-32 36-12-4 16-12 28-24 34" fill="#16A34A" />
    </svg>
  );
}
