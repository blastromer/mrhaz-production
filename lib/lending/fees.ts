/** Flat processing fee deducted on every new account and renewal release. */
export const PROCESSING_FEE = 350;

/** Collector commission per new account or renewal release. */
export const COMMISSION_PER_RELEASE = 50;

export function processingFeeForLoan(incomeAmount = Number.POSITIVE_INFINITY) {
  const income = Number(incomeAmount);
  if (!Number.isFinite(income) || income <= 0) return 0;
  return Math.min(PROCESSING_FEE, Math.round(income * 100) / 100);
}

export function interestFromIncome(incomeAmount: number, fee = PROCESSING_FEE) {
  const income = Math.max(0, Number(incomeAmount) || 0);
  const appliedFee = processingFeeForLoan(Math.min(fee, income));
  return Math.max(0, Math.round((income - appliedFee) * 100) / 100);
}

/** Cash handed to borrower after processing-fee deduction. */
export function netCashRelease(principal: number, fee = PROCESSING_FEE) {
  const amount = Math.max(0, Number(principal) || 0);
  return Math.max(0, Math.round((amount - Math.min(fee, amount)) * 100) / 100);
}

export function parseProcessingFeeFromNotes(notes: string | null | undefined) {
  const match = /fee\s*=\s*(\d+(?:\.\d+)?)/i.exec(String(notes ?? ""));
  if (!match) return null;
  const fee = Number(match[1]);
  return Number.isFinite(fee) && fee >= 0 ? fee : null;
}

/** Prefer recorded note fee; otherwise apply the standard ₱350 rule. */
export function resolveProcessingFee(
  notes: string | null | undefined,
  incomeAmount: number,
) {
  const recorded = parseProcessingFeeFromNotes(notes);
  if (recorded != null) return processingFeeForLoan(Math.min(recorded, incomeAmount));
  return processingFeeForLoan(incomeAmount);
}

export function withProcessingFeeNote(
  notes: string | null | undefined,
  fee = PROCESSING_FEE,
) {
  const base = String(notes ?? "").trim();
  const tag = `fee=${fee.toFixed(1)}`;
  if (/fee\s*=\s*\d+(?:\.\d+)?/i.test(base)) {
    return base.replace(/fee\s*=\s*\d+(?:\.\d+)?/i, tag);
  }
  return base ? `${base}; ${tag}` : tag;
}
