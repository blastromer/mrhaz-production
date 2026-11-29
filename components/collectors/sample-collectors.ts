export type CollectorStatus = "Active" | "On Leave" | "Inactive";

export type CollectorRecord = {
  id: string;
  collectorNo: string;
  fullName: string;
  mobile: string;
  email: string;
  area: string;
  assignedAccounts: number;
  activeLoans: number;
  collectedToday: number;
  status: CollectorStatus;
  avatarColor: string;
};

/** Current field collectors (2). */
export const SAMPLE_COLLECTORS: CollectorRecord[] = [
  {
    id: "col-1",
    collectorNo: "COL-0001",
    fullName: "Ana Reyes",
    mobile: "0917 555 0101",
    email: "ana.reyes@mrhaz.local",
    area: "Cadiz North",
    assignedAccounts: 38,
    activeLoans: 22,
    collectedToday: 8750,
    status: "Active",
    avatarColor: "#0A7A3B",
  },
  {
    id: "col-2",
    collectorNo: "COL-0002",
    fullName: "Ben Santos",
    mobile: "0918 555 0202",
    email: "ben.santos@mrhaz.local",
    area: "Cadiz South",
    assignedAccounts: 32,
    activeLoans: 18,
    collectedToday: 6200,
    status: "Active",
    avatarColor: "#7C3AED",
  },
];

export function collectorInitials(name: string) {
  return name
    .split(/\s+/)
    .slice(0, 2)
    .map((part) => part[0]?.toUpperCase() ?? "")
    .join("");
}

export function summarizeCollectors(collectors: CollectorRecord[]) {
  return {
    total: collectors.length,
    active: collectors.filter((c) => c.status === "Active").length,
    onLeave: collectors.filter((c) => c.status === "On Leave").length,
    assignedAccounts: collectors.reduce((sum, c) => sum + c.assignedAccounts, 0),
    collectedToday: collectors.reduce((sum, c) => sum + c.collectedToday, 0),
  };
}

export const COLLECTOR_NAMES = SAMPLE_COLLECTORS.map((c) => c.fullName);
