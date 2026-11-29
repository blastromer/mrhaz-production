"""
Parse collector Excel workbook and generate a Supabase seed SQL migration
for Jenny Pasikaran + her borrowers / loan cycles / weekly payments.

Excel layout (per borrower sheet):
  Box/cycle columns: A-C (cycle 1), E-G (cycle 2), I-J (cycle 3)
  Principal may be on row 1 or row 2.
  Weekly dues + dates fill ~12 weeks under each box.
"""

from __future__ import annotations

import re
import uuid
from datetime import date, datetime
from pathlib import Path

from openpyxl import load_workbook

XLSX_PATH = Path(r"C:\Users\HP Victus\Downloads\MR HAZ LENDING 11.28.26.xlsx")
OUT_PATH = Path(
    r"C:\Users\HP Victus\Desktop\MY PROJECT NEXTJS\MRHAZ\supabase\migrations\202603280006_reseed_jenny_cycles.sql"
)

COLLECTOR_ID = str(uuid.uuid5(uuid.NAMESPACE_URL, "mrhaz:collector:jenny-pasikaran"))


def sql_str(value: object | None) -> str:
    if value is None:
        return "null"
    text = str(value).replace("'", "''")
    return f"'{text}'"


def sql_num(value: object | None) -> str:
    if value is None:
        return "null"
    return f"{float(value):.2f}"


def sql_date(value: object | None) -> str:
    if value is None:
        return "null"
    if isinstance(value, datetime):
        return f"'{value.date().isoformat()}'"
    if isinstance(value, date):
        return f"'{value.isoformat()}'"
    return "null"


def looks_like_phone(value: object | None) -> bool:
    if value is None:
        return False
    if isinstance(value, (int, float)):
        digits = str(int(value))
        return len(digits) >= 10
    digits = re.sub(r"\D", "", str(value))
    return len(digits) >= 10


def normalize_phone(value: object | None) -> str | None:
    if not looks_like_phone(value):
        return None
    if isinstance(value, (int, float)):
        digits = str(int(value))
    else:
        digits = re.sub(r"\D", "", str(value))
    if len(digits) == 10:
        digits = "0" + digits
    if len(digits) == 11 and digits.startswith("9"):
        digits = "0" + digits
    if len(digits) == 12 and digits.startswith("63"):
        digits = "0" + digits[2:]
    if len(digits) >= 11:
        return f"{digits[:4]} {digits[4:7]} {digits[7:11]}"
    return digits


def parse_name(sheet_name: str) -> tuple[str, str | None, str, str]:
    raw = sheet_name.strip().rstrip(",")
    if "," in raw:
        last, rest = [p.strip() for p in raw.split(",", 1)]
        parts = [p for p in rest.split() if p]
        first = parts[0] if parts else None
        middle = " ".join(parts[1:]) if len(parts) > 1 else None
        full = " ".join([p for p in [first, middle, last] if p])
        return first or last, middle, last, full
    parts = raw.split()
    if len(parts) == 1:
        return parts[0], None, parts[0], parts[0]
    first = parts[0]
    last = parts[-1]
    middle = " ".join(parts[1:-1]) or None
    full = " ".join(parts)
    return first, middle, last, full


def col_letter_index(letter: str) -> int:
    return ord(letter.upper()) - 64


def read_footer_metrics(ws, principal_col: int, amount_col: int):
    """Read total / income / fee / cycle total from ledger footer labels."""
    total = None
    income = None
    fee = None
    cycle_total = None

    for r in range(1, min(ws.max_row, 25) + 1):
        label = ws.cell(r, principal_col + 3).value  # usually column D/H near 'total'
        # Also check nearby label columns
        labels = [
            ws.cell(r, principal_col + 3).value,
            ws.cell(r, amount_col + 2).value,
            ws.cell(r, 4).value,
            ws.cell(r, 8).value,
        ]
        label_text = " ".join(str(v).lower() for v in labels if v is not None)

        amount_cell = ws.cell(r, amount_col).value
        principal_cell = ws.cell(r, principal_col).value

        if "total" in label_text and isinstance(amount_cell, (int, float)):
            total = float(amount_cell)
        if "income" in label_text and isinstance(principal_cell, (int, float)):
            income = float(principal_cell)
        if "3 mos" in label_text or "3 mos." in label_text:
            if isinstance(principal_cell, (int, float)):
                cycle_total = float(principal_cell)

        # Fee row is often a small amount under income in principal column
        if isinstance(principal_cell, (int, float)) and 0 < float(principal_cell) <= 2000:
            # Heuristic: fee-like values appear near income/footer.
            if r >= 15:
                if fee is None or float(principal_cell) < fee:
                    # Prefer values like 350/550 after income row
                    if income is not None:
                        fee = float(principal_cell)

    return total, income, fee, cycle_total


def parse_cycle(
    ws,
    principal_col: int,
    amount_col: int,
    date_col: int | None,
    cycle_no: int,
):
    phone = None
    principal = None
    fee_amount = None

    # Principal can sit on row 1 or row 2 depending on sheet template.
    for row in (1, 2):
        raw = ws.cell(row, principal_col).value
        if looks_like_phone(raw):
            phone = normalize_phone(raw)
            continue
        if isinstance(raw, (int, float)) and float(raw) >= 1000:
            principal = float(raw)
            # Fee often on the next row of the same column (e.g. 350 / 550)
            nxt = ws.cell(row + 1, principal_col).value
            if isinstance(nxt, (int, float)) and 0 < float(nxt) < float(raw):
                fee_amount = float(nxt)
            break

    # Detect first payment row: first row in amount column with a positive weekly due.
    payment_start = None
    for row in range(2, 16):
        amount = ws.cell(row, amount_col).value
        if isinstance(amount, (int, float)) and float(amount) > 0:
            payment_start = row
            break

    payments = []
    weekly_dues = []
    if payment_start is not None:
        for week in range(1, 13):
            row = payment_start + week - 1
            amount = ws.cell(row, amount_col).value
            paid_on_raw = ws.cell(row, date_col).value if date_col else None
            paid_on = paid_on_raw if isinstance(paid_on_raw, (datetime, date)) else None

            if isinstance(amount, (int, float)) and float(amount) > 0:
                weekly_dues.append(float(amount))
                # A week counts as paid only when a collection date exists.
                # Amount-only rows are schedule placeholders (common on renewals).
                if date_col is None or paid_on is not None:
                    payments.append(
                        {
                            "week_no": week,
                            "amount": float(amount),
                            "paid_on": paid_on,
                        }
                    )

    footer_total, footer_income, footer_fee, footer_cycle_total = read_footer_metrics(
        ws, principal_col, amount_col
    )
    if fee_amount is None and footer_fee is not None:
        fee_amount = footer_fee

    if principal is None and not payments:
        return None, phone

    weekly_due = max(set(weekly_dues), key=weekly_dues.count) if weekly_dues else None

    if principal is None:
        if weekly_due == 550:
            principal = 5000.0
        elif weekly_due == 1100:
            principal = 10000.0
        elif weekly_due is not None:
            principal = round(weekly_due * 12 * 0.76, -2)
        else:
            principal = 0.0

    paid_total = sum(p["amount"] for p in payments)
    total_payable = footer_total if footer_total is not None else (
        (weekly_due * 12) if weekly_due else paid_total
    )
    income_amount = footer_income if footer_income is not None else (
        max(total_payable - principal, 0) if principal else None
    )
    outstanding = max(total_payable - paid_total, 0)

    paid_dates = [p["paid_on"] for p in payments if p["paid_on"]]
    release_date = min(paid_dates) if paid_dates else None
    due_date = max(paid_dates) if paid_dates else None

    # Completed when all 12 weeks paid (or outstanding cleared).
    if outstanding <= 0.009 and len(payments) >= 12:
        status = "completed"
    elif outstanding <= 0.009 and payments:
        status = "completed"
    elif len(payments) < 12 and outstanding > 0:
        status = "active"
    else:
        status = "active"

    loan = {
        "cycle_no": cycle_no,
        "principal": principal or 0.0,
        "weekly_due": weekly_due,
        "fee_amount": fee_amount,
        "term_weeks": 12,
        "term_months": 3,
        "release_date": release_date,
        "due_date": due_date,
        "outstanding": outstanding,
        "total_payable": total_payable,
        "income_amount": income_amount,
        "cycle_total": footer_cycle_total,
        "status": status,
        "payments": payments,
    }
    return loan, phone


def main() -> None:
    wb = load_workbook(XLSX_PATH, data_only=True)
    borrower_sheets = [n for n in wb.sheetnames if n != "Summarry of Accounts"]

    lines: list[str] = []
    lines.append("-- Reseed Jenny Pasikaran portfolio with corrected Excel cycle parsing")
    lines.append("-- Cycle boxes: first box = original 3-month account, later boxes = renewals")
    lines.append("begin;")
    lines.append("")
    lines.append(
        f"""-- Clear previous Jenny seed rows
delete from public.loan_payments
where loan_id in (
  select id from public.loans where collector_id = '{COLLECTOR_ID}'
);

delete from public.loans where collector_id = '{COLLECTOR_ID}';
delete from public.borrowers where collector_id = '{COLLECTOR_ID}';

insert into public.collectors (
  id, collector_no, first_name, last_name, full_name, area, is_active, notes
) values (
  '{COLLECTOR_ID}',
  'COL-0001',
  'Jenny',
  'Pasikaran',
  'Jenny Pasikaran',
  'Cadiz City',
  true,
  'Reseeded from Excel portfolio dated 11.28.26 (cycle boxes)'
)
on conflict (collector_no) do update set
  full_name = excluded.full_name,
  first_name = excluded.first_name,
  last_name = excluded.last_name,
  area = excluded.area,
  notes = excluded.notes,
  is_active = true;
"""
    )

    loan_seq = 0
    borrower_count = 0
    payment_count = 0

    for index, sheet_name in enumerate(borrower_sheets, start=1):
        ws = wb[sheet_name]
        first, middle, last, full = parse_name(sheet_name)
        account_no = f"BR-{index:04d}"
        borrower_id = str(uuid.uuid5(uuid.NAMESPACE_URL, f"mrhaz:borrower:{account_no}:{full}"))

        cycles = [
            parse_cycle(ws, principal_col=1, amount_col=2, date_col=3, cycle_no=1),
            parse_cycle(ws, principal_col=5, amount_col=6, date_col=7, cycle_no=2),
            parse_cycle(ws, principal_col=9, amount_col=10, date_col=None, cycle_no=3),
        ]

        phones = []
        loans = []
        for loan, phone in cycles:
            if phone:
                phones.append(phone)
            if loan and (loan["principal"] > 0 or loan["payments"]):
                loans.append(loan)

        # Mark latest non-empty cycle; completed earlier cycles stay completed.
        if loans:
            latest = max(loans, key=lambda item: item["cycle_no"])
            for loan in loans:
                if loan["cycle_no"] < latest["cycle_no"] and loan["status"] != "completed":
                    # Prior cycle usually finished before renewal starts.
                    if len(loan["payments"]) >= 12 or loan["outstanding"] <= 0.009:
                        loan["status"] = "completed"

        phone = phones[0] if phones else None
        status = "active"
        if loans and all(l["status"] == "completed" for l in loans):
            status = "inactive"
        elif any(l["status"] == "overdue" for l in loans):
            status = "overdue"

        borrower_count += 1
        lines.append(
            f"""insert into public.borrowers (
  id, account_no, first_name, middle_name, last_name, full_name, phone,
  collector_id, status, source_sheet, area
) values (
  '{borrower_id}',
  {sql_str(account_no)},
  {sql_str(first)},
  {sql_str(middle)},
  {sql_str(last)},
  {sql_str(full)},
  {sql_str(phone)},
  '{COLLECTOR_ID}',
  {sql_str(status)},
  {sql_str(sheet_name.strip())},
  'Cadiz City'
)
on conflict (account_no) do update set
  full_name = excluded.full_name,
  phone = coalesce(excluded.phone, public.borrowers.phone),
  collector_id = excluded.collector_id,
  status = excluded.status,
  source_sheet = excluded.source_sheet;
"""
        )

        for loan in loans:
            loan_seq += 1
            loan_no = f"LN-{loan_seq:04d}"
            loan_id = str(uuid.uuid5(uuid.NAMESPACE_URL, f"mrhaz:loan:v2:{loan_no}:{borrower_id}"))
            notes_parts = [f"Excel cycle box {loan['cycle_no']}"]
            if loan.get("fee_amount"):
                notes_parts.append(f"fee={loan['fee_amount']}")
            if loan.get("cycle_total"):
                notes_parts.append(f"cycle_total={loan['cycle_total']}")
            notes = "; ".join(notes_parts)

            lines.append(
                f"""insert into public.loans (
  id, loan_no, borrower_id, collector_id, cycle_no, principal, weekly_due,
  term_weeks, term_months, release_date, due_date, outstanding, total_payable,
  income_amount, status, notes
) values (
  '{loan_id}',
  {sql_str(loan_no)},
  '{borrower_id}',
  '{COLLECTOR_ID}',
  {loan['cycle_no']},
  {sql_num(loan['principal'])},
  {sql_num(loan['weekly_due'])},
  {loan['term_weeks']},
  {loan['term_months']},
  {sql_date(loan['release_date'])},
  {sql_date(loan['due_date'])},
  {sql_num(loan['outstanding'])},
  {sql_num(loan['total_payable'])},
  {sql_num(loan['income_amount'])},
  {sql_str(loan['status'])},
  {sql_str(notes)}
)
on conflict (loan_no) do update set
  principal = excluded.principal,
  weekly_due = excluded.weekly_due,
  outstanding = excluded.outstanding,
  total_payable = excluded.total_payable,
  income_amount = excluded.income_amount,
  status = excluded.status,
  release_date = excluded.release_date,
  due_date = excluded.due_date,
  notes = excluded.notes;
"""
            )

            for payment in loan["payments"]:
                payment_count += 1
                lines.append(
                    f"""insert into public.loan_payments (loan_id, week_no, amount, paid_on)
values (
  '{loan_id}',
  {payment['week_no']},
  {sql_num(payment['amount'])},
  {sql_date(payment['paid_on'])}
)
on conflict (loan_id, week_no) do update set
  amount = excluded.amount,
  paid_on = excluded.paid_on;
"""
                )

    lines.append("")
    lines.append(
        f"-- Seed summary: borrowers={borrower_count}, cycles={loan_seq}, payments={payment_count}"
    )
    lines.append("commit;")
    OUT_PATH.write_text("\n".join(lines), encoding="utf-8")
    print(f"Wrote {OUT_PATH}")
    print(f"borrowers={borrower_count} cycles={loan_seq} payments={payment_count}")
    print(f"collector_id={COLLECTOR_ID}")


if __name__ == "__main__":
    main()
