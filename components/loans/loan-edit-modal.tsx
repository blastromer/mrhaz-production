"use client";

import { LoanEditPanel } from "@/components/loans/loan-edit-panel";

type Props = {
  loanId: string;
  onClose: () => void;
};

export function LoanEditModal({ loanId, onClose }: Props) {
  return <LoanEditPanel loanId={loanId} variant="modal" onClose={onClose} />;
}
