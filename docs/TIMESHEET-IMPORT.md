# Importing the ESP time sheet (October & November 2026)

The October and November 2026 time sheet ("ESP Time sheet – task-wise summary") is added to FixFlow as **completed tasks** with their real time logs and work history.

## What gets added

| | |
| --- | --- |
| Client | **ESP Group** (an existing client named "ESP…" is reused) |
| Projects | *October 2026 – Bookkeeping cleanup & intercompany reconciliation* (140 tasks, 450h 00m) and *November 2026 – Financial statements & QBO finalisation* (44 tasks, 308h 13m) |
| Tasks | 184 completed tasks: one per person, per topic, per work day. Each shows the work date, entities involved (PBDC, GS, Negrin, Devonish, RSS, ESP Medicinal…), the day's team summary, and that person's own part of it as final notes |
| Time logs | 202 sessions with the exact start and end times from the sheet (Pakistan time), 758h 13m in total |
| Work history | Assigned → started / paused / resumed → completed, dated when the work happened. No notifications are sent |
| Reference | Every task's notes carry a reference such as `ESP-TS-20261001-AC-01` (date, initials, number) |

Tasks are assigned to Ayesha Chen, Syed Huzaifa Sultan and Talha Ahmed (matched by full name). Anyone without an account is created as an **Accounts Executive** with a random password: under **Users**, set their real email, role, team and a password.

"Assigned by" is the first admin account, or the account in `IMPORT_CREATOR_EMAIL` if you set that variable.

Five November rows shared a placeholder 08:00 start with another session of the same person; they keep their duration but now follow on from that session, since one person runs one timer at a time.

## How it runs

**On Vercel:** nothing to do. The next deploy runs the import after the database update (build log: `Imported 184 completed tasks…`). Later deploys see that it was already imported and skip it, so tasks you delete stay deleted. If the import fails, the app still deploys and the log says why.

**From your PC** (uses `DATABASE_URL` in `server/.env`):

```bash
npm run import:timesheet -w server -- --dry-run   # show what would be added
npm run import:timesheet -w server                # import
npm run import:timesheet -w server -- --remove    # take the imported tasks out again
```

## Rebuilding the data from the sheet

`scripts/timesheet-to-json.py` turns the Excel sheet into `server/prisma/data/esp-timesheet-oct-nov-2026.json`:

```bash
python scripts/timesheet-to-json.py "ESP Time sheet.xlsx" server/prisma/data/esp-timesheet-oct-nov-2026.json
```
