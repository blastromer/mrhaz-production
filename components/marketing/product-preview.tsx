const sidebar = [
  { label: "Dashboard", icon: "grid", active: true },
  { label: "Borrowers", icon: "users" },
  { label: "Loans", icon: "doc" },
  { label: "Collections", icon: "card" },
  { label: "Renewals", icon: "refresh" },
  { label: "Finance", icon: "wallet" },
  { label: "Accounting", icon: "calc" },
  { label: "Reports", icon: "chart" },
  { label: "Settings", icon: "gear" },
];

export function ProductPreview() {
  return (
    <div className="relative mx-auto w-full max-w-[640px]">
      <div className="rounded-[1.6rem] bg-gradient-to-b from-neutral-300 to-neutral-400 p-[10px] shadow-[0_30px_70px_-28px_rgba(0,0,0,0.55)]">
        <div className="overflow-hidden rounded-[1.15rem] bg-[#f4f6f3] ring-1 ring-black/10">
          <div className="flex min-h-[390px]">
            <aside className="flex w-[138px] shrink-0 flex-col bg-[#0d3f27] px-2.5 py-3 text-white">
              <div className="mb-3 flex items-center gap-1.5 px-1.5">
                <span className="grid h-5 w-5 grid-cols-2 gap-px">
                  <span className="rounded-[1px] bg-lime" />
                  <span className="rounded-[1px] bg-[#8fe04a]" />
                  <span className="rounded-[1px] bg-canopy" />
                  <span className="rounded-[1px] bg-white" />
                </span>
                <span className="text-[11px] font-extrabold tracking-tight">MR.HAZ</span>
              </div>
              <nav className="flex flex-col gap-0.5" aria-label="Preview">
                {sidebar.map((item) => (
                  <div
                    key={item.label}
                    className={`flex items-center gap-2 rounded-lg px-2 py-1.5 text-[11px] ${
                      item.active ? "bg-canopy font-semibold" : "text-white/85"
                    }`}
                  >
                    <SideIcon name={item.icon} />
                    {item.label}
                  </div>
                ))}
              </nav>
            </aside>

            <div className="min-w-0 flex-1 p-3">
              <div className="flex items-start justify-between gap-2">
                <div>
                  <p className="text-[13px] font-bold text-ink">Dashboard</p>
                  <p className="text-[11px] font-semibold text-ink">
                    Good morning, Admin! <span aria-hidden>👋</span>
                  </p>
                  <p className="text-[9px] text-neutral-500">
                    Here&apos;s your lending business overview today.
                  </p>
                </div>
                <div className="flex items-center gap-1.5">
                  <span className="rounded-md border border-neutral-200 bg-white px-1.5 py-1 text-[8px] text-neutral-600">
                    Nov 1 – Nov 27, 2026
                  </span>
                  <span className="grid h-5 w-5 place-items-center rounded-full bg-white text-[9px] shadow-sm">
                    🔔
                  </span>
                  <span className="grid h-5 w-5 place-items-center rounded-full bg-canopy text-[8px] font-bold text-white">
                    MH
                  </span>
                </div>
              </div>

              <div className="mt-2.5 grid grid-cols-4 gap-1.5">
                <Stat tone="green" value="200" label="Total Accounts" icon="users" />
                <Stat tone="green" value="70" label="Active Accounts" icon="check" />
                <Stat tone="amber" value="130" label="Inactive / Delinquent" icon="clock" />
                <Stat tone="blue" value="₱350,000" label="Active Principal" icon="peso" />
              </div>

              <div className="mt-2 grid grid-cols-2 gap-1.5">
                <div className="rounded-xl bg-white p-2.5 shadow-sm">
                  <p className="text-[10px] font-bold text-ink">Collection Summary</p>
                  <div className="mt-2 flex items-center gap-2">
                    <div
                      className="grid h-16 w-16 shrink-0 place-items-center rounded-full"
                      style={{
                        background:
                          "conic-gradient(#1c9a46 0 82%, #e7f6dc 82% 100%)",
                      }}
                    >
                      <span className="grid h-11 w-11 place-items-center rounded-full bg-white text-[11px] font-extrabold text-ink">
                        82%
                      </span>
                    </div>
                    <div>
                      <p className="text-[13px] font-extrabold text-ink">₱18,150</p>
                      <p className="text-[9px] text-neutral-500">Collected Today</p>
                      <p className="text-[9px] text-neutral-400">of ₱22,000 Due</p>
                    </div>
                  </div>
                </div>

                <div className="rounded-xl bg-white p-2.5 shadow-sm">
                  <p className="text-[10px] font-bold text-ink">Loan Portfolio</p>
                  <div className="mt-2 flex items-center gap-2">
                    <div
                      className="relative grid h-16 w-16 shrink-0 place-items-center rounded-full"
                      style={{
                        background:
                          "conic-gradient(#22a34a 0 35%, #f5b942 35% 58%, #ef5350 58% 100%)",
                      }}
                    >
                      <span className="grid h-10 w-10 place-items-center rounded-full bg-white text-center text-[8px] leading-tight font-bold text-ink">
                        200
                        <br />
                        Accounts
                      </span>
                    </div>
                    <ul className="space-y-0.5 text-[8px] text-neutral-600">
                      <li className="flex items-center gap-1">
                        <Dot color="#22a34a" /> Active 70 (35%)
                      </li>
                      <li className="flex items-center gap-1">
                        <Dot color="#f5b942" /> Delayed 45 (23%)
                      </li>
                      <li className="flex items-center gap-1">
                        <Dot color="#ef5350" /> Delinquent 85 (42%)
                      </li>
                    </ul>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
      <div className="mx-auto h-3 w-[104%] -translate-x-[2%] rounded-b-2xl bg-gradient-to-b from-neutral-300 to-neutral-500" />
      <div className="mx-auto h-1.5 w-28 rounded-b-md bg-neutral-600" />
    </div>
  );
}

function Stat({
  tone,
  value,
  label,
  icon,
}: {
  tone: "green" | "amber" | "blue";
  value: string;
  label: string;
  icon: "users" | "check" | "clock" | "peso";
}) {
  const tones = {
    green: "bg-[#eaf8e4] text-[#157a38]",
    amber: "bg-[#fff4df] text-[#c4841d]",
    blue: "bg-[#e7f2ff] text-[#2d6cb5]",
  };

  return (
    <div className={`rounded-xl px-1.5 py-2 ${tones[tone]}`}>
      <div className="flex items-center justify-between">
        <span className="text-[8px] font-semibold opacity-80">{label}</span>
        <SideIcon name={icon} />
      </div>
      <p className="mt-1 text-[13px] font-extrabold leading-none text-ink">{value}</p>
    </div>
  );
}

function Dot({ color }: { color: string }) {
  return <span className="inline-block h-1.5 w-1.5 rounded-full" style={{ background: color }} />;
}

function SideIcon({ name }: { name: string }) {
  return (
    <svg viewBox="0 0 16 16" className="h-3 w-3 shrink-0" fill="none" stroke="currentColor" strokeWidth="1.4">
      {name === "grid" ? <path d="M2 2h5v5H2zM9 2h5v5H9zM2 9h5v5H2zM9 9h5v5H9z" /> : null}
      {name === "users" ? <path d="M6 7a2 2 0 1 0 0-4 2 2 0 0 0 0 4ZM2.5 13c.4-2 1.8-3 3.5-3s3.1 1 3.5 3M11 6.5a1.6 1.6 0 1 0 0-3.2M11 10c1.4.2 2.4 1 2.7 3" /> : null}
      {name === "doc" ? <path d="M4 2h5l3 3v9H4zM9 2v3h3" /> : null}
      {name === "card" ? <path d="M2 4.5h12v7H2zM2 7h12" /> : null}
      {name === "refresh" ? <path d="M13 8a5 5 0 1 1-1.4-3.4M13 2.5V5h-2.5" /> : null}
      {name === "wallet" ? <path d="M2.5 4.5h11v8h-11zM10 8.5h3.5v2H10a1 1 0 0 1 0-2Z" /> : null}
      {name === "calc" ? <path d="M4 2h8v12H4zM6 5h4M6 8h1M9 8h1M6 11h1M9 11h1" /> : null}
      {name === "chart" ? <path d="M3 13V8M8 13V3M13 13V6" /> : null}
      {name === "gear" ? <path d="M8 10.2a2.2 2.2 0 1 0 0-4.4 2.2 2.2 0 0 0 0 4.4ZM8 1.8v1.6M8 12.6v1.6M1.8 8h1.6M12.6 8h1.6M3.4 3.4l1.1 1.1M11.5 11.5l1.1 1.1M12.6 3.4l-1.1 1.1M4.5 11.5l-1.1 1.1" /> : null}
      {name === "check" ? <path d="M3 8.5 6.2 12 13 4" /> : null}
      {name === "clock" ? <path d="M8 13.5a5.5 5.5 0 1 0 0-11 5.5 5.5 0 0 0 0 11ZM8 5v3.2L10 10" /> : null}
      {name === "peso" ? <path d="M5 3h5.2a2.4 2.4 0 0 1 0 4.8H5M5 3v10M3.5 6.2h7M3.5 8.2h7" /> : null}
    </svg>
  );
}
