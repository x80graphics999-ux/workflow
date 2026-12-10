"""Turns the ESP Oct/Nov 2026 timesheet workbook into FixFlow task records (JSON).

One task = one employee's work on one topic on one work day. Each timesheet row becomes a time-log session.
Times are local Asia/Karachi (UTC+05:00), the app's time zone.
Usage: python3 -I build_timesheet_json.py <timesheet.xlsx> <out.json>
"""
import collections
import datetime as dt
import json
import re
import sys

import openpyxl

TZ = "+05:00"
SOURCE = "ESP Time sheet – task-wise summary (Oct-26 & Nov-26)"

PEOPLE = {
    "Ayesha Chen": ("Ayesha", "AC"),
    "Syed Huzaifa Sultan": ("Huzaifa", "HS"),
    "Talha Ahmed": ("Talha", "TA"),
}

PROJECTS = {
    "Oct": "October 2026 – Bookkeeping cleanup & intercompany reconciliation",
    "Nov": "November 2026 – Financial statements & QBO finalisation",
}

# Clean, consistent task titles for the November topics (October topics are already work categories).
NOV_TITLES = {
    "Finalising Draft financials for GS": "Draft financials finalisation – Gobblin Sales (GS)",
    "PBDC bank and card balances, expense categorization and intercompany reconciliation":
        "PBDC – bank & card balances, expense categorisation and intercompany reconciliation",
    "PBDC bank and card transactions and intercompany review": "PBDC – bank & card transactions and intercompany review",
    "PBDC bank clearing, LOC and loan schedules, and financial statement preparation":
        "PBDC – bank clearing, LOC & loan schedules and financial statement preparation",
    "PBDC LOC schedules and intercompany review, ESP Med and RSS categorization":
        "PBDC LOC schedules & intercompany review; ESP Med and RSS categorisation",
    "RSS transaction review and PBDC finalization": "RSS transaction review and PBDC finalisation",
    "Finalising Draft financials for PBDC": "Draft financials finalisation – PBDC",
    "RSS and ESP Med bank categorization, PBDC, GS, Negrin and Devonish draft financials":
        "RSS & ESP Med bank categorisation; draft financials for PBDC, GS, Negrin and Devonish",
    "ESP Medicinal transaction categorization and ESP Worldwide financials":
        "ESP Medicinal transaction categorisation and ESP Worldwide financials",
    "ESP Med transactions and draft financials, RSS transaction categorization":
        "ESP Med transactions & draft financials; RSS transaction categorisation",
    "ESP Medicinal financials, group financial and bank review, and RSS reclassifications":
        "ESP Medicinal financials, group financial & bank review and RSS reclassifications",
    "RSS, EyeSpot and 2 Spot transaction finalization": "RSS, EyeSpot & 2 Spot – transaction finalisation",
    "Preparing Financials for RSS": "Financial statement preparation – RSS",
    "RSS transactions and financial records": "RSS – transactions and financial records",
    "RSS, EyeSpot and 2 Spot financials": "RSS, EyeSpot & 2 Spot – financial statements",
    "Financial statement finalization for all entities": "Financial statement finalisation – all entities",
    "Adjusting financial statements according to client comments": "Financial statement adjustments per client comments",
    "QBO journal entry posting": "QuickBooks Online (QBO) journal entry posting",
    "Build Excel Template": "Excel reporting template build",
    "QBO finalization": "QuickBooks Online (QBO) finalisation",
    "QBO and QBD journal entry posting": "QBO & QBD journal entry posting",
}

ENTITIES = [
    ("PBDC", r"\bPBDC\b"),
    ("Gobblin Sales (GS)", r"\bGS\b|Gobblin"),
    ("Negrin Digital", r"Negrin"),
    ("Devonish", r"Devonish"),
    ("Refinement", r"\bRefinement\b"),
    ("RSS", r"\bRSS\b"),
    ("ESP Medicinal", r"ESP Med"),
    ("ESP Worldwide", r"ESP Worldwide"),
    ("EyeSpot", r"EyeSpot|I Spot"),
    ("2 Spot", r"\b2 Spot\b"),
]

LABEL = re.compile(r"((?:Ayesha|Huzaifa|Talha)(?:\s*(?:,|&)\s*(?:Ayesha|Huzaifa|Talha))*)\s*:")


def entities(text):
    if re.search(r"all entities", text, re.I):
        return ["All entities"]
    return [name for name, pat in ENTITIES if re.search(pat, text)]


def personal_part(summary, first):
    """The parts of a daily team summary labelled with this person's first name."""
    marks = list(LABEL.finditer(summary))
    parts = []
    for i, m in enumerate(marks):
        if first in m.group(1):
            end = marks[i + 1].start() if i + 1 < len(marks) else len(summary)
            parts.append(summary[m.end():end].strip().rstrip(";").strip())
    return " ".join(parts)


def fmt_dur(seconds):
    return f"{seconds // 3600}h {(seconds % 3600) // 60:02d}m"


def at(date_value, time_value):
    return dt.datetime.combine(date_value.date(), time_value)


def main(src, out):
    wb = openpyxl.load_workbook(src, data_only=True)
    rows = []
    for ws in wb:
        month = ws.title[:3]
        header = [c.value for c in ws[1]]
        for values in ws.iter_rows(min_row=2, values_only=True):
            if all(v is None for v in values):
                continue
            r = dict(zip(header, values))
            start, end = at(r["Start Date"], r["Start Time"]), at(r["End Date"], r["End Time"])
            hours = float(r["Hours (decimal)"])
            assert abs((end - start).total_seconds() / 3600 - hours) < 0.02, r
            rows.append({
                "month": month,
                "workDate": r["Date"].date(),
                "employee": r["Employee"].strip(),
                "topic": r["Topic"].strip(),
                "summary": (r.get("Task Completed") or "").strip(),
                "start": start,
                "seconds": round(hours * 3600 / 60) * 60,  # whole minutes, as in the Duration column
            })

    # A person can't run two timers at once: sessions that start before the previous one ended
    # (five November rows share a placeholder 08:00 start) keep their duration but follow on from it.
    adjusted = 0
    by_person = collections.defaultdict(list)
    for r in rows:
        by_person[r["employee"]].append(r)
    for sessions in by_person.values():
        sessions.sort(key=lambda r: (r["start"], -r["seconds"]))
        prev_end = None
        for r in sessions:
            if prev_end and r["start"] < prev_end:
                r["start"] = prev_end
                adjusted += 1
            r["end"] = r["start"] + dt.timedelta(seconds=r["seconds"])
            prev_end = r["end"]

    groups = collections.OrderedDict()
    for r in sorted(rows, key=lambda r: (r["workDate"], r["employee"], r["start"])):
        groups.setdefault((r["month"], r["workDate"], r["employee"], r["topic"]), []).append(r)

    tasks = []
    seq = collections.Counter()
    for (month, day, employee, topic), sessions in groups.items():
        first, initials = PEOPLE[employee]
        seq[(day, initials)] += 1
        ref = f"ESP-TS-{day:%Y%m%d}-{initials}-{seq[(day, initials)]:02d}"
        title = NOV_TITLES.get(topic, topic)
        summary = sessions[0]["summary"]
        total = sum(s["seconds"] for s in sessions)
        mine = personal_part(summary, first) if summary else ""
        ents = entities(" ".join([topic, summary]))

        lines = [
            "Client engagement: ESP Group – multi-entity bookkeeping & financial statements",
            f"Work date: {day:%A}, {day.day} {day:%B %Y}",
        ]
        if ents:
            lines.append(f"Entities: {', '.join(ents)}")
        if month == "Oct":
            lines.append(f"Work category: {topic}")
        if summary:
            lines += ["", "Team summary for the day:", summary]
        description = "\n".join(lines)

        logged = f"{len(sessions)} session{'s' if len(sessions) > 1 else ''}, {fmt_dur(total)} logged."
        if mine:
            final = f"{mine[0].upper()}{mine[1:]}\n\n{logged}"
        else:
            final = f"Completed for the day: {logged}"

        tasks.append({
            "ref": ref,
            "month": month,
            "project": PROJECTS[month],
            "workDate": day.isoformat(),
            "assignee": employee,
            "title": title,
            "description": description,
            "notes": f"Timesheet ref: {ref}\nSource: {SOURCE}, {ws_name(month)} sheet",
            "finalNotes": final,
            "sessions": [
                {"start": s["start"].isoformat() + TZ, "end": s["end"].isoformat() + TZ, "seconds": s["seconds"]}
                for s in sessions
            ],
        })

    data = {
        "source": SOURCE,
        "timeZone": "Asia/Karachi",
        "client": {
            "name": "ESP Group",
            "description": "Multi-entity bookkeeping, intercompany reconciliation and financial statements. "
                           "Entities: PBDC, Gobblin Sales (GS), Negrin Digital, Devonish, Refinement, RSS, "
                           "ESP Medicinal, ESP Worldwide, EyeSpot, 2 Spot.",
        },
        "projects": [
            {"key": "Oct", "name": PROJECTS["Oct"],
             "description": "Cash activity ledgers, bank statement conversion, transaction categorisation, missing-transaction "
                            "identification, intercompany (due-to/due-from) reconciliation and draft financials. Period: 1–31 Oct 2026."},
            {"key": "Nov", "name": PROJECTS["Nov"],
             "description": "Draft and final financial statements per entity, LOC and loan schedules, client-comment adjustments, "
                            "Excel reporting template, and QBO/QBD journal entry posting. Period: 1–25 Nov 2026."},
        ],
        "people": [{"name": n, "firstName": f} for n, (f, _) in PEOPLE.items()],
        "tasks": tasks,
    }
    with open(out, "w") as fh:
        json.dump(data, fh, indent=2, ensure_ascii=False)

    secs = sum(s["seconds"] for t in tasks for s in t["sessions"])
    print(f"{len(rows)} time entries -> {len(tasks)} tasks, {secs / 3600:.2f} h; {adjusted} overlapping sessions moved")
    for m in ("Oct", "Nov"):
        ts = [t for t in tasks if t["month"] == m]
        print(m, len(ts), "tasks", round(sum(s["seconds"] for t in ts for s in t["sessions"]) / 3600, 2), "h")


def ws_name(month):
    return {"Oct": "Oct-26 Time Periods", "Nov": "Nov-26 Time Periods"}[month]


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
