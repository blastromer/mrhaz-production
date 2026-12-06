/** Local-calendar Fridays for the month of `YYYY-MM-DD`. */
export function fridaysInMonth(isoDate: string): string[] {
  if (!/^\d{4}-\d{2}-\d{2}$/.test(isoDate)) return [];
  const [year, month] = isoDate.split("-").map(Number);
  const fridays: string[] = [];
  const cursor = new Date(year, month - 1, 1);
  while (cursor.getMonth() === month - 1) {
    if (cursor.getDay() === 5) {
      const y = cursor.getFullYear();
      const m = String(cursor.getMonth() + 1).padStart(2, "0");
      const d = String(cursor.getDate()).padStart(2, "0");
      fridays.push(`${y}-${m}-${d}`);
    }
    cursor.setDate(cursor.getDate() + 1);
  }
  return fridays;
}
