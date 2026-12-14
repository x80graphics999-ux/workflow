-- FixFlow: import ESP time sheets as completed past work.
--   ClickUp time entries - ESP Worldwide LLC (Jul-26): 27 tasks, 93h 1m
--   ClickUp time entries - ESP Worldwide LLC (Aug-26): 27 tasks, 102h 9m
--   ClickUp time entries - ESP Worldwide LLC (Sep-26): 50 tasks, 251h 3m
--   ESP Time sheet – task-wise summary (Oct-26 & Nov-26): 184 tasks, 758h 13m
-- Paste this whole file into Neon -> SQL Editor and press Run. Parts already imported are skipped.

-- ===== ClickUp time entries - ESP Worldwide LLC (Jul-26): 27 tasks, 93h 1m =====
DO $import$
DECLARE
  admin_id text; admin_name text; admin_domain text; client_id text; gen text; n int; log_ids text[];
  p0 text; p0_name text; p0_team text;
  p1 text; p1_name text; p1_team text;
  p2 text; p2_name text; p2_team text;
  p3 text; p3_name text; p3_team text;
  pr0 text;
BEGIN
  IF EXISTS (SELECT 1 FROM "Activity" WHERE action = 'timesheet.imported' AND message LIKE '%ClickUp time entries - ESP Worldwide LLC (Jul-26)%') THEN
    RAISE NOTICE 'ClickUp time entries - ESP Worldwide LLC (Jul-26): already imported, skipped.'; RETURN;
  END IF;
  SELECT id, name, split_part(email, '@', 2) INTO admin_id, admin_name, admin_domain FROM "User"
    WHERE role = 'ADMIN' AND active ORDER BY "createdAt" LIMIT 1;
  IF admin_id IS NULL THEN RAISE EXCEPTION 'No active admin account found'; END IF;
  SELECT id INTO gen FROM "Channel" WHERE name = 'general' AND kind = 'PUBLIC' LIMIT 1;

  -- People: exact full name, otherwise the only account whose name contains the first name; else a new account.
  SELECT id INTO p0 FROM "User" WHERE lower(name) = lower('Talha Ahmed') ORDER BY "createdAt" LIMIT 1;
  IF p0 IS NULL THEN
    SELECT count(*), min(id) INTO n, p0 FROM "User" WHERE name ILIKE '%Talha%';
    IF n <> 1 THEN p0 := NULL; END IF;
  END IF;
  IF p0 IS NULL THEN
    p0 := 'cf997ced1af3eabbd06a2e948';
    INSERT INTO "User" (id, name, email, "passwordHash", role, active, "createdAt")
      VALUES (p0, 'Talha Ahmed', 'talha.ahmed@' || admin_domain, '$2b$10$34hlt9haD/NRBW9U8pZwAuw50ELlpJgJ/WBIQp9ojunkgWh.Inxrq', 'ACCOUNTS_EXECUTIVE', true, now());
    IF gen IS NOT NULL THEN INSERT INTO "ChannelMember" ("channelId", "userId") VALUES (gen, p0) ON CONFLICT DO NOTHING; END IF;
    INSERT INTO "Activity" (id, action, message, "actorId", "createdAt")
      VALUES ('cced91120203ea11b15cb32a8', 'user.created', admin_name || ' created accounts executive Talha Ahmed (time-sheet import)', admin_id, now())
      ON CONFLICT (id) DO NOTHING;
    RAISE NOTICE 'Created account % for Talha Ahmed: set the real email and a password under Users', 'talha.ahmed@' || admin_domain;
  END IF;
  SELECT name, "teamId" INTO p0_name, p0_team FROM "User" WHERE id = p0;
  SELECT id INTO p1 FROM "User" WHERE lower(name) = lower('Syed Huzaifa Sultan') ORDER BY "createdAt" LIMIT 1;
  IF p1 IS NULL THEN
    SELECT count(*), min(id) INTO n, p1 FROM "User" WHERE name ILIKE '%Huzaifa%';
    IF n <> 1 THEN p1 := NULL; END IF;
  END IF;
  IF p1 IS NULL THEN
    p1 := 'c82758889041ad479edc9c847';
    INSERT INTO "User" (id, name, email, "passwordHash", role, active, "createdAt")
      VALUES (p1, 'Syed Huzaifa Sultan', 'syed.huzaifa.sultan@' || admin_domain, '$2b$10$34hlt9haD/NRBW9U8pZwAuw50ELlpJgJ/WBIQp9ojunkgWh.Inxrq', 'ACCOUNTS_EXECUTIVE', true, now());
    IF gen IS NOT NULL THEN INSERT INTO "ChannelMember" ("channelId", "userId") VALUES (gen, p1) ON CONFLICT DO NOTHING; END IF;
    INSERT INTO "Activity" (id, action, message, "actorId", "createdAt")
      VALUES ('c72cbfbb8b6f1a8ed38502d68', 'user.created', admin_name || ' created accounts executive Syed Huzaifa Sultan (time-sheet import)', admin_id, now())
      ON CONFLICT (id) DO NOTHING;
    RAISE NOTICE 'Created account % for Syed Huzaifa Sultan: set the real email and a password under Users', 'syed.huzaifa.sultan@' || admin_domain;
  END IF;
  SELECT name, "teamId" INTO p1_name, p1_team FROM "User" WHERE id = p1;
  SELECT id INTO p2 FROM "User" WHERE lower(name) = lower('Saad Khan') ORDER BY "createdAt" LIMIT 1;
  IF p2 IS NULL THEN
    SELECT count(*), min(id) INTO n, p2 FROM "User" WHERE name ILIKE '%Saad%';
    IF n <> 1 THEN p2 := NULL; END IF;
  END IF;
  IF p2 IS NULL THEN
    p2 := 'c50672823db0c4ef3ab610fe2';
    INSERT INTO "User" (id, name, email, "passwordHash", role, active, "createdAt")
      VALUES (p2, 'Saad Khan', 'saad.khan@' || admin_domain, '$2b$10$34hlt9haD/NRBW9U8pZwAuw50ELlpJgJ/WBIQp9ojunkgWh.Inxrq', 'ACCOUNTS_EXECUTIVE', true, now());
    IF gen IS NOT NULL THEN INSERT INTO "ChannelMember" ("channelId", "userId") VALUES (gen, p2) ON CONFLICT DO NOTHING; END IF;
    INSERT INTO "Activity" (id, action, message, "actorId", "createdAt")
      VALUES ('cb1daac72eb10d8877c0d4a84', 'user.created', admin_name || ' created accounts executive Saad Khan (time-sheet import)', admin_id, now())
      ON CONFLICT (id) DO NOTHING;
    RAISE NOTICE 'Created account % for Saad Khan: set the real email and a password under Users', 'saad.khan@' || admin_domain;
  END IF;
  SELECT name, "teamId" INTO p2_name, p2_team FROM "User" WHERE id = p2;
  SELECT id INTO p3 FROM "User" WHERE lower(name) = lower('Muneeb Abbasi') ORDER BY "createdAt" LIMIT 1;
  IF p3 IS NULL THEN
    SELECT count(*), min(id) INTO n, p3 FROM "User" WHERE name ILIKE '%Muneeb%';
    IF n <> 1 THEN p3 := NULL; END IF;
  END IF;
  IF p3 IS NULL THEN
    p3 := 'c600ac04c21d0233d3a9faed5';
    INSERT INTO "User" (id, name, email, "passwordHash", role, active, "createdAt")
      VALUES (p3, 'Muneeb Abbasi', 'muneeb.abbasi@' || admin_domain, '$2b$10$34hlt9haD/NRBW9U8pZwAuw50ELlpJgJ/WBIQp9ojunkgWh.Inxrq', 'ACCOUNTS_EXECUTIVE', true, now());
    IF gen IS NOT NULL THEN INSERT INTO "ChannelMember" ("channelId", "userId") VALUES (gen, p3) ON CONFLICT DO NOTHING; END IF;
    INSERT INTO "Activity" (id, action, message, "actorId", "createdAt")
      VALUES ('c8e140230830c54d5186173a7', 'user.created', admin_name || ' created accounts executive Muneeb Abbasi (time-sheet import)', admin_id, now())
      ON CONFLICT (id) DO NOTHING;
    RAISE NOTICE 'Created account % for Muneeb Abbasi: set the real email and a password under Users', 'muneeb.abbasi@' || admin_domain;
  END IF;
  SELECT name, "teamId" INTO p3_name, p3_team FROM "User" WHERE id = p3;

  -- Client (an existing ESP client is reused) and projects
  SELECT id INTO client_id FROM "Client" WHERE lower(name) = lower('ESP Group') ORDER BY "createdAt" LIMIT 1;
  IF client_id IS NULL THEN SELECT id INTO client_id FROM "Client" WHERE name ~* '^esp\M' ORDER BY "createdAt" LIMIT 1; END IF;
  IF client_id IS NULL THEN
    client_id := 'c68637e15dc9ab47080df08e7';
    INSERT INTO "Client" (id, name, description, "createdAt") VALUES (client_id, 'ESP Group', 'Multi-entity bookkeeping, intercompany reconciliation and financial statements. Entities: PBDC, Gobblin Sales (GS), Negrin Digital, Devonish, Refinement, RSS, ESP Medicinal, ESP Worldwide, EyeSpot, 2 Spot.', now());
  END IF;
  SELECT id INTO pr0 FROM "Project" WHERE "clientId" = client_id AND name = 'July 2026 – Bank & credit card statement processing (ESP Worldwide LLC)' LIMIT 1;
  IF pr0 IS NULL THEN
    pr0 := 'c2eafefdf3e6d116c244d2ed1';
    INSERT INTO "Project" (id, name, description, "clientId", "managerId", "createdAt")
      VALUES (pr0, 'July 2026 – Bank & credit card statement processing (ESP Worldwide LLC)', 'ESP Worldwide LLC one-time project: processing staggered bank and credit card statements into clean Excel files, from annual summaries to monthly breakdowns. Period: 1–31 Jul 2026.', client_id, (SELECT "managerId" FROM "Client" WHERE id = client_id), now());
  END IF;

  INSERT INTO "Task" (id, title, description, notes, status, priority, "dueDate", "startedAt", "completedAt", "totalSeconds",
    "finalNotes", "dueReminderSent", "createdAt", "updatedAt", "creatorId", "assigneeId", "teamId", "clientId", "projectId") VALUES
    ('cd2faf6ba06b589140f277490', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Wednesday, 1 July 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260701-MA-01
Source: ClickUp time entries - ESP Worldwide LLC (Jul-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-07-01 18:59:00', '2026-07-01 14:17:59', '2026-07-01 18:50:52', 16297, 'Completed for the day: 2 time entries, 4h 31m logged.', true, '2026-07-01 14:12:59', '2026-07-01 18:50:52', admin_id, p3, p3_team, client_id, pr0),
    ('c44ba85487e7063f3bb7276eb', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Wednesday, 1 July 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260701-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Jul-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-07-01 18:59:00', '2026-06-30 19:39:44', '2026-07-01 18:40:59', 12851, 'Completed for the day: 9 time entries, 3h 34m logged.', true, '2026-06-30 19:34:44', '2026-07-01 18:40:59', admin_id, p1, p1_team, client_id, pr0),
    ('cef20750808ea2b260c1bf93d', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Wednesday, 1 July 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260701-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Jul-26), ClickUp task 86ey3z1cd
1 of the ClickUp entries had no task name; counted as statement processing.', 'COMPLETED', 'MEDIUM', '2026-07-01 18:59:00', '2026-07-01 14:10:59', '2026-07-01 18:45:10', 16451, 'Completed for the day: 1 time entry, 4h 34m logged.', true, '2026-07-01 14:05:59', '2026-07-01 18:45:10', admin_id, p0, p0_team, client_id, pr0),
    ('c0e617dfb137c8e86b506814e', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Thursday, 2 July 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260702-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Jul-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-07-02 18:59:00', '2026-07-01 19:24:26', '2026-07-02 19:14:27', 14656, 'Completed for the day: 14 time entries, 4h 04m logged.', true, '2026-07-01 19:19:26', '2026-07-02 19:14:27', admin_id, p1, p1_team, client_id, pr0),
    ('cbed9ffc0e2fa3eb362efd79c', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Friday, 3 July 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260703-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Jul-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-07-03 18:59:00', '2026-07-03 14:07:00', '2026-07-03 18:56:03', 10132, 'Completed for the day: 7 time entries, 2h 48m logged.', true, '2026-07-03 14:02:00', '2026-07-03 18:56:03', admin_id, p1, p1_team, client_id, pr0),
    ('cd7e300f1ed60f93c5fb1e048', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Saturday, 4 July 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260704-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Jul-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-07-04 18:59:00', '2026-07-03 19:47:20', '2026-07-03 19:54:51', 451, 'Completed for the day: 1 time entry, 0h 07m logged.', true, '2026-07-03 19:42:20', '2026-07-03 19:54:51', admin_id, p1, p1_team, client_id, pr0),
    ('c276dd420cf3395f2e47528fd', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Monday, 6 July 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260706-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Jul-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-07-06 18:59:00', '2026-07-06 14:05:00', '2026-07-06 19:00:23', 16317, 'Completed for the day: 4 time entries, 4h 31m logged.', true, '2026-07-06 14:00:00', '2026-07-06 19:00:23', admin_id, p1, p1_team, client_id, pr0),
    ('c13f4521000e8932ec80ea625', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Monday, 6 July 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260706-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Jul-26), ClickUp task 86ey3z1cd
1 of the ClickUp entries had no task name; counted as statement processing.', 'COMPLETED', 'MEDIUM', '2026-07-06 18:59:00', '2026-07-06 13:55:30', '2026-07-06 15:00:22', 3892, 'Completed for the day: 1 time entry, 1h 04m logged.', true, '2026-07-06 13:50:30', '2026-07-06 15:00:22', admin_id, p0, p0_team, client_id, pr0),
    ('cdc7584a7f2ceab912b8a1c70', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Thursday, 9 July 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260709-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Jul-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-07-09 18:59:00', '2026-07-08 19:46:58', '2026-07-09 19:00:33', 6522, 'Completed for the day: 6 time entries, 1h 48m logged.', true, '2026-07-08 19:41:58', '2026-07-09 19:00:33', admin_id, p1, p1_team, client_id, pr0),
    ('cbb3572317a96a49738f50693', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Thursday, 9 July 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260709-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Jul-26), ClickUp task 86ey3z1cd
1 of the ClickUp entries had no task name; counted as statement processing.', 'COMPLETED', 'MEDIUM', '2026-07-09 18:59:00', '2026-07-09 16:00:04', '2026-07-09 18:26:19', 8775, 'Completed for the day: 1 time entry, 2h 26m logged.', true, '2026-07-09 15:55:04', '2026-07-09 18:26:19', admin_id, p0, p0_team, client_id, pr0),
    ('cc5c46f94d570c18a1cf0bfe4', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Friday, 10 July 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260710-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Jul-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-07-10 18:59:00', '2026-07-09 19:43:24', '2026-07-10 19:03:36', 7714, 'Completed for the day: 4 time entries, 2h 08m logged.', true, '2026-07-09 19:38:24', '2026-07-10 19:03:36', admin_id, p1, p1_team, client_id, pr0),
    ('ce5eddfd2c3f9e91932a7d954', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Tuesday, 14 July 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260714-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Jul-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-07-14 18:59:00', '2026-07-13 19:30:00', '2026-07-14 18:50:00', 17700, 'Completed for the day: 4 time entries, 4h 55m logged.', true, '2026-07-13 19:25:00', '2026-07-14 18:50:00', admin_id, p0, p0_team, client_id, pr0),
    ('cef0a689c7ba5ae21451a6d30', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Wednesday, 15 July 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260715-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Jul-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-07-15 18:59:00', '2026-07-15 15:06:52', '2026-07-15 18:53:05', 8203, 'Completed for the day: 6 time entries, 2h 16m logged.', true, '2026-07-15 15:01:52', '2026-07-15 18:53:05', admin_id, p1, p1_team, client_id, pr0),
    ('ca78355db3e2d81bc41703e5a', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Wednesday, 15 July 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260715-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Jul-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-07-15 18:59:00', '2026-07-14 19:30:00', '2026-07-15 18:50:00', 24600, 'Completed for the day: 4 time entries, 6h 50m logged.', true, '2026-07-14 19:25:00', '2026-07-15 18:50:00', admin_id, p0, p0_team, client_id, pr0),
    ('c178a7beb1fba6c03fc7be816', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Thursday, 16 July 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260716-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Jul-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-07-16 18:59:00', '2026-07-15 19:29:21', '2026-07-16 15:30:38', 7071, 'Completed for the day: 4 time entries, 1h 57m logged.', true, '2026-07-15 19:24:21', '2026-07-16 15:30:38', admin_id, p1, p1_team, client_id, pr0),
    ('cbfbd80faccfbdffe51d2bc07', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Thursday, 16 July 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260716-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Jul-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-07-16 18:59:00', '2026-07-16 16:00:48', '2026-07-16 19:40:00', 13052, 'Completed for the day: 2 time entries, 3h 37m logged.', true, '2026-07-16 15:55:48', '2026-07-16 19:40:00', admin_id, p0, p0_team, client_id, pr0),
    ('c8cd990689e49a33ba7c3469f', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Friday, 17 July 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260717-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Jul-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-07-17 18:59:00', '2026-07-16 20:15:00', '2026-07-17 18:20:34', 23252, 'Completed for the day: 4 time entries, 6h 27m logged.', true, '2026-07-16 20:10:00', '2026-07-17 18:20:34', admin_id, p0, p0_team, client_id, pr0),
    ('c2e67c514f9d1919b8274682a', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Saturday, 18 July 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260718-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Jul-26), ClickUp task 86ey3z1cd
1 of the ClickUp entries had no task name; counted as statement processing.', 'COMPLETED', 'MEDIUM', '2026-07-18 18:59:00', '2026-07-17 19:05:19', '2026-07-17 22:17:55', 11556, 'Completed for the day: 1 time entry, 3h 12m logged.', true, '2026-07-17 19:00:19', '2026-07-17 22:17:55', admin_id, p1, p1_team, client_id, pr0),
    ('c76dafc7b52a0e1a8e04420eb', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Saturday, 18 July 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260718-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Jul-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-07-18 18:59:00', '2026-07-17 19:22:19', '2026-07-17 22:48:40', 9955, 'Completed for the day: 2 time entries, 2h 45m logged.', true, '2026-07-17 19:17:19', '2026-07-17 22:48:40', admin_id, p0, p0_team, client_id, pr0),
    ('cbd10c3db40dfdde84a2fc4cd', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Monday, 20 July 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260720-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Jul-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-07-20 18:59:00', '2026-07-20 15:18:25', '2026-07-20 19:25:19', 13061, 'Completed for the day: 2 time entries, 3h 37m logged.', true, '2026-07-20 15:13:25', '2026-07-20 19:25:19', admin_id, p0, p0_team, client_id, pr0),
    ('c6329da8155ebbf226ff12f79', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Tuesday, 21 July 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260721-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Jul-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-07-21 18:59:00', '2026-07-21 17:19:22', '2026-07-21 17:33:36', 854, 'Completed for the day: 1 time entry, 0h 14m logged.', true, '2026-07-21 17:14:22', '2026-07-21 17:33:36', admin_id, p1, p1_team, client_id, pr0),
    ('ca5311532822abc4c2cc4ecbe', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Tuesday, 21 July 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260721-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Jul-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-07-21 18:59:00', '2026-07-20 20:50:22', '2026-07-21 19:32:03', 17581, 'Completed for the day: 5 time entries, 4h 53m logged.', true, '2026-07-20 20:45:22', '2026-07-21 19:32:03', admin_id, p0, p0_team, client_id, pr0),
    ('ce215a891aa5d56fcb233b291', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Wednesday, 22 July 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260722-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Jul-26), ClickUp task 86ey3z1cd
1 of the ClickUp entries had no task name; counted as statement processing.', 'COMPLETED', 'MEDIUM', '2026-07-22 18:59:00', '2026-07-22 14:20:04', '2026-07-22 18:32:28', 15144, 'Completed for the day: 1 time entry, 4h 12m logged.', true, '2026-07-22 14:15:04', '2026-07-22 18:32:28', admin_id, p1, p1_team, client_id, pr0),
    ('c6d2e241d2241d63b7b23c73c', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Wednesday, 22 July 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260722-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Jul-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-07-22 18:59:00', '2026-07-21 20:06:59', '2026-07-22 18:44:50', 22818, 'Completed for the day: 5 time entries, 6h 20m logged.', true, '2026-07-21 20:01:59', '2026-07-22 18:44:50', admin_id, p0, p0_team, client_id, pr0),
    ('c6d6506492a45aa3892963b18', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Thursday, 23 July 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260723-SK-01
Source: ClickUp time entries - ESP Worldwide LLC (Jul-26), ClickUp task 86ey3z1cd
1 of the ClickUp entries had no task name; counted as statement processing.', 'COMPLETED', 'MEDIUM', '2026-07-23 18:59:00', '2026-07-22 21:29:32', '2026-07-22 22:31:09', 3697, 'Completed for the day: 1 time entry, 1h 01m logged.', true, '2026-07-22 21:24:32', '2026-07-22 22:31:09', admin_id, p2, p2_team, client_id, pr0),
    ('c6c81c47eb344e3f7fa355da8', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Thursday, 23 July 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260723-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Jul-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-07-23 18:59:00', '2026-07-22 19:33:29', '2026-07-23 19:31:22', 25297, 'Completed for the day: 6 time entries, 7h 01m logged.', true, '2026-07-22 19:28:29', '2026-07-23 19:31:22', admin_id, p0, p0_team, client_id, pr0),
    ('c5fc3df537356a8cb3ffada45', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Friday, 24 July 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260724-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Jul-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-07-24 18:59:00', '2026-07-23 21:04:06', '2026-07-23 23:00:26', 6980, 'Completed for the day: 1 time entry, 1h 56m logged.', true, '2026-07-23 20:59:06', '2026-07-23 23:00:26', admin_id, p0, p0_team, client_id, pr0)
  ON CONFLICT (id) DO NOTHING;

  INSERT INTO "TimeLog" (id, "startedAt", "endedAt", seconds, "taskId", "userId") VALUES
    ('cc54e9d9ce12b042a6520db00', '2026-07-01 14:17:59', '2026-07-01 17:18:10', 10811, 'cd2faf6ba06b589140f277490', p3),
    ('c546f67cc3579d69406b7f9e3', '2026-07-01 17:19:26', '2026-07-01 18:50:52', 5486, 'cd2faf6ba06b589140f277490', p3),
    ('c8f016cc4e3f669ac3a48cae1', '2026-06-30 19:39:44', '2026-06-30 20:00:59', 1275, 'c44ba85487e7063f3bb7276eb', p1),
    ('c56ee1814ba9d6a06c7839fc5', '2026-06-30 20:30:54', '2026-06-30 20:57:38', 1604, 'c44ba85487e7063f3bb7276eb', p1),
    ('c5be7a43c9c5992cf5d16fda9', '2026-06-30 21:29:49', '2026-06-30 21:42:47', 778, 'c44ba85487e7063f3bb7276eb', p1),
    ('ce28e230e47b781e88a6e8af3', '2026-06-30 21:52:35', '2026-06-30 21:58:11', 336, 'c44ba85487e7063f3bb7276eb', p1),
    ('cc61531a367cb304ca7f6ec82', '2026-07-01 14:46:14', '2026-07-01 15:01:39', 925, 'c44ba85487e7063f3bb7276eb', p1),
    ('ce5e2186472aa3b98b1643250', '2026-07-01 15:17:59', '2026-07-01 16:18:10', 3611, 'c44ba85487e7063f3bb7276eb', p1),
    ('c4d0981b2d311e5d7536b7113', '2026-07-01 16:32:10', '2026-07-01 16:57:50', 1540, 'c44ba85487e7063f3bb7276eb', p1),
    ('c9cb40321dd15c1b9d76f54e6', '2026-07-01 17:04:08', '2026-07-01 17:12:16', 488, 'c44ba85487e7063f3bb7276eb', p1),
    ('c176f8e483af8de9cd1da3f53', '2026-07-01 18:02:45', '2026-07-01 18:40:59', 2294, 'c44ba85487e7063f3bb7276eb', p1),
    ('c7ae9c5899df5885ca7cef8bc', '2026-07-01 14:10:59', '2026-07-01 18:45:10', 16451, 'cef20750808ea2b260c1bf93d', p0),
    ('c5a1a733eefdd4ac37e31c80e', '2026-07-01 19:24:26', '2026-07-01 19:36:12', 706, 'c0e617dfb137c8e86b506814e', p1),
    ('c7f7bfd7ff769b43b58161a20', '2026-07-01 20:08:58', '2026-07-01 20:29:22', 1224, 'c0e617dfb137c8e86b506814e', p1),
    ('c6c6cc1a0006dae2ec99f7e25', '2026-07-01 20:49:39', '2026-07-01 20:53:41', 242, 'c0e617dfb137c8e86b506814e', p1),
    ('caddf95b1592beeb9df10b9c3', '2026-07-01 21:24:21', '2026-07-01 21:44:05', 1184, 'c0e617dfb137c8e86b506814e', p1),
    ('c8d1feafc1e5643e578b21769', '2026-07-01 21:48:40', '2026-07-01 22:04:17', 937, 'c0e617dfb137c8e86b506814e', p1),
    ('cbf7753bbc4702328b9fe47f7', '2026-07-01 22:11:49', '2026-07-01 22:18:55', 426, 'c0e617dfb137c8e86b506814e', p1),
    ('c866df03abda3b200a4402741', '2026-07-01 22:26:46', '2026-07-01 22:33:27', 401, 'c0e617dfb137c8e86b506814e', p1),
    ('c0ede6d0b3a62c477dd19cb14', '2026-07-02 14:53:17', '2026-07-02 15:06:28', 791, 'c0e617dfb137c8e86b506814e', p1),
    ('c383efe883ba73ba98ff10fa1', '2026-07-02 15:22:50', '2026-07-02 15:36:18', 808, 'c0e617dfb137c8e86b506814e', p1),
    ('c2da04cb294e74ab1d338f4cb', '2026-07-02 15:42:32', '2026-07-02 15:48:07', 335, 'c0e617dfb137c8e86b506814e', p1),
    ('c85a18bc572228d2edee8ddfc', '2026-07-02 16:09:53', '2026-07-02 17:20:39', 4246, 'c0e617dfb137c8e86b506814e', p1),
    ('cbe74dc1018e005efe16f423c', '2026-07-02 18:04:19', '2026-07-02 18:16:52', 753, 'c0e617dfb137c8e86b506814e', p1),
    ('c61a37dbd7ac4ddec544d7aca', '2026-07-02 18:31:04', '2026-07-02 18:56:27', 1523, 'c0e617dfb137c8e86b506814e', p1),
    ('cf99ee5438aaf816843bb7278', '2026-07-02 18:56:27', '2026-07-02 19:14:27', 1080, 'c0e617dfb137c8e86b506814e', p1),
    ('c0f18a9a3da0b6800fb27634a', '2026-07-03 14:07:00', '2026-07-03 14:23:54', 1014, 'cbed9ffc0e2fa3eb362efd79c', p1),
    ('cacf63daa19a4aee0f411a51a', '2026-07-03 14:49:59', '2026-07-03 14:58:01', 482, 'cbed9ffc0e2fa3eb362efd79c', p1),
    ('c4c53126f254a2b7231c901a9', '2026-07-03 15:21:24', '2026-07-03 16:49:36', 5292, 'cbed9ffc0e2fa3eb362efd79c', p1),
    ('cd56b3d057d7d488609c14891', '2026-07-03 17:03:20', '2026-07-03 17:15:36', 736, 'cbed9ffc0e2fa3eb362efd79c', p1),
    ('caebb36e3b9bf47493a14901f', '2026-07-03 17:24:17', '2026-07-03 17:29:18', 301, 'cbed9ffc0e2fa3eb362efd79c', p1),
    ('c74c018bb7916ee24c2eb165e', '2026-07-03 18:07:35', '2026-07-03 18:28:17', 1242, 'cbed9ffc0e2fa3eb362efd79c', p1),
    ('c131f650f6c355b93c45b69e1', '2026-07-03 18:38:18', '2026-07-03 18:56:03', 1065, 'cbed9ffc0e2fa3eb362efd79c', p1),
    ('c74f93b7045a04b20614302ab', '2026-07-03 19:47:20', '2026-07-03 19:54:51', 451, 'cd7e300f1ed60f93c5fb1e048', p1),
    ('c1f247357f480efec3f08259f', '2026-07-06 14:05:00', '2026-07-06 14:14:00', 540, 'c276dd420cf3395f2e47528fd', p1),
    ('cd440bbeb9c388765fec343d4', '2026-07-06 14:15:56', '2026-07-06 14:25:19', 563, 'c276dd420cf3395f2e47528fd', p1),
    ('c9c1b03bbf318554bc6ce08ce', '2026-07-06 14:46:49', '2026-07-06 14:55:31', 522, 'c276dd420cf3395f2e47528fd', p1),
    ('cfccee7111c4073fa8cf162f7', '2026-07-06 14:55:31', '2026-07-06 19:00:23', 14692, 'c276dd420cf3395f2e47528fd', p1),
    ('c2f646be323361a5fa809af49', '2026-07-06 13:55:30', '2026-07-06 15:00:22', 3892, 'c13f4521000e8932ec80ea625', p0),
    ('c0210111f1182fe924e890135', '2026-07-08 19:46:58', '2026-07-08 20:08:55', 1317, 'cdc7584a7f2ceab912b8a1c70', p1),
    ('c446b4ccc67e46638257354d2', '2026-07-09 15:28:44', '2026-07-09 15:32:55', 251, 'cdc7584a7f2ceab912b8a1c70', p1),
    ('c93613db39b5ae2e1a7dafae4', '2026-07-09 15:34:16', '2026-07-09 15:49:33', 917, 'cdc7584a7f2ceab912b8a1c70', p1),
    ('c4566f18183bdbb23f03792d9', '2026-07-09 16:25:04', '2026-07-09 16:26:19', 75, 'cdc7584a7f2ceab912b8a1c70', p1),
    ('c6a9590c299c0cec5efa1f8bf', '2026-07-09 16:53:39', '2026-07-09 17:16:47', 1388, 'cdc7584a7f2ceab912b8a1c70', p1),
    ('cdca3d0f3df6be78abdf34764', '2026-07-09 18:17:39', '2026-07-09 19:00:33', 2574, 'cdc7584a7f2ceab912b8a1c70', p1),
    ('c9f0bd567c53f569365031275', '2026-07-09 16:00:04', '2026-07-09 18:26:19', 8775, 'cbb3572317a96a49738f50693', p0),
    ('cbdd2f42bc2718a2f70a39463', '2026-07-09 19:43:24', '2026-07-09 19:56:55', 811, 'cc5c46f94d570c18a1cf0bfe4', p1),
    ('c0721723f4ee9d627ff9f60ec', '2026-07-10 15:20:54', '2026-07-10 16:35:57', 4503, 'cc5c46f94d570c18a1cf0bfe4', p1),
    ('c6930924563aebffe46e51ce0', '2026-07-10 16:43:39', '2026-07-10 16:46:10', 151, 'cc5c46f94d570c18a1cf0bfe4', p1),
    ('c246ca3159d970b0d149a83c3', '2026-07-10 18:26:07', '2026-07-10 19:03:36', 2249, 'cc5c46f94d570c18a1cf0bfe4', p1),
    ('c68353a0e0deac363a5153edf', '2026-07-13 19:30:00', '2026-07-13 21:00:00', 5400, 'ce5eddfd2c3f9e91932a7d954', p0),
    ('c84324319e5b6b4a74eb69540', '2026-07-13 22:00:00', '2026-07-13 22:50:00', 3000, 'ce5eddfd2c3f9e91932a7d954', p0),
    ('c49b5f66485a76af9c850d0c4', '2026-07-14 14:45:00', '2026-07-14 16:30:00', 6300, 'ce5eddfd2c3f9e91932a7d954', p0),
    ('c222dd2618ebe89c49deab18d', '2026-07-14 18:00:00', '2026-07-14 18:50:00', 3000, 'ce5eddfd2c3f9e91932a7d954', p0),
    ('c7850ac4ed402e4f5d5388177', '2026-07-15 15:06:52', '2026-07-15 15:09:42', 170, 'cef0a689c7ba5ae21451a6d30', p1),
    ('c07f901679ed97410bd1dc496', '2026-07-15 15:28:45', '2026-07-15 15:40:11', 686, 'cef0a689c7ba5ae21451a6d30', p1),
    ('ce60627a654ec3bce1ce9848d', '2026-07-15 15:49:27', '2026-07-15 16:59:36', 4209, 'cef0a689c7ba5ae21451a6d30', p1),
    ('c26c2109ac8d1867e2bfc7b83', '2026-07-15 17:05:49', '2026-07-15 17:15:37', 588, 'cef0a689c7ba5ae21451a6d30', p1),
    ('cd4f008b9ad2643e3cbf6739c', '2026-07-15 18:02:48', '2026-07-15 18:31:15', 1707, 'cef0a689c7ba5ae21451a6d30', p1),
    ('c8dc4a4b23a9489e1b585f887', '2026-07-15 18:39:02', '2026-07-15 18:53:05', 843, 'cef0a689c7ba5ae21451a6d30', p1),
    ('c953fc61a86908076b27e0581', '2026-07-14 19:30:00', '2026-07-14 21:00:00', 5400, 'ca78355db3e2d81bc41703e5a', p0),
    ('cb5b752a9459ec503fc586839', '2026-07-14 21:00:00', '2026-07-14 23:00:00', 7200, 'ca78355db3e2d81bc41703e5a', p0),
    ('c4785e12db1782052cc74446f', '2026-07-15 15:00:00', '2026-07-15 17:30:00', 9000, 'ca78355db3e2d81bc41703e5a', p0),
    ('c6c998893825dbe7142cfbe93', '2026-07-15 18:00:00', '2026-07-15 18:50:00', 3000, 'ca78355db3e2d81bc41703e5a', p0),
    ('c53319fc39acfeac521e5e3e3', '2026-07-15 19:29:21', '2026-07-15 20:02:27', 1986, 'c178a7beb1fba6c03fc7be816', p1),
    ('c6e8619e1ea14b623471b0164', '2026-07-15 20:27:48', '2026-07-15 20:45:14', 1046, 'c178a7beb1fba6c03fc7be816', p1),
    ('c4cdc94326355d9f7decabb53', '2026-07-15 22:04:14', '2026-07-15 22:43:32', 2358, 'c178a7beb1fba6c03fc7be816', p1),
    ('cd476cb54539592b5432de6c0', '2026-07-16 15:02:37', '2026-07-16 15:30:38', 1681, 'c178a7beb1fba6c03fc7be816', p1),
    ('c4f63b547a86b3e8950644cc9', '2026-07-16 16:00:48', '2026-07-16 17:58:20', 7052, 'cbfbd80faccfbdffe51d2bc07', p0),
    ('c7cb6af5335e7b342bf6ac10d', '2026-07-16 18:00:00', '2026-07-16 19:40:00', 6000, 'cbfbd80faccfbdffe51d2bc07', p0),
    ('c71c9d624d5372547db1ee80d', '2026-07-16 20:15:00', '2026-07-16 20:45:00', 1800, 'c8cd990689e49a33ba7c3469f', p0),
    ('c5f25d8cde56fd30a1b1c1b2e', '2026-07-16 20:48:39', '2026-07-16 22:43:08', 6869, 'c8cd990689e49a33ba7c3469f', p0),
    ('c2bdaa101bdc9fb5e7dd143e2', '2026-07-17 14:01:54', '2026-07-17 15:07:38', 3944, 'c8cd990689e49a33ba7c3469f', p0),
    ('c39e04be3ec8ff1ffe9b069b8', '2026-07-17 15:23:15', '2026-07-17 18:20:34', 10639, 'c8cd990689e49a33ba7c3469f', p0),
    ('c0101100bdf3aac1968eaca5e', '2026-07-17 19:05:19', '2026-07-17 22:17:55', 11556, 'c2e67c514f9d1919b8274682a', p1),
    ('c731c6d3cbc68d454c03800a1', '2026-07-17 19:22:19', '2026-07-17 20:17:55', 3336, 'c76dafc7b52a0e1a8e04420eb', p0),
    ('ce31308e59d2387d190fbb877', '2026-07-17 20:58:21', '2026-07-17 22:48:40', 6619, 'c76dafc7b52a0e1a8e04420eb', p0),
    ('c9ed6916a680b64ebe23c15ef', '2026-07-20 15:18:25', '2026-07-20 17:33:56', 8131, 'cbd10c3db40dfdde84a2fc4cd', p0),
    ('cf9051c3ce13d8dc921d63426', '2026-07-20 18:03:09', '2026-07-20 19:25:19', 4930, 'cbd10c3db40dfdde84a2fc4cd', p0),
    ('c708762a1497ccfd26bd39ace', '2026-07-21 17:19:22', '2026-07-21 17:33:36', 854, 'c6329da8155ebbf226ff12f79', p1),
    ('ca0c6b3c80d3384b290bb9f1f', '2026-07-20 20:50:22', '2026-07-20 21:03:58', 816, 'ca5311532822abc4c2cc4ecbe', p0),
    ('ce0e4b3f5308003ed8b2fe897', '2026-07-20 22:14:27', '2026-07-20 23:02:07', 2860, 'ca5311532822abc4c2cc4ecbe', p0),
    ('ccb83037d86ef8b4d3f040f1d', '2026-07-21 14:46:01', '2026-07-21 15:10:00', 1439, 'ca5311532822abc4c2cc4ecbe', p0),
    ('c89e396c095f2837d23d5f8fb', '2026-07-21 15:39:58', '2026-07-21 17:33:18', 6800, 'ca5311532822abc4c2cc4ecbe', p0),
    ('cd3e3538fef17e07c05f07341', '2026-07-21 17:57:37', '2026-07-21 19:32:03', 5666, 'ca5311532822abc4c2cc4ecbe', p0),
    ('cc10c40708c9312c04f4d47ef', '2026-07-22 14:20:04', '2026-07-22 18:32:28', 15144, 'ce215a891aa5d56fcb233b291', p1),
    ('c9685b4bf11806c0a93add943', '2026-07-21 20:06:59', '2026-07-21 22:51:01', 9842, 'c6d2e241d2241d63b7b23c73c', p0),
    ('c9cde7ff909d18f527beeaf56', '2026-07-22 14:05:23', '2026-07-22 14:28:11', 1368, 'c6d2e241d2241d63b7b23c73c', p0),
    ('cd0c7dee6af40e655a5512f60', '2026-07-22 14:44:43', '2026-07-22 15:06:40', 1317, 'c6d2e241d2241d63b7b23c73c', p0),
    ('c312742bc0435814b7be4782e', '2026-07-22 15:20:04', '2026-07-22 17:32:28', 7944, 'c6d2e241d2241d63b7b23c73c', p0),
    ('c547751160cda5bc380d346ea', '2026-07-22 18:05:43', '2026-07-22 18:44:50', 2347, 'c6d2e241d2241d63b7b23c73c', p0),
    ('c5244804a53fc43edbeb3942f', '2026-07-22 21:29:32', '2026-07-22 22:31:09', 3697, 'c6d6506492a45aa3892963b18', p2),
    ('cac94cedbe0d7c16ebc5262e4', '2026-07-22 19:33:29', '2026-07-22 21:20:18', 6409, 'c6c81c47eb344e3f7fa355da8', p0),
    ('c4989d69930d1385c74026078', '2026-07-22 21:29:32', '2026-07-22 22:32:42', 3790, 'c6c81c47eb344e3f7fa355da8', p0),
    ('cbf4589ae807151a26973675b', '2026-07-23 14:08:44', '2026-07-23 14:21:51', 787, 'c6c81c47eb344e3f7fa355da8', p0),
    ('c06b074720814e769379eace8', '2026-07-23 14:47:07', '2026-07-23 15:05:01', 1074, 'c6c81c47eb344e3f7fa355da8', p0),
    ('c3373edd553c539ba6534d04a', '2026-07-23 15:19:27', '2026-07-23 17:25:59', 7592, 'c6c81c47eb344e3f7fa355da8', p0),
    ('c6a476e79831db8ceead264ef', '2026-07-23 17:57:17', '2026-07-23 19:31:22', 5645, 'c6c81c47eb344e3f7fa355da8', p0),
    ('c05aec5052265bcfaee46633c', '2026-07-23 21:04:06', '2026-07-23 23:00:26', 6980, 'c5fc3df537356a8cb3ffada45', p0)
  ON CONFLICT (id) DO NOTHING;
  -- Newer FixFlow versions mark past work as manual entries and record who added them.
  IF EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name = 'TimeLog' AND column_name = 'manual') THEN
    log_ids := ARRAY['cc54e9d9ce12b042a6520db00', 'c546f67cc3579d69406b7f9e3', 'c8f016cc4e3f669ac3a48cae1', 'c56ee1814ba9d6a06c7839fc5', 'c5be7a43c9c5992cf5d16fda9', 'ce28e230e47b781e88a6e8af3', 'cc61531a367cb304ca7f6ec82', 'ce5e2186472aa3b98b1643250', 'c4d0981b2d311e5d7536b7113', 'c9cb40321dd15c1b9d76f54e6', 'c176f8e483af8de9cd1da3f53', 'c7ae9c5899df5885ca7cef8bc', 'c5a1a733eefdd4ac37e31c80e', 'c7f7bfd7ff769b43b58161a20', 'c6c6cc1a0006dae2ec99f7e25', 'caddf95b1592beeb9df10b9c3', 'c8d1feafc1e5643e578b21769', 'cbf7753bbc4702328b9fe47f7', 'c866df03abda3b200a4402741', 'c0ede6d0b3a62c477dd19cb14', 'c383efe883ba73ba98ff10fa1', 'c2da04cb294e74ab1d338f4cb', 'c85a18bc572228d2edee8ddfc', 'cbe74dc1018e005efe16f423c', 'c61a37dbd7ac4ddec544d7aca', 'cf99ee5438aaf816843bb7278', 'c0f18a9a3da0b6800fb27634a', 'cacf63daa19a4aee0f411a51a', 'c4c53126f254a2b7231c901a9', 'cd56b3d057d7d488609c14891', 'caebb36e3b9bf47493a14901f', 'c74c018bb7916ee24c2eb165e', 'c131f650f6c355b93c45b69e1', 'c74f93b7045a04b20614302ab', 'c1f247357f480efec3f08259f', 'cd440bbeb9c388765fec343d4', 'c9c1b03bbf318554bc6ce08ce', 'cfccee7111c4073fa8cf162f7', 'c2f646be323361a5fa809af49', 'c0210111f1182fe924e890135', 'c446b4ccc67e46638257354d2', 'c93613db39b5ae2e1a7dafae4', 'c4566f18183bdbb23f03792d9', 'c6a9590c299c0cec5efa1f8bf', 'cdca3d0f3df6be78abdf34764', 'c9f0bd567c53f569365031275', 'cbdd2f42bc2718a2f70a39463', 'c0721723f4ee9d627ff9f60ec', 'c6930924563aebffe46e51ce0', 'c246ca3159d970b0d149a83c3', 'c68353a0e0deac363a5153edf', 'c84324319e5b6b4a74eb69540', 'c49b5f66485a76af9c850d0c4', 'c222dd2618ebe89c49deab18d', 'c7850ac4ed402e4f5d5388177', 'c07f901679ed97410bd1dc496', 'ce60627a654ec3bce1ce9848d', 'c26c2109ac8d1867e2bfc7b83', 'cd4f008b9ad2643e3cbf6739c', 'c8dc4a4b23a9489e1b585f887', 'c953fc61a86908076b27e0581', 'cb5b752a9459ec503fc586839', 'c4785e12db1782052cc74446f', 'c6c998893825dbe7142cfbe93', 'c53319fc39acfeac521e5e3e3', 'c6e8619e1ea14b623471b0164', 'c4cdc94326355d9f7decabb53', 'cd476cb54539592b5432de6c0', 'c4f63b547a86b3e8950644cc9', 'c7cb6af5335e7b342bf6ac10d', 'c71c9d624d5372547db1ee80d', 'c5f25d8cde56fd30a1b1c1b2e', 'c2bdaa101bdc9fb5e7dd143e2', 'c39e04be3ec8ff1ffe9b069b8', 'c0101100bdf3aac1968eaca5e', 'c731c6d3cbc68d454c03800a1', 'ce31308e59d2387d190fbb877', 'c9ed6916a680b64ebe23c15ef', 'cf9051c3ce13d8dc921d63426', 'c708762a1497ccfd26bd39ace', 'ca0c6b3c80d3384b290bb9f1f', 'ce0e4b3f5308003ed8b2fe897', 'ccb83037d86ef8b4d3f040f1d', 'c89e396c095f2837d23d5f8fb', 'cd3e3538fef17e07c05f07341', 'cc10c40708c9312c04f4d47ef', 'c9685b4bf11806c0a93add943', 'c9cde7ff909d18f527beeaf56', 'cd0c7dee6af40e655a5512f60', 'c312742bc0435814b7be4782e', 'c547751160cda5bc380d346ea', 'c5244804a53fc43edbeb3942f', 'cac94cedbe0d7c16ebc5262e4', 'c4989d69930d1385c74026078', 'cbf4589ae807151a26973675b', 'c06b074720814e769379eace8', 'c3373edd553c539ba6534d04a', 'c6a476e79831db8ceead264ef', 'c05aec5052265bcfaee46633c'];
    EXECUTE 'UPDATE "TimeLog" SET manual = true, "addedById" = $1, note = $2 WHERE id = ANY($3)'
      USING admin_id, 'Imported from ClickUp time entries - ESP Worldwide LLC (Jul-26)', log_ids;
  END IF;

  INSERT INTO "Activity" (id, action, message, "actorId", "taskId", "createdAt") VALUES
    ('c6702ba2fa662267f9a1bb7d2', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p3_name || ' (assigned 1 Jul 2026, 19:12, 4h 31m in 2 time entries, completed 1 Jul 2026, 23:50)', admin_id, 'cd2faf6ba06b589140f277490', '2026-07-01 18:50:52'),
    ('c196b63c8342cdc4fb5459414', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 1 Jul 2026, 00:34, 3h 34m in 9 time entries, completed 1 Jul 2026, 23:40)', admin_id, 'c44ba85487e7063f3bb7276eb', '2026-07-01 18:40:59'),
    ('ccded0255e17388f8035c5a57', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 1 Jul 2026, 19:05, 4h 34m in 1 time entry, completed 1 Jul 2026, 23:45)', admin_id, 'cef20750808ea2b260c1bf93d', '2026-07-01 18:45:10'),
    ('ceffada35917b55db510de18c', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 2 Jul 2026, 00:19, 4h 4m in 14 time entries, completed 3 Jul 2026, 00:14)', admin_id, 'c0e617dfb137c8e86b506814e', '2026-07-02 19:14:27'),
    ('c484fa9e8a29e45c78ab53fd9', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 3 Jul 2026, 19:02, 2h 48m in 7 time entries, completed 3 Jul 2026, 23:56)', admin_id, 'cbed9ffc0e2fa3eb362efd79c', '2026-07-03 18:56:03'),
    ('cce1dc81d8470e2495e04faac', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 4 Jul 2026, 00:42, 0h 7m in 1 time entry, completed 4 Jul 2026, 00:54)', admin_id, 'cd7e300f1ed60f93c5fb1e048', '2026-07-03 19:54:51'),
    ('cff4ad92d433de6efe51e9b18', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 6 Jul 2026, 19:00, 4h 31m in 4 time entries, completed 7 Jul 2026, 00:00)', admin_id, 'c276dd420cf3395f2e47528fd', '2026-07-06 19:00:23'),
    ('cbc3501a8089d385166c289de', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 6 Jul 2026, 18:50, 1h 4m in 1 time entry, completed 6 Jul 2026, 20:00)', admin_id, 'c13f4521000e8932ec80ea625', '2026-07-06 15:00:22'),
    ('c867619727aa62dd9dac120ce', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 9 Jul 2026, 00:41, 1h 48m in 6 time entries, completed 10 Jul 2026, 00:00)', admin_id, 'cdc7584a7f2ceab912b8a1c70', '2026-07-09 19:00:33'),
    ('cce3e70b1cfc9a0de627e5fdf', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 9 Jul 2026, 20:55, 2h 26m in 1 time entry, completed 9 Jul 2026, 23:26)', admin_id, 'cbb3572317a96a49738f50693', '2026-07-09 18:26:19'),
    ('c571334d3162a09b663d62a0f', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 10 Jul 2026, 00:38, 2h 8m in 4 time entries, completed 11 Jul 2026, 00:03)', admin_id, 'cc5c46f94d570c18a1cf0bfe4', '2026-07-10 19:03:36'),
    ('c0f56b4cec878de0c1ce3156b', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 14 Jul 2026, 00:25, 4h 55m in 4 time entries, completed 14 Jul 2026, 23:50)', admin_id, 'ce5eddfd2c3f9e91932a7d954', '2026-07-14 18:50:00'),
    ('c48f83882d868883d7ef56360', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 15 Jul 2026, 20:01, 2h 16m in 6 time entries, completed 15 Jul 2026, 23:53)', admin_id, 'cef0a689c7ba5ae21451a6d30', '2026-07-15 18:53:05'),
    ('c813b70583d88aa2a318c8eb4', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 15 Jul 2026, 00:25, 6h 50m in 4 time entries, completed 15 Jul 2026, 23:50)', admin_id, 'ca78355db3e2d81bc41703e5a', '2026-07-15 18:50:00'),
    ('ce39c13fef1eb6a441ba993ac', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 16 Jul 2026, 00:24, 1h 57m in 4 time entries, completed 16 Jul 2026, 20:30)', admin_id, 'c178a7beb1fba6c03fc7be816', '2026-07-16 15:30:38'),
    ('c0ab9f7a0b51d0f9230d8fcd1', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 16 Jul 2026, 20:55, 3h 37m in 2 time entries, completed 17 Jul 2026, 00:40)', admin_id, 'cbfbd80faccfbdffe51d2bc07', '2026-07-16 19:40:00'),
    ('c5ba60978c70fcbdce212fb27', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 17 Jul 2026, 01:10, 6h 27m in 4 time entries, completed 17 Jul 2026, 23:20)', admin_id, 'c8cd990689e49a33ba7c3469f', '2026-07-17 18:20:34'),
    ('cc13b6f473c43116caa716c89', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 18 Jul 2026, 00:00, 3h 12m in 1 time entry, completed 18 Jul 2026, 03:17)', admin_id, 'c2e67c514f9d1919b8274682a', '2026-07-17 22:17:55'),
    ('cc0ded33289836f1b230b2fb7', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 18 Jul 2026, 00:17, 2h 45m in 2 time entries, completed 18 Jul 2026, 03:48)', admin_id, 'c76dafc7b52a0e1a8e04420eb', '2026-07-17 22:48:40'),
    ('ce42dfa8b2e6b1494397d3df4', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 20 Jul 2026, 20:13, 3h 37m in 2 time entries, completed 21 Jul 2026, 00:25)', admin_id, 'cbd10c3db40dfdde84a2fc4cd', '2026-07-20 19:25:19'),
    ('cf41055918e09a1799ef9e421', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 21 Jul 2026, 22:14, 0h 14m in 1 time entry, completed 21 Jul 2026, 22:33)', admin_id, 'c6329da8155ebbf226ff12f79', '2026-07-21 17:33:36'),
    ('cd90ed7b28f75b58c72c0a825', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 21 Jul 2026, 01:45, 4h 53m in 5 time entries, completed 22 Jul 2026, 00:32)', admin_id, 'ca5311532822abc4c2cc4ecbe', '2026-07-21 19:32:03'),
    ('c2371485f17aa7b1306140f81', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 22 Jul 2026, 19:15, 4h 12m in 1 time entry, completed 22 Jul 2026, 23:32)', admin_id, 'ce215a891aa5d56fcb233b291', '2026-07-22 18:32:28'),
    ('c175a4c857f6993b6d2824de0', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 22 Jul 2026, 01:01, 6h 20m in 5 time entries, completed 22 Jul 2026, 23:44)', admin_id, 'c6d2e241d2241d63b7b23c73c', '2026-07-22 18:44:50'),
    ('c097afd3eec1cabb2e4a9638b', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p2_name || ' (assigned 23 Jul 2026, 02:24, 1h 1m in 1 time entry, completed 23 Jul 2026, 03:31)', admin_id, 'c6d6506492a45aa3892963b18', '2026-07-22 22:31:09'),
    ('c8a308e840638c1d8b34123d7', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 23 Jul 2026, 00:28, 7h 1m in 6 time entries, completed 24 Jul 2026, 00:31)', admin_id, 'c6c81c47eb344e3f7fa355da8', '2026-07-23 19:31:22'),
    ('c970e33fb6bc364c8271f3f42', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 24 Jul 2026, 01:59, 1h 56m in 1 time entry, completed 24 Jul 2026, 04:00)', admin_id, 'c5fc3df537356a8cb3ffada45', '2026-07-23 23:00:26')
  ON CONFLICT (id) DO NOTHING;
  INSERT INTO "Activity" (id, action, message, "actorId", "createdAt") VALUES
    ('ce6b39c03e7f7f4492219a416', 'timesheet.imported', admin_name || ' imported 27 completed tasks (93h 1m) from "ClickUp time entries - ESP Worldwide LLC (Jul-26)"', admin_id, now());
  RAISE NOTICE 'ClickUp time entries - ESP Worldwide LLC (Jul-26): imported 27 tasks and 99 time entries (93h 1m).';
END
$import$;

-- ===== ClickUp time entries - ESP Worldwide LLC (Aug-26): 27 tasks, 102h 9m =====
DO $import$
DECLARE
  admin_id text; admin_name text; admin_domain text; client_id text; gen text; n int; log_ids text[];
  p0 text; p0_name text; p0_team text;
  p1 text; p1_name text; p1_team text;
  pr0 text;
BEGIN
  IF EXISTS (SELECT 1 FROM "Activity" WHERE action = 'timesheet.imported' AND message LIKE '%ClickUp time entries - ESP Worldwide LLC (Aug-26)%') THEN
    RAISE NOTICE 'ClickUp time entries - ESP Worldwide LLC (Aug-26): already imported, skipped.'; RETURN;
  END IF;
  SELECT id, name, split_part(email, '@', 2) INTO admin_id, admin_name, admin_domain FROM "User"
    WHERE role = 'ADMIN' AND active ORDER BY "createdAt" LIMIT 1;
  IF admin_id IS NULL THEN RAISE EXCEPTION 'No active admin account found'; END IF;
  SELECT id INTO gen FROM "Channel" WHERE name = 'general' AND kind = 'PUBLIC' LIMIT 1;

  -- People: exact full name, otherwise the only account whose name contains the first name; else a new account.
  SELECT id INTO p0 FROM "User" WHERE lower(name) = lower('Talha Ahmed') ORDER BY "createdAt" LIMIT 1;
  IF p0 IS NULL THEN
    SELECT count(*), min(id) INTO n, p0 FROM "User" WHERE name ILIKE '%Talha%';
    IF n <> 1 THEN p0 := NULL; END IF;
  END IF;
  IF p0 IS NULL THEN
    p0 := 'cf997ced1af3eabbd06a2e948';
    INSERT INTO "User" (id, name, email, "passwordHash", role, active, "createdAt")
      VALUES (p0, 'Talha Ahmed', 'talha.ahmed@' || admin_domain, '$2b$10$34hlt9haD/NRBW9U8pZwAuw50ELlpJgJ/WBIQp9ojunkgWh.Inxrq', 'ACCOUNTS_EXECUTIVE', true, now());
    IF gen IS NOT NULL THEN INSERT INTO "ChannelMember" ("channelId", "userId") VALUES (gen, p0) ON CONFLICT DO NOTHING; END IF;
    INSERT INTO "Activity" (id, action, message, "actorId", "createdAt")
      VALUES ('cced91120203ea11b15cb32a8', 'user.created', admin_name || ' created accounts executive Talha Ahmed (time-sheet import)', admin_id, now())
      ON CONFLICT (id) DO NOTHING;
    RAISE NOTICE 'Created account % for Talha Ahmed: set the real email and a password under Users', 'talha.ahmed@' || admin_domain;
  END IF;
  SELECT name, "teamId" INTO p0_name, p0_team FROM "User" WHERE id = p0;
  SELECT id INTO p1 FROM "User" WHERE lower(name) = lower('Syed Huzaifa Sultan') ORDER BY "createdAt" LIMIT 1;
  IF p1 IS NULL THEN
    SELECT count(*), min(id) INTO n, p1 FROM "User" WHERE name ILIKE '%Huzaifa%';
    IF n <> 1 THEN p1 := NULL; END IF;
  END IF;
  IF p1 IS NULL THEN
    p1 := 'c82758889041ad479edc9c847';
    INSERT INTO "User" (id, name, email, "passwordHash", role, active, "createdAt")
      VALUES (p1, 'Syed Huzaifa Sultan', 'syed.huzaifa.sultan@' || admin_domain, '$2b$10$34hlt9haD/NRBW9U8pZwAuw50ELlpJgJ/WBIQp9ojunkgWh.Inxrq', 'ACCOUNTS_EXECUTIVE', true, now());
    IF gen IS NOT NULL THEN INSERT INTO "ChannelMember" ("channelId", "userId") VALUES (gen, p1) ON CONFLICT DO NOTHING; END IF;
    INSERT INTO "Activity" (id, action, message, "actorId", "createdAt")
      VALUES ('c72cbfbb8b6f1a8ed38502d68', 'user.created', admin_name || ' created accounts executive Syed Huzaifa Sultan (time-sheet import)', admin_id, now())
      ON CONFLICT (id) DO NOTHING;
    RAISE NOTICE 'Created account % for Syed Huzaifa Sultan: set the real email and a password under Users', 'syed.huzaifa.sultan@' || admin_domain;
  END IF;
  SELECT name, "teamId" INTO p1_name, p1_team FROM "User" WHERE id = p1;

  -- Client (an existing ESP client is reused) and projects
  SELECT id INTO client_id FROM "Client" WHERE lower(name) = lower('ESP Group') ORDER BY "createdAt" LIMIT 1;
  IF client_id IS NULL THEN SELECT id INTO client_id FROM "Client" WHERE name ~* '^esp\M' ORDER BY "createdAt" LIMIT 1; END IF;
  IF client_id IS NULL THEN
    client_id := 'c68637e15dc9ab47080df08e7';
    INSERT INTO "Client" (id, name, description, "createdAt") VALUES (client_id, 'ESP Group', 'Multi-entity bookkeeping, intercompany reconciliation and financial statements. Entities: PBDC, Gobblin Sales (GS), Negrin Digital, Devonish, Refinement, RSS, ESP Medicinal, ESP Worldwide, EyeSpot, 2 Spot.', now());
  END IF;
  SELECT id INTO pr0 FROM "Project" WHERE "clientId" = client_id AND name = 'August 2026 – Bank & credit card statement processing (ESP Worldwide LLC)' LIMIT 1;
  IF pr0 IS NULL THEN
    pr0 := 'c937103fe4496295acd907d6e';
    INSERT INTO "Project" (id, name, description, "clientId", "managerId", "createdAt")
      VALUES (pr0, 'August 2026 – Bank & credit card statement processing (ESP Worldwide LLC)', 'ESP Worldwide LLC one-time project: processing staggered bank and credit card statements into clean Excel files, from annual summaries to monthly breakdowns. Period: 1–31 Aug 2026.', client_id, (SELECT "managerId" FROM "Client" WHERE id = client_id), now());
  END IF;

  INSERT INTO "Task" (id, title, description, notes, status, priority, "dueDate", "startedAt", "completedAt", "totalSeconds",
    "finalNotes", "dueReminderSent", "createdAt", "updatedAt", "creatorId", "assigneeId", "teamId", "clientId", "projectId") VALUES
    ('ca7ee2140ec8ddf614b50b032', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Monday, 3 August 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260803-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Aug-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-08-03 18:59:00', '2026-08-03 14:25:00', '2026-08-03 21:07:00', 21420, 'Completed for the day: 5 time entries, 5h 57m logged.', true, '2026-08-03 14:20:00', '2026-08-03 21:07:00', admin_id, p0, p0_team, client_id, pr0),
    ('cff52c9f2b3758e04087c0fad', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Tuesday, 4 August 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260804-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Aug-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-08-04 18:59:00', '2026-08-04 14:20:00', '2026-08-04 18:31:00', 12420, 'Completed for the day: 3 time entries, 3h 27m logged.', true, '2026-08-04 14:15:00', '2026-08-04 18:31:00', admin_id, p0, p0_team, client_id, pr0),
    ('c73e6424fc3d61ec7456bb20a', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Wednesday, 5 August 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260805-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Aug-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-08-05 18:59:00', '2026-08-04 19:05:00', '2026-08-05 18:16:00', 15000, 'Completed for the day: 4 time entries, 4h 10m logged.', true, '2026-08-04 19:00:00', '2026-08-05 18:16:00', admin_id, p0, p0_team, client_id, pr0),
    ('c329e908a131582944a7e9bd3', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Thursday, 6 August 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260806-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Aug-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-08-06 18:59:00', '2026-08-05 21:18:00', '2026-08-06 18:18:07', 16164, 'Completed for the day: 4 time entries, 4h 29m logged.', true, '2026-08-05 21:13:00', '2026-08-06 18:18:07', admin_id, p0, p0_team, client_id, pr0),
    ('c68a14b000e6dfd5c31c494dc', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Monday, 10 August 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260810-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Aug-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-08-10 18:59:00', '2026-08-10 15:28:27', '2026-08-10 16:34:59', 3992, 'Completed for the day: 1 time entry, 1h 06m logged.', true, '2026-08-10 15:23:27', '2026-08-10 16:34:59', admin_id, p0, p0_team, client_id, pr0),
    ('c11302833095b7142f4117c5e', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Wednesday, 12 August 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260812-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Aug-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-08-12 18:59:00', '2026-08-12 15:00:04', '2026-08-12 19:34:40', 13948, 'Completed for the day: 2 time entries, 3h 52m logged.', true, '2026-08-12 14:55:04', '2026-08-12 19:34:40', admin_id, p0, p0_team, client_id, pr0),
    ('c35b0c1a691298813c7c15b3c', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Thursday, 13 August 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260813-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Aug-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-08-13 18:59:00', '2026-08-12 20:14:11', '2026-08-13 20:08:31', 16004, 'Completed for the day: 5 time entries, 4h 26m logged.', true, '2026-08-12 20:09:11', '2026-08-13 20:08:31', admin_id, p0, p0_team, client_id, pr0),
    ('c4a0f72207aa8e7c7094bb4e6', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Friday, 14 August 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260814-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Aug-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-08-14 18:59:00', '2026-08-13 20:59:24', '2026-08-13 21:01:08', 104, 'Completed for the day: 1 time entry, 0h 01m logged.', true, '2026-08-13 20:54:24', '2026-08-13 21:01:08', admin_id, p0, p0_team, client_id, pr0),
    ('c8d88e6165f24662b18152ba7', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Monday, 17 August 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260817-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Aug-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-08-17 18:59:00', '2026-08-17 14:27:19', '2026-08-17 18:59:43', 13107, 'Completed for the day: 3 time entries, 3h 38m logged.', true, '2026-08-17 14:22:19', '2026-08-17 18:59:43', admin_id, p0, p0_team, client_id, pr0),
    ('c138ba5624e7a1d2045b57b4b', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Tuesday, 18 August 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260818-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Aug-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-08-18 18:59:00', '2026-08-17 19:43:25', '2026-08-17 20:13:52', 1827, 'Completed for the day: 1 time entry, 0h 30m logged.', true, '2026-08-17 19:38:25', '2026-08-17 20:13:52', admin_id, p0, p0_team, client_id, pr0),
    ('c1ce2543c9cae7cbc7da0b6ef', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Wednesday, 19 August 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260819-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Aug-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-08-19 18:59:00', '2026-08-19 14:36:02', '2026-08-19 15:09:32', 2010, 'Completed for the day: 1 time entry, 0h 33m logged.', true, '2026-08-19 14:31:02', '2026-08-19 15:09:32', admin_id, p0, p0_team, client_id, pr0),
    ('c60fa5d0a862545919e53fef4', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Thursday, 20 August 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260820-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Aug-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-08-20 18:59:00', '2026-08-20 14:18:32', '2026-08-20 21:03:16', 18554, 'Completed for the day: 3 time entries, 5h 09m logged.', true, '2026-08-20 14:13:32', '2026-08-20 21:03:16', admin_id, p0, p0_team, client_id, pr0),
    ('c7883b67d5d93bc642d955335', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Friday, 21 August 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260821-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Aug-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-08-21 18:59:00', '2026-08-20 21:42:52', '2026-08-21 20:59:24', 23492, 'Completed for the day: 5 time entries, 6h 31m logged.', true, '2026-08-20 21:37:52', '2026-08-21 20:59:24', admin_id, p0, p0_team, client_id, pr0),
    ('c5b012f97b3c2c4708b2e81bf', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Saturday, 22 August 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260822-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Aug-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-08-22 18:59:00', '2026-08-21 21:17:57', '2026-08-21 23:01:39', 6222, 'Completed for the day: 1 time entry, 1h 43m logged.', true, '2026-08-21 21:12:57', '2026-08-21 23:01:39', admin_id, p0, p0_team, client_id, pr0),
    ('c87b2a9e00a36294ac8ca6e79', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Monday, 24 August 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260824-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Aug-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-08-24 18:59:00', '2026-08-24 14:14:02', '2026-08-24 22:13:47', 23814, 'Completed for the day: 4 time entries, 6h 36m logged.', true, '2026-08-24 14:09:02', '2026-08-24 22:13:47', admin_id, p0, p0_team, client_id, pr0),
    ('c97f7b5c6a5aa76e34c2a31ca', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Tuesday, 25 August 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260825-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Aug-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-08-25 18:59:00', '2026-08-24 19:47:59', '2026-08-25 19:54:38', 16691, 'Completed for the day: 6 time entries, 4h 38m logged.', true, '2026-08-24 19:42:59', '2026-08-25 19:54:38', admin_id, p1, p1_team, client_id, pr0),
    ('c02f767c5da4f5b025a61af2a', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Tuesday, 25 August 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260825-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Aug-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-08-25 18:59:00', '2026-08-25 14:22:29', '2026-08-25 21:15:08', 17171, 'Completed for the day: 3 time entries, 4h 46m logged.', true, '2026-08-25 14:17:29', '2026-08-25 21:15:08', admin_id, p0, p0_team, client_id, pr0),
    ('cc5469bb6b845351480f0da90', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Wednesday, 26 August 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260826-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Aug-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-08-26 18:59:00', '2026-08-25 20:00:22', '2026-08-26 18:03:23', 9835, 'Completed for the day: 5 time entries, 2h 43m logged.', true, '2026-08-25 19:55:22', '2026-08-26 18:03:23', admin_id, p1, p1_team, client_id, pr0),
    ('c091b03f1ae31b24fb02f283a', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Wednesday, 26 August 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260826-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Aug-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-08-26 18:59:00', '2026-08-26 14:14:52', '2026-08-26 15:36:50', 4918, 'Completed for the day: 1 time entry, 1h 21m logged.', true, '2026-08-26 14:09:52', '2026-08-26 15:36:50', admin_id, p0, p0_team, client_id, pr0),
    ('ca97e0d53ea4d149c1ffc6bb1', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Thursday, 27 August 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260827-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Aug-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-08-27 18:59:00', '2026-08-26 19:43:30', '2026-08-27 18:13:42', 14116, 'Completed for the day: 4 time entries, 3h 55m logged.', true, '2026-08-26 19:38:30', '2026-08-27 18:13:42', admin_id, p1, p1_team, client_id, pr0),
    ('c1b1646993f92b2029fc93c73', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Thursday, 27 August 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260827-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Aug-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-08-27 18:59:00', '2026-08-26 19:04:55', '2026-08-27 20:56:05', 29493, 'Completed for the day: 7 time entries, 8h 11m logged.', true, '2026-08-26 18:59:55', '2026-08-27 20:56:05', admin_id, p0, p0_team, client_id, pr0),
    ('ca9b3fafef8d0ca058764c56f', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Friday, 28 August 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260828-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Aug-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-08-28 18:59:00', '2026-08-27 21:37:19', '2026-08-28 19:37:00', 10047, 'Completed for the day: 5 time entries, 2h 47m logged.', true, '2026-08-27 21:32:19', '2026-08-28 19:37:00', admin_id, p1, p1_team, client_id, pr0),
    ('c9fae71ad39c8bc23ac152228', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Friday, 28 August 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260828-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Aug-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-08-28 18:59:00', '2026-08-27 21:17:59', '2026-08-28 20:59:11', 21334, 'Completed for the day: 4 time entries, 5h 55m logged.', true, '2026-08-27 21:12:59', '2026-08-28 20:59:11', admin_id, p0, p0_team, client_id, pr0),
    ('c4b755c093d2416cae100bf50', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Saturday, 29 August 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260829-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Aug-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-08-29 18:59:00', '2026-08-28 19:48:00', '2026-08-28 22:55:00', 8700, 'Completed for the day: 4 time entries, 2h 25m logged.', true, '2026-08-28 19:43:00', '2026-08-28 22:55:00', admin_id, p1, p1_team, client_id, pr0),
    ('c6f1bf240cded23dc75445cf3', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Saturday, 29 August 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260829-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Aug-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-08-29 18:59:00', '2026-08-28 21:08:53', '2026-08-28 22:38:54', 5401, 'Completed for the day: 1 time entry, 1h 30m logged.', true, '2026-08-28 21:03:53', '2026-08-28 22:38:54', admin_id, p0, p0_team, client_id, pr0),
    ('c20d877a14068179039444c75', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Monday, 31 August 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260831-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Aug-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-08-31 18:59:00', '2026-08-31 14:12:00', '2026-09-01 02:18:17', 25560, 'Completed for the day: 5 time entries, 7h 06m logged.', true, '2026-08-31 14:07:00', '2026-09-01 02:18:17', admin_id, p1, p1_team, client_id, pr0),
    ('cee5457c4905fb0f40045ff09', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Monday, 31 August 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260831-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Aug-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-08-31 18:59:00', '2026-08-31 14:36:29', '2026-08-31 20:10:13', 16422, 'Completed for the day: 3 time entries, 4h 33m logged.', true, '2026-08-31 14:31:29', '2026-08-31 20:10:13', admin_id, p0, p0_team, client_id, pr0)
  ON CONFLICT (id) DO NOTHING;

  INSERT INTO "TimeLog" (id, "startedAt", "endedAt", seconds, "taskId", "userId") VALUES
    ('cc595ee913fa9ae03d537d26d', '2026-08-03 14:25:00', '2026-08-03 15:10:00', 2700, 'ca7ee2140ec8ddf614b50b032', p0),
    ('cbae3bf02ee7c2e7f2af843e3', '2026-08-03 15:23:00', '2026-08-03 16:55:00', 5520, 'ca7ee2140ec8ddf614b50b032', p0),
    ('c83d3a7d06d9a4f8e8dbfa143', '2026-08-03 17:22:00', '2026-08-03 18:18:00', 3360, 'ca7ee2140ec8ddf614b50b032', p0),
    ('c6b5f886ba127992898b9f459', '2026-08-03 18:18:00', '2026-08-03 18:48:00', 1800, 'ca7ee2140ec8ddf614b50b032', p0),
    ('caf4d6c9e1a73810175fb5725', '2026-08-03 18:53:00', '2026-08-03 21:07:00', 8040, 'ca7ee2140ec8ddf614b50b032', p0),
    ('c4dea0ee2afda8955135e14f5', '2026-08-04 14:20:00', '2026-08-04 14:58:00', 2280, 'cff52c9f2b3758e04087c0fad', p0),
    ('cf39ffff26caf0347e8d30901', '2026-08-04 15:23:00', '2026-08-04 16:57:00', 5640, 'cff52c9f2b3758e04087c0fad', p0),
    ('ca1739f0a954a815b275f16c9', '2026-08-04 17:16:00', '2026-08-04 18:31:00', 4500, 'cff52c9f2b3758e04087c0fad', p0),
    ('c98e07077bf2a23a9ac9ee95b', '2026-08-04 19:05:00', '2026-08-04 21:06:00', 7260, 'c73e6424fc3d61ec7456bb20a', p0),
    ('caaacccb4a43f012561f695af', '2026-08-04 21:43:00', '2026-08-04 22:39:00', 3360, 'c73e6424fc3d61ec7456bb20a', p0),
    ('c77010abf0f1e63856f13dd0b', '2026-08-05 16:31:28', '2026-08-05 17:00:28', 1740, 'c73e6424fc3d61ec7456bb20a', p0),
    ('c3eec1f2956b2e8ed68ba9db3', '2026-08-05 17:32:00', '2026-08-05 18:16:00', 2640, 'c73e6424fc3d61ec7456bb20a', p0),
    ('ca8f86776030612cf17e71a5b', '2026-08-05 21:18:00', '2026-08-05 22:37:00', 4740, 'c329e908a131582944a7e9bd3', p0),
    ('c09db466583a4f2397ffca629', '2026-08-06 14:29:31', '2026-08-06 15:02:34', 1983, 'c329e908a131582944a7e9bd3', p0),
    ('c002a5b99dae523eccf80409f', '2026-08-06 15:16:40', '2026-08-06 17:05:28', 6528, 'c329e908a131582944a7e9bd3', p0),
    ('c8870c4911b828786664aedf9', '2026-08-06 17:29:34', '2026-08-06 18:18:07', 2913, 'c329e908a131582944a7e9bd3', p0),
    ('c4162da833abe4f0bd6caf58e', '2026-08-10 15:28:27', '2026-08-10 16:34:59', 3992, 'c68a14b000e6dfd5c31c494dc', p0),
    ('c4f37ea6d8d4b9d7e84c3b273', '2026-08-12 15:00:04', '2026-08-12 17:36:36', 9392, 'c11302833095b7142f4117c5e', p0),
    ('c6a2d85ca0c8ee065959bdf11', '2026-08-12 18:18:44', '2026-08-12 19:34:40', 4556, 'c11302833095b7142f4117c5e', p0),
    ('c390e40adbb1032c9efe0c423', '2026-08-12 20:14:11', '2026-08-12 20:46:45', 1954, 'c35b0c1a691298813c7c15b3c', p0),
    ('c2bc1291c6fd2db0c0a804e07', '2026-08-12 21:42:57', '2026-08-12 22:56:17', 4400, 'c35b0c1a691298813c7c15b3c', p0),
    ('c4cff67073913542244b16649', '2026-08-13 14:33:17', '2026-08-13 14:37:42', 265, 'c35b0c1a691298813c7c15b3c', p0),
    ('c7ebb526da6f0f051a72e2277', '2026-08-13 16:49:17', '2026-08-13 16:51:47', 150, 'c35b0c1a691298813c7c15b3c', p0),
    ('c3f5918beeae79560a7ab881d', '2026-08-13 17:34:36', '2026-08-13 20:08:31', 9235, 'c35b0c1a691298813c7c15b3c', p0),
    ('c5e5aeffec83a9b764eb577af', '2026-08-13 20:59:24', '2026-08-13 21:01:08', 104, 'c4a0f72207aa8e7c7094bb4e6', p0),
    ('c220604672084c057753cb032', '2026-08-17 14:27:19', '2026-08-17 15:02:28', 2109, 'c8d88e6165f24662b18152ba7', p0),
    ('c54004440f1f076cdadf02200', '2026-08-17 15:22:17', '2026-08-17 17:03:40', 6083, 'c8d88e6165f24662b18152ba7', p0),
    ('c151ca0d9ed210fc9fadb4dfc', '2026-08-17 17:37:48', '2026-08-17 18:59:43', 4915, 'c8d88e6165f24662b18152ba7', p0),
    ('c49eb24398fef543f77ce07a1', '2026-08-17 19:43:25', '2026-08-17 20:13:52', 1827, 'c138ba5624e7a1d2045b57b4b', p0),
    ('c3b698a066c529ed78251e545', '2026-08-19 14:36:02', '2026-08-19 15:09:32', 2010, 'c1ce2543c9cae7cbc7da0b6ef', p0),
    ('cda91a8221ecdcb82ca9ce35a', '2026-08-20 14:18:32', '2026-08-20 15:25:31', 4019, 'c60fa5d0a862545919e53fef4', p0),
    ('c9c6e4f0c457e64143379435e', '2026-08-20 15:40:17', '2026-08-20 17:30:19', 6602, 'c60fa5d0a862545919e53fef4', p0),
    ('c371b41d0651123374dd4d07e', '2026-08-20 18:51:03', '2026-08-20 21:03:16', 7933, 'c60fa5d0a862545919e53fef4', p0),
    ('c59c58cad6e4b009cbc20ca17', '2026-08-20 21:42:52', '2026-08-20 22:57:29', 4477, 'c7883b67d5d93bc642d955335', p0),
    ('ccad70cb910e75bf004e4f552', '2026-08-21 14:14:28', '2026-08-21 15:01:20', 2812, 'c7883b67d5d93bc642d955335', p0),
    ('c6cdca09791f1edef6a025b25', '2026-08-21 15:18:41', '2026-08-21 17:06:15', 6454, 'c7883b67d5d93bc642d955335', p0),
    ('cd407beae18732038c136ecf5', '2026-08-21 17:36:07', '2026-08-21 18:13:45', 2258, 'c7883b67d5d93bc642d955335', p0),
    ('c513f6c65bb05ecd94155b026', '2026-08-21 18:54:33', '2026-08-21 20:59:24', 7491, 'c7883b67d5d93bc642d955335', p0),
    ('ce9b50b81a27063beae826041', '2026-08-21 21:17:57', '2026-08-21 23:01:39', 6222, 'c5b012f97b3c2c4708b2e81bf', p0),
    ('c2d4eab9dbf7f517e86afa6da', '2026-08-24 14:14:02', '2026-08-24 15:22:56', 4134, 'c87b2a9e00a36294ac8ca6e79', p0),
    ('c51f6b9c48e55bb0f1d4027de', '2026-08-24 15:35:25', '2026-08-24 17:33:14', 7069, 'c87b2a9e00a36294ac8ca6e79', p0),
    ('c11e33df115c4ebb9c326eb91', '2026-08-24 18:04:40', '2026-08-24 18:16:17', 697, 'c87b2a9e00a36294ac8ca6e79', p0),
    ('cfec62b1490cf15aec2fe8ec0', '2026-08-24 18:55:13', '2026-08-24 22:13:47', 11914, 'c87b2a9e00a36294ac8ca6e79', p0),
    ('c2c8fa961a0dd6d7913fb2d0d', '2026-08-24 19:47:59', '2026-08-24 19:57:33', 574, 'c97f7b5c6a5aa76e34c2a31ca', p1),
    ('c30a230a1c245f47265d5640d', '2026-08-24 20:07:46', '2026-08-24 21:00:39', 3173, 'c97f7b5c6a5aa76e34c2a31ca', p1),
    ('c4070a9b72a4a062ae53bcb5d', '2026-08-25 14:31:56', '2026-08-25 14:59:53', 1677, 'c97f7b5c6a5aa76e34c2a31ca', p1),
    ('cece05c7fa045d87a9100a466', '2026-08-25 15:18:44', '2026-08-25 16:14:18', 3334, 'c97f7b5c6a5aa76e34c2a31ca', p1),
    ('c82f4e65164136a08803168a0', '2026-08-25 17:42:14', '2026-08-25 18:48:15', 3961, 'c97f7b5c6a5aa76e34c2a31ca', p1),
    ('cf1a232cc84aa7d3888ea2493', '2026-08-25 18:48:26', '2026-08-25 19:54:38', 3972, 'c97f7b5c6a5aa76e34c2a31ca', p1),
    ('c434d8a1aadb3a0889eb262fb', '2026-08-25 14:22:29', '2026-08-25 14:59:38', 2229, 'c02f767c5da4f5b025a61af2a', p0),
    ('c5ba3392eddaa0d82b7098e7d', '2026-08-25 15:19:02', '2026-08-25 17:01:14', 6132, 'c02f767c5da4f5b025a61af2a', p0),
    ('ccc62fe931c8633b0df689f84', '2026-08-25 18:48:18', '2026-08-25 21:15:08', 8810, 'c02f767c5da4f5b025a61af2a', p0),
    ('c12f58fb64a30b2b542bdce2e', '2026-08-25 20:00:22', '2026-08-25 20:59:51', 3569, 'cc5469bb6b845351480f0da90', p1),
    ('c062a9090e0ea022cfc539bfb', '2026-08-25 21:20:00', '2026-08-25 22:20:00', 3600, 'cc5469bb6b845351480f0da90', p1),
    ('c1cc99e711ab63d7b88afe65e', '2026-08-25 22:36:26', '2026-08-25 22:51:04', 878, 'cc5469bb6b845351480f0da90', p1),
    ('cbd6bf820bad7290475971772', '2026-08-26 15:56:43', '2026-08-26 15:58:10', 87, 'cc5469bb6b845351480f0da90', p1),
    ('c03434d51372eb1709de82947', '2026-08-26 17:35:02', '2026-08-26 18:03:23', 1701, 'cc5469bb6b845351480f0da90', p1),
    ('c61c380eb9b04949c6be3acda', '2026-08-26 14:14:52', '2026-08-26 15:36:50', 4918, 'c091b03f1ae31b24fb02f283a', p0),
    ('c023f40600ce7126093511cb2', '2026-08-26 19:43:30', '2026-08-26 20:55:01', 4291, 'ca97e0d53ea4d149c1ffc6bb1', p1),
    ('c83a20724ed8ba5cbc96d0eb4', '2026-08-26 21:17:00', '2026-08-26 22:40:00', 4980, 'ca97e0d53ea4d149c1ffc6bb1', p1),
    ('ce327d74f1609d77ec097dc72', '2026-08-27 15:17:00', '2026-08-27 15:55:00', 2280, 'ca97e0d53ea4d149c1ffc6bb1', p1),
    ('c096cbf7a55d5934582219e03', '2026-08-27 17:30:57', '2026-08-27 18:13:42', 2565, 'ca97e0d53ea4d149c1ffc6bb1', p1),
    ('c33d57b678816e52f65ed272c', '2026-08-26 19:04:55', '2026-08-26 21:03:00', 7085, 'c1b1646993f92b2029fc93c73', p0),
    ('ca941d0275422279f609812fa', '2026-08-26 21:21:39', '2026-08-26 23:00:44', 5945, 'c1b1646993f92b2029fc93c73', p0),
    ('c20e45147b77484682b8a7b72', '2026-08-27 14:28:05', '2026-08-27 15:03:17', 2112, 'c1b1646993f92b2029fc93c73', p0),
    ('c98b991ad3c2ed6fb52621d28', '2026-08-27 15:18:09', '2026-08-27 16:06:00', 2871, 'c1b1646993f92b2029fc93c73', p0),
    ('c306ff837bce65bea59705451', '2026-08-27 16:37:32', '2026-08-27 17:00:05', 1353, 'c1b1646993f92b2029fc93c73', p0),
    ('c208d9efebeb81bfc60d9c713', '2026-08-27 17:32:42', '2026-08-27 18:16:09', 2607, 'c1b1646993f92b2029fc93c73', p0),
    ('c97ac6144439d4d939ee1f109', '2026-08-27 18:50:45', '2026-08-27 20:56:05', 7520, 'c1b1646993f92b2029fc93c73', p0),
    ('cf164a540541baa160b95cfad', '2026-08-27 21:37:19', '2026-08-27 22:02:30', 1511, 'ca9b3fafef8d0ca058764c56f', p1),
    ('c26fa8f23646374d6105db564', '2026-08-28 15:26:24', '2026-08-28 15:41:27', 903, 'ca9b3fafef8d0ca058764c56f', p1),
    ('c43390b28c04100d101852801', '2026-08-28 15:55:00', '2026-08-28 16:45:13', 3013, 'ca9b3fafef8d0ca058764c56f', p1),
    ('c9c6e9c636dd763157f204fbc', '2026-08-28 17:35:00', '2026-08-28 18:10:00', 2100, 'ca9b3fafef8d0ca058764c56f', p1),
    ('c022d4ec5661883f46c1718c6', '2026-08-28 18:55:00', '2026-08-28 19:37:00', 2520, 'ca9b3fafef8d0ca058764c56f', p1),
    ('c4f28e1e54e692254ce28944b', '2026-08-27 21:17:59', '2026-08-27 22:16:38', 3519, 'c9fae71ad39c8bc23ac152228', p0),
    ('cb24aa9d89dee30674c15dbfc', '2026-08-28 14:26:49', '2026-08-28 15:15:41', 2932, 'c9fae71ad39c8bc23ac152228', p0),
    ('c2a857e13233846e10672d28c', '2026-08-28 15:58:54', '2026-08-28 16:59:47', 3653, 'c9fae71ad39c8bc23ac152228', p0),
    ('c3aa7548689f782798cf218ee', '2026-08-28 17:52:01', '2026-08-28 20:59:11', 11230, 'c9fae71ad39c8bc23ac152228', p0),
    ('cff4d3317e3cdbbf25ef7834d', '2026-08-28 19:48:00', '2026-08-28 20:25:00', 2220, 'c4b755c093d2416cae100bf50', p1),
    ('cc2aed4e67c9a853fb501164e', '2026-08-28 20:40:00', '2026-08-28 21:00:00', 1200, 'c4b755c093d2416cae100bf50', p1),
    ('c17355b23a8a4955b1cd08410', '2026-08-28 21:20:00', '2026-08-28 22:23:00', 3780, 'c4b755c093d2416cae100bf50', p1),
    ('ce03c4b1746c3fee323c69e42', '2026-08-28 22:30:00', '2026-08-28 22:55:00', 1500, 'c4b755c093d2416cae100bf50', p1),
    ('cf87b30bd7ee174cfecc9ebd6', '2026-08-28 21:08:53', '2026-08-28 22:38:54', 5401, 'c6f1bf240cded23dc75445cf3', p0),
    ('cc6b3c2486e3b9bd11e4652c6', '2026-08-31 14:12:00', '2026-08-31 15:00:00', 2880, 'c20d877a14068179039444c75', p1),
    ('c7169fe4db9748c46b6116136', '2026-08-31 15:20:00', '2026-08-31 16:15:00', 3300, 'c20d877a14068179039444c75', p1),
    ('cba24377f276ed61ec9acdec5', '2026-08-31 16:25:00', '2026-08-31 17:06:00', 2460, 'c20d877a14068179039444c75', p1),
    ('c0bb2728346347f20d0f1b18c', '2026-08-31 17:06:00', '2026-08-31 18:05:00', 3540, 'c20d877a14068179039444c75', p1),
    ('cf4b7c3a1f2f73022cace839a', '2026-08-31 22:35:17', '2026-09-01 02:18:17', 13380, 'c20d877a14068179039444c75', p1),
    ('c135874c94551c791cf3f931d', '2026-08-31 14:36:29', '2026-08-31 17:06:56', 9027, 'cee5457c4905fb0f40045ff09', p0),
    ('c8a4630e8eed3761a52e4c5ab', '2026-08-31 17:33:30', '2026-08-31 18:08:37', 2107, 'cee5457c4905fb0f40045ff09', p0),
    ('c032f0d945d792b771be1e1da', '2026-08-31 18:42:05', '2026-08-31 20:10:13', 5288, 'cee5457c4905fb0f40045ff09', p0)
  ON CONFLICT (id) DO NOTHING;
  -- Newer FixFlow versions mark past work as manual entries and record who added them.
  IF EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name = 'TimeLog' AND column_name = 'manual') THEN
    log_ids := ARRAY['cc595ee913fa9ae03d537d26d', 'cbae3bf02ee7c2e7f2af843e3', 'c83d3a7d06d9a4f8e8dbfa143', 'c6b5f886ba127992898b9f459', 'caf4d6c9e1a73810175fb5725', 'c4dea0ee2afda8955135e14f5', 'cf39ffff26caf0347e8d30901', 'ca1739f0a954a815b275f16c9', 'c98e07077bf2a23a9ac9ee95b', 'caaacccb4a43f012561f695af', 'c77010abf0f1e63856f13dd0b', 'c3eec1f2956b2e8ed68ba9db3', 'ca8f86776030612cf17e71a5b', 'c09db466583a4f2397ffca629', 'c002a5b99dae523eccf80409f', 'c8870c4911b828786664aedf9', 'c4162da833abe4f0bd6caf58e', 'c4f37ea6d8d4b9d7e84c3b273', 'c6a2d85ca0c8ee065959bdf11', 'c390e40adbb1032c9efe0c423', 'c2bc1291c6fd2db0c0a804e07', 'c4cff67073913542244b16649', 'c7ebb526da6f0f051a72e2277', 'c3f5918beeae79560a7ab881d', 'c5e5aeffec83a9b764eb577af', 'c220604672084c057753cb032', 'c54004440f1f076cdadf02200', 'c151ca0d9ed210fc9fadb4dfc', 'c49eb24398fef543f77ce07a1', 'c3b698a066c529ed78251e545', 'cda91a8221ecdcb82ca9ce35a', 'c9c6e4f0c457e64143379435e', 'c371b41d0651123374dd4d07e', 'c59c58cad6e4b009cbc20ca17', 'ccad70cb910e75bf004e4f552', 'c6cdca09791f1edef6a025b25', 'cd407beae18732038c136ecf5', 'c513f6c65bb05ecd94155b026', 'ce9b50b81a27063beae826041', 'c2d4eab9dbf7f517e86afa6da', 'c51f6b9c48e55bb0f1d4027de', 'c11e33df115c4ebb9c326eb91', 'cfec62b1490cf15aec2fe8ec0', 'c2c8fa961a0dd6d7913fb2d0d', 'c30a230a1c245f47265d5640d', 'c4070a9b72a4a062ae53bcb5d', 'cece05c7fa045d87a9100a466', 'c82f4e65164136a08803168a0', 'cf1a232cc84aa7d3888ea2493', 'c434d8a1aadb3a0889eb262fb', 'c5ba3392eddaa0d82b7098e7d', 'ccc62fe931c8633b0df689f84', 'c12f58fb64a30b2b542bdce2e', 'c062a9090e0ea022cfc539bfb', 'c1cc99e711ab63d7b88afe65e', 'cbd6bf820bad7290475971772', 'c03434d51372eb1709de82947', 'c61c380eb9b04949c6be3acda', 'c023f40600ce7126093511cb2', 'c83a20724ed8ba5cbc96d0eb4', 'ce327d74f1609d77ec097dc72', 'c096cbf7a55d5934582219e03', 'c33d57b678816e52f65ed272c', 'ca941d0275422279f609812fa', 'c20e45147b77484682b8a7b72', 'c98b991ad3c2ed6fb52621d28', 'c306ff837bce65bea59705451', 'c208d9efebeb81bfc60d9c713', 'c97ac6144439d4d939ee1f109', 'cf164a540541baa160b95cfad', 'c26fa8f23646374d6105db564', 'c43390b28c04100d101852801', 'c9c6e9c636dd763157f204fbc', 'c022d4ec5661883f46c1718c6', 'c4f28e1e54e692254ce28944b', 'cb24aa9d89dee30674c15dbfc', 'c2a857e13233846e10672d28c', 'c3aa7548689f782798cf218ee', 'cff4d3317e3cdbbf25ef7834d', 'cc2aed4e67c9a853fb501164e', 'c17355b23a8a4955b1cd08410', 'ce03c4b1746c3fee323c69e42', 'cf87b30bd7ee174cfecc9ebd6', 'cc6b3c2486e3b9bd11e4652c6', 'c7169fe4db9748c46b6116136', 'cba24377f276ed61ec9acdec5', 'c0bb2728346347f20d0f1b18c', 'cf4b7c3a1f2f73022cace839a', 'c135874c94551c791cf3f931d', 'c8a4630e8eed3761a52e4c5ab', 'c032f0d945d792b771be1e1da'];
    EXECUTE 'UPDATE "TimeLog" SET manual = true, "addedById" = $1, note = $2 WHERE id = ANY($3)'
      USING admin_id, 'Imported from ClickUp time entries - ESP Worldwide LLC (Aug-26)', log_ids;
  END IF;

  INSERT INTO "Activity" (id, action, message, "actorId", "taskId", "createdAt") VALUES
    ('c5f8aa296bfc123d539bcea39', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 3 Aug 2026, 19:20, 5h 57m in 5 time entries, completed 4 Aug 2026, 02:07)', admin_id, 'ca7ee2140ec8ddf614b50b032', '2026-08-03 21:07:00'),
    ('c681ef0982d71353487fd87ad', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 4 Aug 2026, 19:15, 3h 27m in 3 time entries, completed 4 Aug 2026, 23:31)', admin_id, 'cff52c9f2b3758e04087c0fad', '2026-08-04 18:31:00'),
    ('c3c24243dbb516a1652a062c3', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 5 Aug 2026, 00:00, 4h 10m in 4 time entries, completed 5 Aug 2026, 23:16)', admin_id, 'c73e6424fc3d61ec7456bb20a', '2026-08-05 18:16:00'),
    ('ca4a825010a5679ca0512692f', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 6 Aug 2026, 02:13, 4h 29m in 4 time entries, completed 6 Aug 2026, 23:18)', admin_id, 'c329e908a131582944a7e9bd3', '2026-08-06 18:18:07'),
    ('c635ff6523838454e3596c010', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 10 Aug 2026, 20:23, 1h 6m in 1 time entry, completed 10 Aug 2026, 21:34)', admin_id, 'c68a14b000e6dfd5c31c494dc', '2026-08-10 16:34:59'),
    ('c1a5eefb90ed3448debb1ccea', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 12 Aug 2026, 19:55, 3h 52m in 2 time entries, completed 13 Aug 2026, 00:34)', admin_id, 'c11302833095b7142f4117c5e', '2026-08-12 19:34:40'),
    ('cb407a31cc9120dbfc4f1833d', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 13 Aug 2026, 01:09, 4h 26m in 5 time entries, completed 14 Aug 2026, 01:08)', admin_id, 'c35b0c1a691298813c7c15b3c', '2026-08-13 20:08:31'),
    ('c9876ec413a5509746e9e0b8a', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 14 Aug 2026, 01:54, 0h 1m in 1 time entry, completed 14 Aug 2026, 02:01)', admin_id, 'c4a0f72207aa8e7c7094bb4e6', '2026-08-13 21:01:08'),
    ('c8e9283d8edc1ebee2dcd6e2e', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 17 Aug 2026, 19:22, 3h 38m in 3 time entries, completed 17 Aug 2026, 23:59)', admin_id, 'c8d88e6165f24662b18152ba7', '2026-08-17 18:59:43'),
    ('c5d3f847bb54c5c0086218c70', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 18 Aug 2026, 00:38, 0h 30m in 1 time entry, completed 18 Aug 2026, 01:13)', admin_id, 'c138ba5624e7a1d2045b57b4b', '2026-08-17 20:13:52'),
    ('c7ef884c26bfe9b0b8bac8d35', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 19 Aug 2026, 19:31, 0h 33m in 1 time entry, completed 19 Aug 2026, 20:09)', admin_id, 'c1ce2543c9cae7cbc7da0b6ef', '2026-08-19 15:09:32'),
    ('c50c64d168dcf565970080ed6', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 20 Aug 2026, 19:13, 5h 9m in 3 time entries, completed 21 Aug 2026, 02:03)', admin_id, 'c60fa5d0a862545919e53fef4', '2026-08-20 21:03:16'),
    ('c52969617c08afbb8bc09767a', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 21 Aug 2026, 02:37, 6h 31m in 5 time entries, completed 22 Aug 2026, 01:59)', admin_id, 'c7883b67d5d93bc642d955335', '2026-08-21 20:59:24'),
    ('cf004715d272b0ed804da7a04', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 22 Aug 2026, 02:12, 1h 43m in 1 time entry, completed 22 Aug 2026, 04:01)', admin_id, 'c5b012f97b3c2c4708b2e81bf', '2026-08-21 23:01:39'),
    ('cbe0d427cb9d589e69c1e0560', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 24 Aug 2026, 19:09, 6h 36m in 4 time entries, completed 25 Aug 2026, 03:13)', admin_id, 'c87b2a9e00a36294ac8ca6e79', '2026-08-24 22:13:47'),
    ('c2a9f223aa0005ccbb7fa775a', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 25 Aug 2026, 00:42, 4h 38m in 6 time entries, completed 26 Aug 2026, 00:54)', admin_id, 'c97f7b5c6a5aa76e34c2a31ca', '2026-08-25 19:54:38'),
    ('c4c5862378edd065c0425cffe', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 25 Aug 2026, 19:17, 4h 46m in 3 time entries, completed 26 Aug 2026, 02:15)', admin_id, 'c02f767c5da4f5b025a61af2a', '2026-08-25 21:15:08'),
    ('c92cbe356e2eea0f526d96536', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 26 Aug 2026, 00:55, 2h 43m in 5 time entries, completed 26 Aug 2026, 23:03)', admin_id, 'cc5469bb6b845351480f0da90', '2026-08-26 18:03:23'),
    ('c39828503f2b751e548f83c04', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 26 Aug 2026, 19:09, 1h 21m in 1 time entry, completed 26 Aug 2026, 20:36)', admin_id, 'c091b03f1ae31b24fb02f283a', '2026-08-26 15:36:50'),
    ('c9d2a344965159a01c690f44d', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 27 Aug 2026, 00:38, 3h 55m in 4 time entries, completed 27 Aug 2026, 23:13)', admin_id, 'ca97e0d53ea4d149c1ffc6bb1', '2026-08-27 18:13:42'),
    ('c3ed7ca99336b71a27e69005a', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 26 Aug 2026, 23:59, 8h 11m in 7 time entries, completed 28 Aug 2026, 01:56)', admin_id, 'c1b1646993f92b2029fc93c73', '2026-08-27 20:56:05'),
    ('ce640345f9ab3b02cdec8e9e7', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 28 Aug 2026, 02:32, 2h 47m in 5 time entries, completed 29 Aug 2026, 00:37)', admin_id, 'ca9b3fafef8d0ca058764c56f', '2026-08-28 19:37:00'),
    ('c24c46c01a0db4f41f659cdaa', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 28 Aug 2026, 02:12, 5h 55m in 4 time entries, completed 29 Aug 2026, 01:59)', admin_id, 'c9fae71ad39c8bc23ac152228', '2026-08-28 20:59:11'),
    ('cf0740860cc69dfa050e7f04e', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 29 Aug 2026, 00:43, 2h 25m in 4 time entries, completed 29 Aug 2026, 03:55)', admin_id, 'c4b755c093d2416cae100bf50', '2026-08-28 22:55:00'),
    ('c876640d4ee92b33a014f21a6', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 29 Aug 2026, 02:03, 1h 30m in 1 time entry, completed 29 Aug 2026, 03:38)', admin_id, 'c6f1bf240cded23dc75445cf3', '2026-08-28 22:38:54'),
    ('c0d07c57df7321ed5a0837e44', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 31 Aug 2026, 19:07, 7h 6m in 5 time entries, completed 1 Sept 2026, 07:18)', admin_id, 'c20d877a14068179039444c75', '2026-09-01 02:18:17'),
    ('c7adbe9f569d454571254ee57', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 31 Aug 2026, 19:31, 4h 33m in 3 time entries, completed 1 Sept 2026, 01:10)', admin_id, 'cee5457c4905fb0f40045ff09', '2026-08-31 20:10:13')
  ON CONFLICT (id) DO NOTHING;
  INSERT INTO "Activity" (id, action, message, "actorId", "createdAt") VALUES
    ('c03dfda79dfdfd34cd1feee00', 'timesheet.imported', admin_name || ' imported 27 completed tasks (102h 9m) from "ClickUp time entries - ESP Worldwide LLC (Aug-26)"', admin_id, now());
  RAISE NOTICE 'ClickUp time entries - ESP Worldwide LLC (Aug-26): imported 27 tasks and 91 time entries (102h 9m).';
END
$import$;

-- ===== ClickUp time entries - ESP Worldwide LLC (Sep-26): 50 tasks, 251h 3m =====
DO $import$
DECLARE
  admin_id text; admin_name text; admin_domain text; client_id text; gen text; n int; log_ids text[];
  p0 text; p0_name text; p0_team text;
  p1 text; p1_name text; p1_team text;
  p2 text; p2_name text; p2_team text;
  p3 text; p3_name text; p3_team text;
  pr0 text;
BEGIN
  IF EXISTS (SELECT 1 FROM "Activity" WHERE action = 'timesheet.imported' AND message LIKE '%ClickUp time entries - ESP Worldwide LLC (Sep-26)%') THEN
    RAISE NOTICE 'ClickUp time entries - ESP Worldwide LLC (Sep-26): already imported, skipped.'; RETURN;
  END IF;
  SELECT id, name, split_part(email, '@', 2) INTO admin_id, admin_name, admin_domain FROM "User"
    WHERE role = 'ADMIN' AND active ORDER BY "createdAt" LIMIT 1;
  IF admin_id IS NULL THEN RAISE EXCEPTION 'No active admin account found'; END IF;
  SELECT id INTO gen FROM "Channel" WHERE name = 'general' AND kind = 'PUBLIC' LIMIT 1;

  -- People: exact full name, otherwise the only account whose name contains the first name; else a new account.
  SELECT id INTO p0 FROM "User" WHERE lower(name) = lower('Talha Ahmed') ORDER BY "createdAt" LIMIT 1;
  IF p0 IS NULL THEN
    SELECT count(*), min(id) INTO n, p0 FROM "User" WHERE name ILIKE '%Talha%';
    IF n <> 1 THEN p0 := NULL; END IF;
  END IF;
  IF p0 IS NULL THEN
    p0 := 'cf997ced1af3eabbd06a2e948';
    INSERT INTO "User" (id, name, email, "passwordHash", role, active, "createdAt")
      VALUES (p0, 'Talha Ahmed', 'talha.ahmed@' || admin_domain, '$2b$10$34hlt9haD/NRBW9U8pZwAuw50ELlpJgJ/WBIQp9ojunkgWh.Inxrq', 'ACCOUNTS_EXECUTIVE', true, now());
    IF gen IS NOT NULL THEN INSERT INTO "ChannelMember" ("channelId", "userId") VALUES (gen, p0) ON CONFLICT DO NOTHING; END IF;
    INSERT INTO "Activity" (id, action, message, "actorId", "createdAt")
      VALUES ('cced91120203ea11b15cb32a8', 'user.created', admin_name || ' created accounts executive Talha Ahmed (time-sheet import)', admin_id, now())
      ON CONFLICT (id) DO NOTHING;
    RAISE NOTICE 'Created account % for Talha Ahmed: set the real email and a password under Users', 'talha.ahmed@' || admin_domain;
  END IF;
  SELECT name, "teamId" INTO p0_name, p0_team FROM "User" WHERE id = p0;
  SELECT id INTO p1 FROM "User" WHERE lower(name) = lower('Syed Huzaifa Sultan') ORDER BY "createdAt" LIMIT 1;
  IF p1 IS NULL THEN
    SELECT count(*), min(id) INTO n, p1 FROM "User" WHERE name ILIKE '%Huzaifa%';
    IF n <> 1 THEN p1 := NULL; END IF;
  END IF;
  IF p1 IS NULL THEN
    p1 := 'c82758889041ad479edc9c847';
    INSERT INTO "User" (id, name, email, "passwordHash", role, active, "createdAt")
      VALUES (p1, 'Syed Huzaifa Sultan', 'syed.huzaifa.sultan@' || admin_domain, '$2b$10$34hlt9haD/NRBW9U8pZwAuw50ELlpJgJ/WBIQp9ojunkgWh.Inxrq', 'ACCOUNTS_EXECUTIVE', true, now());
    IF gen IS NOT NULL THEN INSERT INTO "ChannelMember" ("channelId", "userId") VALUES (gen, p1) ON CONFLICT DO NOTHING; END IF;
    INSERT INTO "Activity" (id, action, message, "actorId", "createdAt")
      VALUES ('c72cbfbb8b6f1a8ed38502d68', 'user.created', admin_name || ' created accounts executive Syed Huzaifa Sultan (time-sheet import)', admin_id, now())
      ON CONFLICT (id) DO NOTHING;
    RAISE NOTICE 'Created account % for Syed Huzaifa Sultan: set the real email and a password under Users', 'syed.huzaifa.sultan@' || admin_domain;
  END IF;
  SELECT name, "teamId" INTO p1_name, p1_team FROM "User" WHERE id = p1;
  SELECT id INTO p2 FROM "User" WHERE lower(name) = lower('Saad Khan') ORDER BY "createdAt" LIMIT 1;
  IF p2 IS NULL THEN
    SELECT count(*), min(id) INTO n, p2 FROM "User" WHERE name ILIKE '%Saad%';
    IF n <> 1 THEN p2 := NULL; END IF;
  END IF;
  IF p2 IS NULL THEN
    p2 := 'c50672823db0c4ef3ab610fe2';
    INSERT INTO "User" (id, name, email, "passwordHash", role, active, "createdAt")
      VALUES (p2, 'Saad Khan', 'saad.khan@' || admin_domain, '$2b$10$34hlt9haD/NRBW9U8pZwAuw50ELlpJgJ/WBIQp9ojunkgWh.Inxrq', 'ACCOUNTS_EXECUTIVE', true, now());
    IF gen IS NOT NULL THEN INSERT INTO "ChannelMember" ("channelId", "userId") VALUES (gen, p2) ON CONFLICT DO NOTHING; END IF;
    INSERT INTO "Activity" (id, action, message, "actorId", "createdAt")
      VALUES ('cb1daac72eb10d8877c0d4a84', 'user.created', admin_name || ' created accounts executive Saad Khan (time-sheet import)', admin_id, now())
      ON CONFLICT (id) DO NOTHING;
    RAISE NOTICE 'Created account % for Saad Khan: set the real email and a password under Users', 'saad.khan@' || admin_domain;
  END IF;
  SELECT name, "teamId" INTO p2_name, p2_team FROM "User" WHERE id = p2;
  SELECT id INTO p3 FROM "User" WHERE lower(name) = lower('Ayesha Chen') ORDER BY "createdAt" LIMIT 1;
  IF p3 IS NULL THEN
    SELECT count(*), min(id) INTO n, p3 FROM "User" WHERE name ILIKE '%Ayesha%';
    IF n <> 1 THEN p3 := NULL; END IF;
  END IF;
  IF p3 IS NULL THEN
    p3 := 'c5ac46fa020e1c15bec848ec3';
    INSERT INTO "User" (id, name, email, "passwordHash", role, active, "createdAt")
      VALUES (p3, 'Ayesha Chen', 'ayesha.chen@' || admin_domain, '$2b$10$34hlt9haD/NRBW9U8pZwAuw50ELlpJgJ/WBIQp9ojunkgWh.Inxrq', 'ACCOUNTS_EXECUTIVE', true, now());
    IF gen IS NOT NULL THEN INSERT INTO "ChannelMember" ("channelId", "userId") VALUES (gen, p3) ON CONFLICT DO NOTHING; END IF;
    INSERT INTO "Activity" (id, action, message, "actorId", "createdAt")
      VALUES ('ca9b5168c579c14aad2148b18', 'user.created', admin_name || ' created accounts executive Ayesha Chen (time-sheet import)', admin_id, now())
      ON CONFLICT (id) DO NOTHING;
    RAISE NOTICE 'Created account % for Ayesha Chen: set the real email and a password under Users', 'ayesha.chen@' || admin_domain;
  END IF;
  SELECT name, "teamId" INTO p3_name, p3_team FROM "User" WHERE id = p3;

  -- Client (an existing ESP client is reused) and projects
  SELECT id INTO client_id FROM "Client" WHERE lower(name) = lower('ESP Group') ORDER BY "createdAt" LIMIT 1;
  IF client_id IS NULL THEN SELECT id INTO client_id FROM "Client" WHERE name ~* '^esp\M' ORDER BY "createdAt" LIMIT 1; END IF;
  IF client_id IS NULL THEN
    client_id := 'c68637e15dc9ab47080df08e7';
    INSERT INTO "Client" (id, name, description, "createdAt") VALUES (client_id, 'ESP Group', 'Multi-entity bookkeeping, intercompany reconciliation and financial statements. Entities: PBDC, Gobblin Sales (GS), Negrin Digital, Devonish, Refinement, RSS, ESP Medicinal, ESP Worldwide, EyeSpot, 2 Spot.', now());
  END IF;
  SELECT id INTO pr0 FROM "Project" WHERE "clientId" = client_id AND name = 'September 2026 – Bank & credit card statement processing (ESP Worldwide LLC)' LIMIT 1;
  IF pr0 IS NULL THEN
    pr0 := 'c67004d9e411e9070990b78d4';
    INSERT INTO "Project" (id, name, description, "clientId", "managerId", "createdAt")
      VALUES (pr0, 'September 2026 – Bank & credit card statement processing (ESP Worldwide LLC)', 'ESP Worldwide LLC one-time project: processing staggered bank and credit card statements into clean Excel files, from annual summaries to monthly breakdowns, with review. Period: 1–30 Sep 2026.', client_id, (SELECT "managerId" FROM "Client" WHERE id = client_id), now());
  END IF;

  INSERT INTO "Task" (id, title, description, notes, status, priority, "dueDate", "startedAt", "completedAt", "totalSeconds",
    "finalNotes", "dueReminderSent", "createdAt", "updatedAt", "creatorId", "assigneeId", "teamId", "clientId", "projectId") VALUES
    ('c951473e88fed560a6f27766f', 'Review – bank & credit card statement processing (ESP Worldwide LLC)', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Tuesday, 1 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Review (ClickUp task "Review", ESP Worldwide LLC one-time project).', 'Timesheet ref: ESP-TS-20260901-SK-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26)', 'COMPLETED', 'MEDIUM', '2026-09-01 18:59:00', '2026-08-31 19:05:00', '2026-08-31 20:17:19', 4339, 'Completed for the day: 1 time entry, 1h 12m logged.', true, '2026-08-31 19:00:00', '2026-08-31 20:17:19', admin_id, p2, p2_team, client_id, pr0),
    ('caf08cb8233494aac96305336', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Tuesday, 1 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260901-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-01 18:59:00', '2026-08-31 19:12:48', '2026-09-01 20:17:19', 23167, 'Completed for the day: 14 time entries, 6h 26m logged.', true, '2026-08-31 19:07:48', '2026-09-01 20:17:19', admin_id, p1, p1_team, client_id, pr0),
    ('c2766799403d301a6b1dd6fd2', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Tuesday, 1 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260901-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-01 18:59:00', '2026-08-31 20:10:13', '2026-09-01 21:02:32', 23407, 'Completed for the day: 8 time entries, 6h 30m logged.', true, '2026-08-31 20:05:13', '2026-09-01 21:02:32', admin_id, p0, p0_team, client_id, pr0),
    ('cbe930b9a93f64dc0b72aa988', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Wednesday, 2 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260902-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-02 18:59:00', '2026-09-01 20:17:19', '2026-09-02 21:45:06', 23692, 'Completed for the day: 8 time entries, 6h 34m logged.', true, '2026-09-01 20:12:19', '2026-09-02 21:45:06', admin_id, p1, p1_team, client_id, pr0),
    ('c2c24ec90489de6308939d5c8', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Wednesday, 2 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260902-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-02 18:59:00', '2026-09-01 21:32:32', '2026-09-02 19:24:45', 17405, 'Completed for the day: 6 time entries, 4h 50m logged.', true, '2026-09-01 21:27:32', '2026-09-02 19:24:45', admin_id, p0, p0_team, client_id, pr0),
    ('cd7c0edfef4645f2f4671422f', 'Review – bank & credit card statement processing (ESP Worldwide LLC)', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Thursday, 3 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Review (ClickUp task "Review", ESP Worldwide LLC one-time project).', 'Timesheet ref: ESP-TS-20260903-SK-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26)', 'COMPLETED', 'MEDIUM', '2026-09-03 18:59:00', '2026-09-02 19:15:00', '2026-09-03 01:27:58', 22378, 'Completed for the day: 2 time entries, 6h 12m logged.', true, '2026-09-02 19:10:00', '2026-09-03 01:27:58', admin_id, p2, p2_team, client_id, pr0),
    ('c604511ae7fddb86b3013b52f', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Thursday, 3 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260903-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-03 18:59:00', '2026-09-02 21:45:06', '2026-09-03 03:37:19', 20505, 'Completed for the day: 7 time entries, 5h 41m logged.', true, '2026-09-02 21:40:06', '2026-09-03 03:37:19', admin_id, p1, p1_team, client_id, pr0),
    ('cfebf043ad2ff0cda734e3ece', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Thursday, 3 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260903-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-03 18:59:00', '2026-09-02 19:32:15', '2026-09-03 19:08:24', 22632, 'Completed for the day: 8 time entries, 6h 17m logged.', true, '2026-09-02 19:27:15', '2026-09-03 19:08:24', admin_id, p0, p0_team, client_id, pr0),
    ('c178c5b2d45c5ce3d9b47b9bd', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Friday, 4 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260904-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-04 18:59:00', '2026-09-04 14:15:00', '2026-09-04 18:48:00', 14040, 'Completed for the day: 3 time entries, 3h 54m logged.', true, '2026-09-04 14:10:00', '2026-09-04 18:48:00', admin_id, p1, p1_team, client_id, pr0),
    ('cfeb7066d9f1ec09b04e7a7d6', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Friday, 4 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260904-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-04 18:59:00', '2026-09-04 14:05:14', '2026-09-04 17:05:08', 9256, 'Completed for the day: 2 time entries, 2h 34m logged.', true, '2026-09-04 14:00:14', '2026-09-04 17:05:08', admin_id, p0, p0_team, client_id, pr0),
    ('ccc82bef8b4b12769d6b64598', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Saturday, 5 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260905-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-05 18:59:00', '2026-09-04 19:07:00', '2026-09-04 19:53:00', 2760, 'Completed for the day: 1 time entry, 0h 46m logged.', true, '2026-09-04 19:02:00', '2026-09-04 19:53:00', admin_id, p1, p1_team, client_id, pr0),
    ('c2477272aaaef97e9d47c0518', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Monday, 7 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260907-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-07 18:59:00', '2026-09-07 18:19:50', '2026-09-07 18:30:18', 628, 'Completed for the day: 1 time entry, 0h 10m logged.', true, '2026-09-07 18:14:50', '2026-09-07 18:30:18', admin_id, p0, p0_team, client_id, pr0),
    ('ce55cd18eb9b15e4a1563f80e', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Tuesday, 8 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260908-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-08 18:59:00', '2026-09-07 19:13:00', '2026-09-07 22:00:00', 10020, 'Completed for the day: 1 time entry, 2h 47m logged.', true, '2026-09-07 19:08:00', '2026-09-07 22:00:00', admin_id, p1, p1_team, client_id, pr0),
    ('c9582a878d7a0be045cff5bf5', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Tuesday, 8 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260908-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-08 18:59:00', '2026-09-07 19:22:52', '2026-09-08 20:50:49', 16274, 'Completed for the day: 5 time entries, 4h 31m logged.', true, '2026-09-07 19:17:52', '2026-09-08 20:50:49', admin_id, p0, p0_team, client_id, pr0),
    ('cedc338a161cbe420d170d107', 'Review – bank & credit card statement processing (ESP Worldwide LLC)', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Wednesday, 9 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Review (ClickUp task "Review", ESP Worldwide LLC one-time project).', 'Timesheet ref: ESP-TS-20260909-SK-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26)', 'COMPLETED', 'MEDIUM', '2026-09-09 18:59:00', '2026-09-08 19:23:00', '2026-09-08 23:05:39', 13359, 'Completed for the day: 1 time entry, 3h 42m logged.', true, '2026-09-08 19:18:00', '2026-09-08 23:05:39', admin_id, p2, p2_team, client_id, pr0),
    ('ce19f1c622d93086f5aa144d5', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Wednesday, 9 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260909-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-09 18:59:00', '2026-09-08 19:13:00', '2026-09-09 01:11:00', 21480, 'Completed for the day: 1 time entry, 5h 58m logged.', true, '2026-09-08 19:08:00', '2026-09-09 01:11:00', admin_id, p1, p1_team, client_id, pr0),
    ('c4c8265749ff43c643f98fff9', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Wednesday, 9 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260909-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-09 18:59:00', '2026-09-08 21:19:42', '2026-09-09 21:40:00', 25636, 'Completed for the day: 8 time entries, 7h 07m logged.', true, '2026-09-08 21:14:42', '2026-09-09 21:40:00', admin_id, p0, p0_team, client_id, pr0),
    ('c3fcf7959093b4d0dbff12e43', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Thursday, 10 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260910-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-10 18:59:00', '2026-09-10 18:53:54', '2026-09-10 19:18:44', 1490, 'Completed for the day: 1 time entry, 0h 24m logged.', true, '2026-09-10 18:48:54', '2026-09-10 19:18:44', admin_id, p0, p0_team, client_id, pr0),
    ('c658ade1b39d90fc4f1348c2e', 'Review – bank & credit card statement processing (ESP Worldwide LLC)', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Friday, 11 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Review (ClickUp task "Review", ESP Worldwide LLC one-time project).', 'Timesheet ref: ESP-TS-20260911-SK-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26)', 'COMPLETED', 'MEDIUM', '2026-09-11 18:59:00', '2026-09-10 20:14:00', '2026-09-11 00:30:00', 15360, 'Completed for the day: 1 time entry, 4h 16m logged.', true, '2026-09-10 20:09:00', '2026-09-11 00:30:00', admin_id, p2, p2_team, client_id, pr0),
    ('c409eddc5e1113f92d819e59e', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Friday, 11 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260911-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-11 18:59:00', '2026-09-10 19:14:00', '2026-09-11 00:34:00', 19200, 'Completed for the day: 1 time entry, 5h 20m logged.', true, '2026-09-10 19:09:00', '2026-09-11 00:34:00', admin_id, p1, p1_team, client_id, pr0),
    ('c4638211430fc249e9b6d86ca', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Friday, 11 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260911-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-11 18:59:00', '2026-09-11 14:04:47', '2026-09-11 21:34:46', 23336, 'Completed for the day: 3 time entries, 6h 28m logged.', true, '2026-09-11 13:59:47', '2026-09-11 21:34:46', admin_id, p0, p0_team, client_id, pr0),
    ('c5e11857edf709f2a734b9944', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Saturday, 12 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260912-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-12 18:59:00', '2026-09-11 21:34:46', '2026-09-12 01:26:24', 13898, 'Completed for the day: 1 time entry, 3h 51m logged.', true, '2026-09-11 21:29:46', '2026-09-12 01:26:24', admin_id, p0, p0_team, client_id, pr0),
    ('c7f4af4e882c2bfcfeae6d7c2', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Monday, 14 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260914-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-14 18:59:00', '2026-09-13 19:20:00', '2026-09-14 18:02:58', 23137, 'Completed for the day: 5 time entries, 6h 25m logged.', true, '2026-09-13 19:15:00', '2026-09-14 18:02:58', admin_id, p1, p1_team, client_id, pr0),
    ('cb4ed1a418b9f3395403d24f1', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Monday, 14 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260914-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-14 18:59:00', '2026-09-14 12:33:42', '2026-09-14 22:35:33', 24604, 'Completed for the day: 6 time entries, 6h 50m logged.', true, '2026-09-14 12:28:42', '2026-09-14 22:35:33', admin_id, p0, p0_team, client_id, pr0),
    ('c3566895685b11304acd00564', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Tuesday, 15 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260915-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-15 18:59:00', '2026-09-14 19:21:00', '2026-09-14 22:38:00', 11820, 'Completed for the day: 1 time entry, 3h 17m logged.', true, '2026-09-14 19:16:00', '2026-09-14 22:38:00', admin_id, p1, p1_team, client_id, pr0),
    ('c9103934afb9c001aa18201ad', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Tuesday, 15 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260915-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-15 18:59:00', '2026-09-14 20:07:34', '2026-09-15 18:10:50', 9763, 'Completed for the day: 3 time entries, 2h 42m logged.', true, '2026-09-14 20:02:34', '2026-09-15 18:10:50', admin_id, p0, p0_team, client_id, pr0),
    ('c6275891e86c70419f4e223e7', 'Review – bank & credit card statement processing (ESP Worldwide LLC)', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Wednesday, 16 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Review (ClickUp task "Review", ESP Worldwide LLC one-time project).', 'Timesheet ref: ESP-TS-20260916-SK-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26)', 'COMPLETED', 'MEDIUM', '2026-09-16 18:59:00', '2026-09-15 19:02:00', '2026-09-16 02:09:00', 25620, 'Completed for the day: 1 time entry, 7h 07m logged.', true, '2026-09-15 18:57:00', '2026-09-16 02:09:00', admin_id, p2, p2_team, client_id, pr0),
    ('ce0238e09ac0a0f33f39147c4', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Wednesday, 16 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260916-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-16 18:59:00', '2026-09-15 19:22:00', '2026-09-16 00:09:00', 17220, 'Completed for the day: 1 time entry, 4h 47m logged.', true, '2026-09-15 19:17:00', '2026-09-16 00:09:00', admin_id, p1, p1_team, client_id, pr0),
    ('c69f58f0559764b6e035f9854', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Wednesday, 16 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260916-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-16 18:59:00', '2026-09-15 19:10:52', '2026-09-16 21:05:31', 30589, 'Completed for the day: 8 time entries, 8h 29m logged.', true, '2026-09-15 19:05:52', '2026-09-16 21:05:31', admin_id, p0, p0_team, client_id, pr0),
    ('c85aa0e7b5511ffc07d1010a0', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Thursday, 17 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260917-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-17 18:59:00', '2026-09-17 12:00:37', '2026-09-17 21:08:17', 21901, 'Completed for the day: 5 time entries, 6h 05m logged.', true, '2026-09-17 11:55:37', '2026-09-17 21:08:17', admin_id, p0, p0_team, client_id, pr0),
    ('c443329f24075b2f9f5b2666c', 'Review – bank & credit card statement processing (ESP Worldwide LLC)', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Friday, 18 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Review (ClickUp task "Review", ESP Worldwide LLC one-time project).', 'Timesheet ref: ESP-TS-20260918-SK-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26)', 'COMPLETED', 'MEDIUM', '2026-09-18 18:59:00', '2026-09-18 15:54:20', '2026-09-18 22:09:00', 22480, 'Completed for the day: 1 time entry, 6h 14m logged.', true, '2026-09-18 15:49:20', '2026-09-18 22:09:00', admin_id, p2, p2_team, client_id, pr0),
    ('cee941ec580bc9de03df7d0e6', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Friday, 18 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260918-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-18 18:59:00', '2026-09-17 21:25:00', '2026-09-18 23:03:09', 35983, 'Completed for the day: 7 time entries, 9h 59m logged.', true, '2026-09-17 21:20:00', '2026-09-18 23:03:09', admin_id, p0, p0_team, client_id, pr0),
    ('c006ca0b0e833eddff9852163', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Monday, 21 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260921-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-21 18:59:00', '2026-09-21 12:19:12', '2026-09-21 13:29:07', 4195, 'Completed for the day: 1 time entry, 1h 09m logged.', true, '2026-09-21 12:14:12', '2026-09-21 13:29:07', admin_id, p0, p0_team, client_id, pr0),
    ('cf800bbfce3c7087b8cdeddd3', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Tuesday, 22 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260922-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-22 18:59:00', '2026-09-21 19:22:00', '2026-09-22 00:29:00', 18420, 'Completed for the day: 1 time entry, 5h 07m logged.', true, '2026-09-21 19:17:00', '2026-09-22 00:29:00', admin_id, p1, p1_team, client_id, pr0),
    ('ca49473eb446364c3f371268a', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Tuesday, 22 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260922-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-22 18:59:00', '2026-09-21 19:15:00', '2026-09-22 20:59:50', 44692, 'Completed for the day: 8 time entries, 12h 24m logged.', true, '2026-09-21 19:10:00', '2026-09-22 20:59:50', admin_id, p0, p0_team, client_id, pr0),
    ('c554dfe0557da57bbd8f5ef29', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Wednesday, 23 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260923-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-23 18:59:00', '2026-09-22 19:23:00', '2026-09-23 00:00:00', 16620, 'Completed for the day: 1 time entry, 4h 37m logged.', true, '2026-09-22 19:18:00', '2026-09-23 00:00:00', admin_id, p1, p1_team, client_id, pr0),
    ('cf9828a41722571d4b301cefc', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Wednesday, 23 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260923-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-23 18:59:00', '2026-09-23 12:21:04', '2026-09-23 19:31:03', 20706, 'Completed for the day: 5 time entries, 5h 45m logged.', true, '2026-09-23 12:16:04', '2026-09-23 19:31:03', admin_id, p0, p0_team, client_id, pr0),
    ('c5932f004645c4a51e2d2d566', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Thursday, 24 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260924-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-24 18:59:00', '2026-09-23 20:52:59', '2026-09-24 22:55:08', 18203, 'Completed for the day: 3 time entries, 5h 03m logged.', true, '2026-09-23 20:47:59', '2026-09-24 22:55:08', admin_id, p1, p1_team, client_id, pr0),
    ('cb08eb5644ae67c57949968c3', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Thursday, 24 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260924-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-24 18:59:00', '2026-09-23 20:46:41', '2026-09-24 21:20:27', 29975, 'Completed for the day: 9 time entries, 8h 19m logged.', true, '2026-09-23 20:41:41', '2026-09-24 21:20:27', admin_id, p0, p0_team, client_id, pr0),
    ('cabea783cc628ba15727239fa', 'Review – bank & credit card statement processing (ESP Worldwide LLC)', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Friday, 25 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Review (ClickUp task "Review", ESP Worldwide LLC one-time project).', 'Timesheet ref: ESP-TS-20260925-AC-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26)', 'COMPLETED', 'MEDIUM', '2026-09-25 18:59:00', '2026-09-24 20:45:20', '2026-09-25 02:29:35', 20655, 'Completed for the day: 1 time entry, 5h 44m logged.', true, '2026-09-24 20:40:20', '2026-09-25 02:29:35', admin_id, p3, p3_team, client_id, pr0),
    ('c8e6cd8734cbbedd163ca0798', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Friday, 25 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260925-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-25 18:59:00', '2026-09-24 22:55:08', '2026-09-25 05:17:53', 22965, 'Completed for the day: 3 time entries, 6h 22m logged.', true, '2026-09-24 22:50:08', '2026-09-25 05:17:53', admin_id, p1, p1_team, client_id, pr0),
    ('cec2194e2588732219a5e0100', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Friday, 25 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260925-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-25 18:59:00', '2026-09-25 12:13:42', '2026-09-25 20:05:14', 22413, 'Completed for the day: 6 time entries, 6h 13m logged.', true, '2026-09-25 12:08:42', '2026-09-25 20:05:14', admin_id, p0, p0_team, client_id, pr0),
    ('c252efba9952def53cc48ff7b', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Saturday, 26 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260926-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-26 18:59:00', '2026-09-25 20:12:38', '2026-09-25 21:25:31', 4373, 'Completed for the day: 1 time entry, 1h 12m logged.', true, '2026-09-25 20:07:38', '2026-09-25 21:25:31', admin_id, p0, p0_team, client_id, pr0),
    ('c34d480379f5a7634a10db409', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Monday, 28 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260928-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-28 18:59:00', '2026-09-28 15:30:50', '2026-09-28 21:49:19', 18539, 'Completed for the day: 3 time entries, 5h 08m logged.', true, '2026-09-28 15:25:50', '2026-09-28 21:49:19', admin_id, p1, p1_team, client_id, pr0),
    ('c0c7c15a06f85ae516811a210', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Monday, 28 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260928-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-28 18:59:00', '2026-09-28 12:05:47', '2026-09-28 17:23:33', 16080, 'Completed for the day: 4 time entries, 4h 28m logged.', true, '2026-09-28 12:00:47', '2026-09-28 17:23:33', admin_id, p0, p0_team, client_id, pr0),
    ('c02d1c33a6d0abf0408298dec', 'Review – bank & credit card statement processing (ESP Worldwide LLC)', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Tuesday, 29 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Review (ClickUp task "Review", ESP Worldwide LLC one-time project).', 'Timesheet ref: ESP-TS-20260929-AC-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26)', 'COMPLETED', 'MEDIUM', '2026-09-29 18:59:00', '2026-09-29 14:17:59', '2026-09-29 17:33:21', 11722, 'Completed for the day: 1 time entry, 3h 15m logged.', true, '2026-09-29 14:12:59', '2026-09-29 17:33:21', admin_id, p3, p3_team, client_id, pr0),
    ('c43a825c262a885bb698618c3', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Tuesday, 29 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260929-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-29 18:59:00', '2026-09-28 21:49:19', '2026-09-29 18:17:38', 18361, 'Completed for the day: 5 time entries, 5h 06m logged.', true, '2026-09-28 21:44:19', '2026-09-29 18:17:38', admin_id, p1, p1_team, client_id, pr0),
    ('ccd711ec30a0c04469c79d2b2', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Tuesday, 29 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260929-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-29 18:59:00', '2026-09-28 19:08:19', '2026-09-29 20:59:47', 28384, 'Completed for the day: 7 time entries, 7h 53m logged.', true, '2026-09-28 19:03:19', '2026-09-29 20:59:47', admin_id, p0, p0_team, client_id, pr0),
    ('c1f3d5afa7067af31ebfc6ee0', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Wednesday, 30 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260930-HS-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-30 18:59:00', '2026-09-29 19:00:00', '2026-09-29 20:45:56', 6275, 'Completed for the day: 2 time entries, 1h 44m logged.', true, '2026-09-29 18:55:00', '2026-09-29 20:45:56', admin_id, p1, p1_team, client_id, pr0),
    ('c9937a7b9e2ef994b386a667b', 'Bank & credit card statement processing – ESP Worldwide LLC', 'Client engagement: ESP Group – ESP Worldwide LLC (one-time project)
Work date: Wednesday, 30 September 2026
Entities: ESP Worldwide
Reviewer: Ayesha Chen

Work:
Processing staggered bank and credit card statements into clean Excel files; deliverable structure from annual summaries to monthly breakdowns.', 'Timesheet ref: ESP-TS-20260930-TA-01
Source: ClickUp time entries - ESP Worldwide LLC (Sep-26), ClickUp task 86ey3z1cd', 'COMPLETED', 'MEDIUM', '2026-09-30 18:59:00', '2026-09-30 12:12:15', '2026-09-30 16:45:39', 13860, 'Completed for the day: 4 time entries, 3h 51m logged.', true, '2026-09-30 12:07:15', '2026-09-30 16:45:39', admin_id, p0, p0_team, client_id, pr0)
  ON CONFLICT (id) DO NOTHING;

  INSERT INTO "TimeLog" (id, "startedAt", "endedAt", seconds, "taskId", "userId") VALUES
    ('c655c337b0af10da3ddb9d11c', '2026-08-31 19:05:00', '2026-08-31 20:17:19', 4339, 'c951473e88fed560a6f27766f', p2),
    ('cc228d8c9c1bce6cc533fb100', '2026-08-31 19:12:48', '2026-08-31 19:58:13', 2725, 'caf08cb8233494aac96305336', p1),
    ('ccbbf34d0a8eb15c8edfb3d7f', '2026-08-31 20:07:09', '2026-08-31 21:00:44', 3215, 'caf08cb8233494aac96305336', p1),
    ('ca376b174d125c8082930ad39', '2026-08-31 21:37:25', '2026-08-31 21:45:38', 493, 'caf08cb8233494aac96305336', p1),
    ('c5d644baaa71cde96b36878c4', '2026-08-31 22:15:48', '2026-08-31 22:23:13', 445, 'caf08cb8233494aac96305336', p1),
    ('c5e4d7abec44e588232add478', '2026-08-31 22:30:24', '2026-08-31 22:35:17', 293, 'caf08cb8233494aac96305336', p1),
    ('c5c7002b3f24b904a3928c073', '2026-09-01 14:30:00', '2026-09-01 14:49:00', 1140, 'caf08cb8233494aac96305336', p1),
    ('c59efc1062ea8d3053cbc9fdb', '2026-09-01 14:50:42', '2026-09-01 15:01:39', 657, 'caf08cb8233494aac96305336', p1),
    ('c6e5904caf5b3560366b56599', '2026-09-01 15:20:23', '2026-09-01 15:39:08', 1125, 'caf08cb8233494aac96305336', p1),
    ('ce05e47fc5ed7e050e57182c7', '2026-09-01 15:41:00', '2026-09-01 16:03:00', 1320, 'caf08cb8233494aac96305336', p1),
    ('ccdafeeff629ba280ea8d18a2', '2026-09-01 16:04:20', '2026-09-01 16:11:42', 442, 'caf08cb8233494aac96305336', p1),
    ('c8169f91c2843865797ee42af', '2026-09-01 16:15:29', '2026-09-01 16:48:40', 1991, 'caf08cb8233494aac96305336', p1),
    ('c29033355f960f6c10ad28fef', '2026-09-01 16:53:04', '2026-09-01 16:59:47', 403, 'caf08cb8233494aac96305336', p1),
    ('c5e58ec85fe3a643149d28e6c', '2026-09-01 17:39:44', '2026-09-01 17:48:22', 518, 'caf08cb8233494aac96305336', p1),
    ('c12ccb6a57d7fcf3c06b359f2', '2026-09-01 17:57:19', '2026-09-01 20:17:19', 8400, 'caf08cb8233494aac96305336', p1),
    ('c80682e5a2dbf50851655ddf6', '2026-08-31 20:10:13', '2026-08-31 20:57:51', 2858, 'c2766799403d301a6b1dd6fd2', p0),
    ('c4808e0c9968dfa0b3284ac9f', '2026-08-31 21:00:34', '2026-08-31 21:01:45', 71, 'c2766799403d301a6b1dd6fd2', p0),
    ('cd452445003ddf56cade3b8ec', '2026-08-31 21:17:44', '2026-08-31 22:45:35', 5271, 'c2766799403d301a6b1dd6fd2', p0),
    ('c708b6815b40b5e36a9dbbb49', '2026-09-01 14:38:18', '2026-09-01 15:03:05', 1487, 'c2766799403d301a6b1dd6fd2', p0),
    ('c4278f521c7625c05ab36de90', '2026-09-01 15:04:56', '2026-09-01 15:12:11', 435, 'c2766799403d301a6b1dd6fd2', p0),
    ('c19842161efc05eb4d64ceb2c', '2026-09-01 16:04:08', '2026-09-01 17:00:24', 3376, 'c2766799403d301a6b1dd6fd2', p0),
    ('c87747287c05cfa3e419f5aee', '2026-09-01 17:36:36', '2026-09-01 18:17:53', 2477, 'c2766799403d301a6b1dd6fd2', p0),
    ('c42d10bf4c674497caab9541a', '2026-09-01 18:58:40', '2026-09-01 21:02:32', 7432, 'c2766799403d301a6b1dd6fd2', p0),
    ('cc07ff5452bef7789c0ce75ba', '2026-09-01 20:17:19', '2026-09-01 21:01:28', 2649, 'cbe930b9a93f64dc0b72aa988', p1),
    ('c32f832cc3b59c0a26b81abca', '2026-09-01 21:33:53', '2026-09-01 22:04:05', 1812, 'cbe930b9a93f64dc0b72aa988', p1),
    ('cb325df1f36d9b33a9a942425', '2026-09-01 22:06:15', '2026-09-01 22:17:50', 695, 'cbe930b9a93f64dc0b72aa988', p1),
    ('c63919ac4ea34116f8d44f3c9', '2026-09-01 22:17:50', '2026-09-01 23:26:22', 4112, 'cbe930b9a93f64dc0b72aa988', p1),
    ('c1dd98c3b0348ca9a2b85bf3f', '2026-09-02 14:33:58', '2026-09-02 15:02:15', 1697, 'cbe930b9a93f64dc0b72aa988', p1),
    ('c5fcf18292d09f838c9638fc8', '2026-09-02 15:20:59', '2026-09-02 15:57:50', 2211, 'cbe930b9a93f64dc0b72aa988', p1),
    ('cd8d14a0ac731caf595dfa92a', '2026-09-02 16:27:03', '2026-09-02 16:32:19', 316, 'cbe930b9a93f64dc0b72aa988', p1),
    ('ce2cecb3c5416ad643a6ee567', '2026-09-02 18:55:06', '2026-09-02 21:45:06', 10200, 'cbe930b9a93f64dc0b72aa988', p1),
    ('cb55d29ab628901875159d162', '2026-09-01 21:32:32', '2026-09-01 22:32:04', 3572, 'c2c24ec90489de6308939d5c8', p0),
    ('c0d063cfb88d54d7655aed9cb', '2026-09-01 22:32:04', '2026-09-01 23:27:04', 3300, 'c2c24ec90489de6308939d5c8', p0),
    ('c8027607167ba6d2addfe058e', '2026-09-02 14:30:17', '2026-09-02 15:02:42', 1945, 'c2c24ec90489de6308939d5c8', p0),
    ('cf2ab1dc5bbe4ab8ad8a86301', '2026-09-02 15:24:12', '2026-09-02 16:44:17', 4805, 'c2c24ec90489de6308939d5c8', p0),
    ('c50475d09349b068ccd0eed1d', '2026-09-02 17:34:42', '2026-09-02 17:56:22', 1300, 'c2c24ec90489de6308939d5c8', p0),
    ('cc4754fac55a1ceb9e67a8689', '2026-09-02 18:43:22', '2026-09-02 19:24:45', 2483, 'c2c24ec90489de6308939d5c8', p0),
    ('c9e02fba7a801738a68faf15b', '2026-09-02 19:15:00', '2026-09-02 22:27:19', 11539, 'cd7c0edfef4645f2f4671422f', p2),
    ('cb9510d7d04a975d32d56adc2', '2026-09-02 22:27:19', '2026-09-03 01:27:58', 10839, 'cd7c0edfef4645f2f4671422f', p2),
    ('c3cb22068c12839285c31a5c9', '2026-09-02 21:45:06', '2026-09-02 22:02:59', 1073, 'c604511ae7fddb86b3013b52f', p1),
    ('c2a3fd2a85d7eb82d4c1b753c', '2026-09-02 22:02:59', '2026-09-02 22:05:16', 137, 'c604511ae7fddb86b3013b52f', p1),
    ('c74774c2dc5df605f914b51b2', '2026-09-02 22:07:54', '2026-09-02 22:13:40', 346, 'c604511ae7fddb86b3013b52f', p1),
    ('ce44e53ab0839ded2e6ae4480', '2026-09-02 22:16:43', '2026-09-02 22:27:00', 617, 'c604511ae7fddb86b3013b52f', p1),
    ('c4594332c71516c9d8234eb19', '2026-09-02 22:31:47', '2026-09-03 02:41:47', 15000, 'c604511ae7fddb86b3013b52f', p1),
    ('c88d4a6c84339d9416ecdabb6', '2026-09-03 02:41:47', '2026-09-03 03:04:22', 1355, 'c604511ae7fddb86b3013b52f', p1),
    ('c10a3adb640ef55f002051b19', '2026-09-03 03:04:22', '2026-09-03 03:37:19', 1977, 'c604511ae7fddb86b3013b52f', p1),
    ('c7f642e40c14c56c56fef75f4', '2026-09-02 19:32:15', '2026-09-02 20:08:04', 2149, 'cfebf043ad2ff0cda734e3ece', p0),
    ('cc2116a55905b5c6bdd92c365', '2026-09-02 20:19:07', '2026-09-02 20:27:37', 510, 'cfebf043ad2ff0cda734e3ece', p0),
    ('cd44f529d3d06d0636409eb11', '2026-09-02 20:37:33', '2026-09-02 21:00:29', 1376, 'cfebf043ad2ff0cda734e3ece', p0),
    ('c600745fec4f8db8fbda9f7b6', '2026-09-02 21:17:34', '2026-09-02 22:52:17', 5683, 'cfebf043ad2ff0cda734e3ece', p0),
    ('c7c66cf0d864f56c861f4e1f9', '2026-09-03 14:04:47', '2026-09-03 15:02:40', 3473, 'cfebf043ad2ff0cda734e3ece', p0),
    ('c31a4f600951163070c2dee00', '2026-09-03 15:20:06', '2026-09-03 17:02:41', 6155, 'cfebf043ad2ff0cda734e3ece', p0),
    ('ce8a502a84f79d2c4aa1cc10a', '2026-09-03 17:32:28', '2026-09-03 18:16:07', 2619, 'cfebf043ad2ff0cda734e3ece', p0),
    ('c6f8e164fa09cbb1ffc0a419a', '2026-09-03 18:57:17', '2026-09-03 19:08:24', 667, 'cfebf043ad2ff0cda734e3ece', p0),
    ('cb493a4b9860f8dcba2d8cde3', '2026-09-04 14:15:00', '2026-09-04 16:35:00', 8400, 'c178c5b2d45c5ce3d9b47b9bd', p1),
    ('ce1fd5bcc29328eff8b2aaef6', '2026-09-04 16:42:00', '2026-09-04 16:58:00', 960, 'c178c5b2d45c5ce3d9b47b9bd', p1),
    ('c097cbe9bed8438931fdf1ac2', '2026-09-04 17:30:00', '2026-09-04 18:48:00', 4680, 'c178c5b2d45c5ce3d9b47b9bd', p1),
    ('c3bafe4a77289a880d5429026', '2026-09-04 14:05:14', '2026-09-04 15:05:14', 3600, 'cfeb7066d9f1ec09b04e7a7d6', p0),
    ('c6689c379a9e0b52ddf6f64f7', '2026-09-04 15:30:52', '2026-09-04 17:05:08', 5656, 'cfeb7066d9f1ec09b04e7a7d6', p0),
    ('c6f33c14ea2373ad394c86dbe', '2026-09-04 19:07:00', '2026-09-04 19:53:00', 2760, 'ccc82bef8b4b12769d6b64598', p1),
    ('c9fa546a8b38c1b5d7fe54856', '2026-09-07 18:19:50', '2026-09-07 18:30:18', 628, 'c2477272aaaef97e9d47c0518', p0),
    ('ceecafd9439bcd1611026421d', '2026-09-07 19:13:00', '2026-09-07 22:00:00', 10020, 'ce55cd18eb9b15e4a1563f80e', p1),
    ('cad74e189fdba0d08453660c4', '2026-09-07 19:22:52', '2026-09-07 19:29:56', 424, 'c9582a878d7a0be045cff5bf5', p0),
    ('cd0482f583a9498d6f157b6c2', '2026-09-08 12:31:15', '2026-09-08 13:55:15', 5040, 'c9582a878d7a0be045cff5bf5', p0),
    ('cd1afe28466dc677893f14e80', '2026-09-08 16:39:18', '2026-09-08 17:03:59', 1481, 'c9582a878d7a0be045cff5bf5', p0),
    ('c6613be6d30c675df434170f0', '2026-09-08 17:28:25', '2026-09-08 18:00:54', 1949, 'c9582a878d7a0be045cff5bf5', p0),
    ('c61a730b82da196f59853038e', '2026-09-08 18:47:49', '2026-09-08 20:50:49', 7380, 'c9582a878d7a0be045cff5bf5', p0),
    ('c73bdb175466ec6c1b726c364', '2026-09-08 19:23:00', '2026-09-08 23:05:39', 13359, 'cedc338a161cbe420d170d107', p2),
    ('c44a260e293daf669c26aaa27', '2026-09-08 19:13:00', '2026-09-09 01:11:00', 21480, 'ce19f1c622d93086f5aa144d5', p1),
    ('c70395c38e6ef0cc6ce775412', '2026-09-08 21:19:42', '2026-09-08 21:30:22', 640, 'c4c8265749ff43c643f98fff9', p0),
    ('c932119736b7c2e32a4caf0f5', '2026-09-08 22:41:07', '2026-09-08 23:00:59', 1192, 'c4c8265749ff43c643f98fff9', p0),
    ('cb4b0efa0a9988e80c351c818', '2026-09-09 12:32:33', '2026-09-09 12:34:39', 126, 'c4c8265749ff43c643f98fff9', p0),
    ('c14ed0c1a014b065168166367', '2026-09-09 13:14:59', '2026-09-09 13:36:41', 1302, 'c4c8265749ff43c643f98fff9', p0),
    ('c01f94c6843485d2d957d72c5', '2026-09-09 13:50:24', '2026-09-09 15:00:21', 4197, 'c4c8265749ff43c643f98fff9', p0),
    ('c527aab0f581dba99b9979c90', '2026-09-09 15:19:44', '2026-09-09 16:54:14', 5670, 'c4c8265749ff43c643f98fff9', p0),
    ('c38d95008cddca1ff65831cde', '2026-09-09 17:21:19', '2026-09-09 17:59:14', 2275, 'c4c8265749ff43c643f98fff9', p0),
    ('c1271e049391e9818404f54b6', '2026-09-09 18:49:26', '2026-09-09 21:40:00', 10234, 'c4c8265749ff43c643f98fff9', p0),
    ('c240754fa98e79b886cdd1057', '2026-09-10 18:53:54', '2026-09-10 19:18:44', 1490, 'c3fcf7959093b4d0dbff12e43', p0),
    ('cb1f66900e4b8b35748fd173b', '2026-09-10 20:14:00', '2026-09-11 00:30:00', 15360, 'c658ade1b39d90fc4f1348c2e', p2),
    ('ccea4d0c39c093bc33e24a8bf', '2026-09-10 19:14:00', '2026-09-11 00:34:00', 19200, 'c409eddc5e1113f92d819e59e', p1),
    ('c7af4f569d09111d3f2ec9662', '2026-09-11 14:04:47', '2026-09-11 15:01:28', 3401, 'c4638211430fc249e9b6d86ca', p0),
    ('cc177ea7ccf9725ca93e25975', '2026-09-11 15:29:46', '2026-09-11 17:07:01', 5835, 'c4638211430fc249e9b6d86ca', p0),
    ('c4191014b7768b25403288ab3', '2026-09-11 17:39:46', '2026-09-11 21:34:46', 14100, 'c4638211430fc249e9b6d86ca', p0),
    ('c18f7748693fb1bbafa4710aa', '2026-09-11 21:34:46', '2026-09-12 01:26:24', 13898, 'c5e11857edf709f2a734b9944', p0),
    ('c9fc3ace8c8a0ab62d79db609', '2026-09-13 19:20:00', '2026-09-13 23:07:00', 13620, 'c7f4af4e882c2bfcfeae6d7c2', p1),
    ('c08dee97b91a9967212d2a369', '2026-09-14 14:25:00', '2026-09-14 14:38:00', 780, 'c7f4af4e882c2bfcfeae6d7c2', p1),
    ('cd5788f3973c40381930ac7d7', '2026-09-14 14:40:36', '2026-09-14 15:00:46', 1210, 'c7f4af4e882c2bfcfeae6d7c2', p1),
    ('cc1dfcf093ebbe3c7b3bc5367', '2026-09-14 15:20:15', '2026-09-14 16:57:53', 5858, 'c7f4af4e882c2bfcfeae6d7c2', p1),
    ('c6990a994f95941d00f0bed9b', '2026-09-14 17:35:09', '2026-09-14 18:02:58', 1669, 'c7f4af4e882c2bfcfeae6d7c2', p1),
    ('c1c8aa46e9dec03eeb1dfdc91', '2026-09-14 12:33:42', '2026-09-14 13:28:13', 3271, 'cb4ed1a418b9f3395403d24f1', p0),
    ('c5cd362f0eabb22cfaffdb455', '2026-09-14 13:46:15', '2026-09-14 15:02:25', 4570, 'cb4ed1a418b9f3395403d24f1', p0),
    ('ce8065f4501dd55f6474d0bb3', '2026-09-14 15:15:35', '2026-09-14 16:57:53', 6138, 'cb4ed1a418b9f3395403d24f1', p0),
    ('c89d9ef24ba59098cba75d4fb', '2026-09-14 17:28:46', '2026-09-14 18:12:00', 2594, 'cb4ed1a418b9f3395403d24f1', p0),
    ('c55ccf745b4bd30bb5a9ae7a3', '2026-09-14 18:48:43', '2026-09-14 20:07:34', 4731, 'cb4ed1a418b9f3395403d24f1', p0),
    ('c3205670ea90ed0b62fd8d693', '2026-09-14 21:40:33', '2026-09-14 22:35:33', 3300, 'cb4ed1a418b9f3395403d24f1', p0),
    ('cf4bae5fb1d844d4cba85c136', '2026-09-14 19:21:00', '2026-09-14 22:38:00', 11820, 'c3566895685b11304acd00564', p1),
    ('c76d0a420c2c0bbd567b1debb', '2026-09-14 20:07:34', '2026-09-14 21:40:33', 5579, 'c9103934afb9c001aa18201ad', p0),
    ('c24f7256bad782268f26c9b49', '2026-09-15 11:54:47', '2026-09-15 12:28:15', 2008, 'c9103934afb9c001aa18201ad', p0),
    ('ccb5f4d91673d2b2bd952ab8c', '2026-09-15 17:34:34', '2026-09-15 18:10:50', 2176, 'c9103934afb9c001aa18201ad', p0),
    ('cd74ff38e2a07a1bff4e5dcd1', '2026-09-15 19:02:00', '2026-09-16 02:09:00', 25620, 'c6275891e86c70419f4e223e7', p2),
    ('cf7fac862ae6546bef2b75ea9', '2026-09-15 19:22:00', '2026-09-16 00:09:00', 17220, 'ce0238e09ac0a0f33f39147c4', p1),
    ('cb531c504383721fb074c4ded', '2026-09-15 19:10:52', '2026-09-15 20:02:36', 3104, 'c69f58f0559764b6e035f9854', p0),
    ('c1716e45bb4c55b3a8b9039ab', '2026-09-15 20:40:27', '2026-09-15 21:01:20', 1253, 'c69f58f0559764b6e035f9854', p0),
    ('ca4958d3cbcd904a8b987e48a', '2026-09-15 21:52:47', '2026-09-15 22:59:04', 3977, 'c69f58f0559764b6e035f9854', p0),
    ('c6a5b5575c45173d87beada71', '2026-09-16 13:08:55', '2026-09-16 13:25:29', 994, 'c69f58f0559764b6e035f9854', p0),
    ('c80a4743dc382264dc176477a', '2026-09-16 13:49:14', '2026-09-16 15:02:33', 4399, 'c69f58f0559764b6e035f9854', p0),
    ('cf35ef2e2aed32e1a0c90c615', '2026-09-16 15:19:09', '2026-09-16 17:00:50', 6101, 'c69f58f0559764b6e035f9854', p0),
    ('c069f5500236a208acf79dab5', '2026-09-16 17:29:26', '2026-09-16 18:10:49', 2483, 'c69f58f0559764b6e035f9854', p0),
    ('c1ec1e05c45db29b967f80680', '2026-09-16 18:47:33', '2026-09-16 21:05:31', 8278, 'c69f58f0559764b6e035f9854', p0),
    ('c14925b323a0bdf5d10682550', '2026-09-17 12:00:37', '2026-09-17 12:18:41', 1084, 'c85aa0e7b5511ffc07d1010a0', p0),
    ('c9a09bf6396786cf413c2997d', '2026-09-17 12:30:22', '2026-09-17 13:23:10', 3168, 'c85aa0e7b5511ffc07d1010a0', p0),
    ('ccc2b4facadde7af87317e2e3', '2026-09-17 15:14:39', '2026-09-17 16:57:26', 6167, 'c85aa0e7b5511ffc07d1010a0', p0),
    ('c0bdada3f459c767b5e53ef23', '2026-09-17 17:22:03', '2026-09-17 18:20:10', 3487, 'c85aa0e7b5511ffc07d1010a0', p0),
    ('cfcf8f514f504a6cf6f6c3482', '2026-09-17 18:55:02', '2026-09-17 21:08:17', 7995, 'c85aa0e7b5511ffc07d1010a0', p0),
    ('c48b14c19809443fae4aeabf5', '2026-09-18 15:54:20', '2026-09-18 22:09:00', 22480, 'c443329f24075b2f9f5b2666c', p2),
    ('c3eae2f2040c4546bcf055465', '2026-09-17 21:25:00', '2026-09-17 22:45:00', 4800, 'cee941ec580bc9de03df7d0e6', p0),
    ('c91689b9613ebca4eea36c4a1', '2026-09-18 12:15:14', '2026-09-18 12:18:24', 190, 'cee941ec580bc9de03df7d0e6', p0),
    ('c06ab01d23b4f1d422189b053', '2026-09-18 12:36:42', '2026-09-18 13:19:14', 2552, 'cee941ec580bc9de03df7d0e6', p0),
    ('cdaecf76993f9c87abf482f57', '2026-09-18 13:43:29', '2026-09-18 14:59:24', 4555, 'cee941ec580bc9de03df7d0e6', p0),
    ('cb919f0a19aae1d9ba9851561', '2026-09-18 15:18:08', '2026-09-18 16:54:48', 5800, 'cee941ec580bc9de03df7d0e6', p0),
    ('cf1763fcb5a8a251998db46cb', '2026-09-18 17:24:07', '2026-09-18 18:16:44', 3157, 'cee941ec580bc9de03df7d0e6', p0),
    ('cb2482d595570d10e96e7338b', '2026-09-18 18:54:20', '2026-09-18 23:03:09', 14929, 'cee941ec580bc9de03df7d0e6', p0),
    ('ca92bb319e2097ec8918db0a0', '2026-09-21 12:19:12', '2026-09-21 13:29:07', 4195, 'c006ca0b0e833eddff9852163', p0),
    ('cad7339581868368af461772c', '2026-09-21 19:22:00', '2026-09-22 00:29:00', 18420, 'cf800bbfce3c7087b8cdeddd3', p1),
    ('c87ec033d0963a11aef9a247f', '2026-09-21 19:15:00', '2026-09-22 00:29:00', 18840, 'ca49473eb446364c3f371268a', p0),
    ('c043ed41fe66e45f474be70ba', '2026-09-22 11:50:01', '2026-09-22 12:18:35', 1714, 'ca49473eb446364c3f371268a', p0),
    ('ca45dfa447a040b20d4fabeef', '2026-09-22 12:27:07', '2026-09-22 12:35:07', 480, 'ca49473eb446364c3f371268a', p0),
    ('c66c1951ca4a46a60500144e2', '2026-09-22 12:45:16', '2026-09-22 13:15:44', 1828, 'ca49473eb446364c3f371268a', p0),
    ('c867a2e64d2094b433d7f7b82', '2026-09-22 13:31:16', '2026-09-22 15:02:46', 5490, 'ca49473eb446364c3f371268a', p0),
    ('c1ce4230c93eb871ba431b688', '2026-09-22 15:17:24', '2026-09-22 17:12:25', 6901, 'ca49473eb446364c3f371268a', p0),
    ('c04da69c42d090d51d332bc6f', '2026-09-22 17:47:53', '2026-09-22 18:06:43', 1130, 'ca49473eb446364c3f371268a', p0),
    ('ca660af9923be49aa81af63d0', '2026-09-22 18:41:21', '2026-09-22 20:59:50', 8309, 'ca49473eb446364c3f371268a', p0),
    ('cc2ba27545618cd06eb54750f', '2026-09-22 19:23:00', '2026-09-23 00:00:00', 16620, 'c554dfe0557da57bbd8f5ef29', p1),
    ('ca8df8f6a1b35bdedc116c623', '2026-09-23 12:21:04', '2026-09-23 13:11:56', 3052, 'cf9828a41722571d4b301cefc', p0),
    ('cb2d8ca8e2552350dcd9700ad', '2026-09-23 13:27:02', '2026-09-23 15:02:14', 5712, 'cf9828a41722571d4b301cefc', p0),
    ('cf9d7851bc543e14f151a88e1', '2026-09-23 15:19:23', '2026-09-23 16:56:17', 5814, 'cf9828a41722571d4b301cefc', p0),
    ('c6eb991db36cfa336edd70aad', '2026-09-23 17:22:41', '2026-09-23 18:22:34', 3593, 'cf9828a41722571d4b301cefc', p0),
    ('c9a5af72180cee89ebfb17774', '2026-09-23 18:48:48', '2026-09-23 19:31:03', 2535, 'cf9828a41722571d4b301cefc', p0),
    ('cfa8781b36d8edf1b699bd3ab', '2026-09-23 20:52:59', '2026-09-23 20:56:22', 203, 'c5932f004645c4a51e2d2d566', p1),
    ('cbee64a58d055d9f7086c4ec8', '2026-09-24 15:45:00', '2026-09-24 16:30:00', 2700, 'c5932f004645c4a51e2d2d566', p1),
    ('c51cb93bb0871adbb994d80f8', '2026-09-24 18:40:08', '2026-09-24 22:55:08', 15300, 'c5932f004645c4a51e2d2d566', p1),
    ('c7242d817d17abb664f751429', '2026-09-23 20:46:41', '2026-09-23 21:46:04', 3563, 'cb08eb5644ae67c57949968c3', p0),
    ('cc21311c3d4e3b9e691a093c4', '2026-09-24 11:54:22', '2026-09-24 12:17:39', 1397, 'cb08eb5644ae67c57949968c3', p0),
    ('c0431577eba19b05b7afa60e9', '2026-09-24 12:26:07', '2026-09-24 13:15:34', 2967, 'cb08eb5644ae67c57949968c3', p0),
    ('cf3ebefbee423d732c9032455', '2026-09-24 13:35:01', '2026-09-24 15:02:39', 5258, 'cb08eb5644ae67c57949968c3', p0),
    ('c27c20819e7d8470d784c0245', '2026-09-24 15:19:57', '2026-09-24 16:18:27', 3510, 'cb08eb5644ae67c57949968c3', p0),
    ('c5e818a141c522b7e1e1c1ae7', '2026-09-24 16:27:45', '2026-09-24 16:30:13', 148, 'cb08eb5644ae67c57949968c3', p0),
    ('c728a6c8e66924232bce4f3aa', '2026-09-24 16:30:15', '2026-09-24 17:00:45', 1830, 'cb08eb5644ae67c57949968c3', p0),
    ('c85a9ba4fa9929e4cc31263cc', '2026-09-24 17:37:26', '2026-09-24 17:56:48', 1162, 'cb08eb5644ae67c57949968c3', p0),
    ('cc636147298c8447366327a36', '2026-09-24 18:31:27', '2026-09-24 21:20:27', 10140, 'cb08eb5644ae67c57949968c3', p0),
    ('c80c16341ab98908b65659af5', '2026-09-24 20:45:20', '2026-09-25 02:29:35', 20655, 'cabea783cc628ba15727239fa', p3),
    ('c40414f3ec92802a8c63adc82', '2026-09-24 22:55:08', '2026-09-25 00:04:53', 4185, 'c8e6cd8734cbbedd163ca0798', p1),
    ('c95806b8b648fb9e78a642fee', '2026-09-25 00:04:53', '2026-09-25 00:19:53', 900, 'c8e6cd8734cbbedd163ca0798', p1),
    ('c0e1fc8e169c8e8eae7c89c59', '2026-09-25 00:19:53', '2026-09-25 05:17:53', 17880, 'c8e6cd8734cbbedd163ca0798', p1),
    ('ceaa75dfa06d314cbd5093b00', '2026-09-25 12:13:42', '2026-09-25 13:14:22', 3640, 'cec2194e2588732219a5e0100', p0),
    ('c58a116870c3a15e9b220950f', '2026-09-25 13:25:28', '2026-09-25 15:00:10', 5682, 'cec2194e2588732219a5e0100', p0),
    ('cf12c3c13b126257d8f0eec74', '2026-09-25 15:21:41', '2026-09-25 15:39:56', 1095, 'cec2194e2588732219a5e0100', p0),
    ('c43cc6205e7ddd83fa34702e9', '2026-09-25 15:45:35', '2026-09-25 17:04:33', 4738, 'cec2194e2588732219a5e0100', p0),
    ('cb5e81f5d0e086bfe005b32ec', '2026-09-25 17:34:05', '2026-09-25 18:08:44', 2079, 'cec2194e2588732219a5e0100', p0),
    ('c255bab090911c2fc6ea35032', '2026-09-25 18:38:55', '2026-09-25 20:05:14', 5179, 'cec2194e2588732219a5e0100', p0),
    ('c105bfe2f02f9861db877e638', '2026-09-25 20:12:38', '2026-09-25 21:25:31', 4373, 'c252efba9952def53cc48ff7b', p0),
    ('c8d524b86dece7e0d97b4cdef', '2026-09-28 15:30:50', '2026-09-28 15:48:39', 1069, 'c34d480379f5a7634a10db409', p1),
    ('c7ec1c89622a86b802433c44e', '2026-09-28 16:20:01', '2026-09-28 16:56:11', 2170, 'c34d480379f5a7634a10db409', p1),
    ('c8659bc275cd0a9a8e6e38510', '2026-09-28 17:34:19', '2026-09-28 21:49:19', 15300, 'c34d480379f5a7634a10db409', p1),
    ('c66f6a4ee402f38656dde9970', '2026-09-28 12:05:47', '2026-09-28 13:22:02', 4575, 'c0c7c15a06f85ae516811a210', p0),
    ('c4167788600826b8680f14ee7', '2026-09-28 13:32:46', '2026-09-28 14:00:42', 1676, 'c0c7c15a06f85ae516811a210', p0),
    ('c62e05ee76d5f47979d847343', '2026-09-28 14:22:11', '2026-09-28 15:03:00', 2449, 'c0c7c15a06f85ae516811a210', p0),
    ('cfa6f2047284cf5b6546abaf5', '2026-09-28 15:20:33', '2026-09-28 17:23:33', 7380, 'c0c7c15a06f85ae516811a210', p0),
    ('cece85679b1db8490efb276fa', '2026-09-29 14:17:59', '2026-09-29 17:33:21', 11722, 'c02d1c33a6d0abf0408298dec', p3),
    ('c059130045228a1abf06b04d3', '2026-09-28 21:49:19', '2026-09-29 00:59:19', 11400, 'c43a825c262a885bb698618c3', p1),
    ('cc8992d487e400b2c844b9aee', '2026-09-29 14:38:32', '2026-09-29 14:56:08', 1056, 'c43a825c262a885bb698618c3', p1),
    ('ca287a4edd29154ba36525b08', '2026-09-29 15:28:54', '2026-09-29 15:44:15', 921, 'c43a825c262a885bb698618c3', p1),
    ('cfeb4eec94f6fe18c9babefda', '2026-09-29 16:06:30', '2026-09-29 17:00:51', 3261, 'c43a825c262a885bb698618c3', p1),
    ('c64ea90a162f3cf1085190279', '2026-09-29 17:48:55', '2026-09-29 18:17:38', 1723, 'c43a825c262a885bb698618c3', p1),
    ('c20638b291e54ae477b071bb6', '2026-09-28 19:08:19', '2026-09-28 20:37:26', 5347, 'ccd711ec30a0c04469c79d2b2', p0),
    ('cda4e2cf42bb46f2cd9a010d4', '2026-09-29 12:16:57', '2026-09-29 13:15:12', 3495, 'ccd711ec30a0c04469c79d2b2', p0),
    ('cc2a1b5f71d72fc60a5fbe882', '2026-09-29 13:24:59', '2026-09-29 13:54:10', 1751, 'ccd711ec30a0c04469c79d2b2', p0),
    ('c70253c3f83c720132a9befb2', '2026-09-29 14:01:37', '2026-09-29 14:59:14', 3457, 'ccd711ec30a0c04469c79d2b2', p0),
    ('c0ad165a335ff72a1e1580798', '2026-09-29 15:17:59', '2026-09-29 16:35:35', 4656, 'ccd711ec30a0c04469c79d2b2', p0),
    ('ce497bda332728fd1d24887c8', '2026-09-29 17:37:40', '2026-09-29 18:17:02', 2362, 'ccd711ec30a0c04469c79d2b2', p0),
    ('c15e83d8c09629b036d2a91f2', '2026-09-29 18:57:51', '2026-09-29 20:59:47', 7316, 'ccd711ec30a0c04469c79d2b2', p0),
    ('cbfd25b341e0aee5ba6ab1ce5', '2026-09-29 19:00:00', '2026-09-29 20:31:00', 5460, 'c1f3d5afa7067af31ebfc6ee0', p1),
    ('cd61898543bf0b878d2f15df8', '2026-09-29 20:32:21', '2026-09-29 20:45:56', 815, 'c1f3d5afa7067af31ebfc6ee0', p1),
    ('c465fbc0b115e0eec9b3ccdfd', '2026-09-30 12:12:15', '2026-09-30 12:48:05', 2150, 'c9937a7b9e2ef994b386a667b', p0),
    ('c122be176109774694fefbb3b', '2026-09-30 12:52:34', '2026-09-30 13:08:24', 950, 'c9937a7b9e2ef994b386a667b', p0),
    ('c255d6a0728c6d3c2323c82c5', '2026-09-30 13:28:13', '2026-09-30 14:59:20', 5467, 'c9937a7b9e2ef994b386a667b', p0),
    ('c85b462746debbe4c80c406ac', '2026-09-30 15:17:26', '2026-09-30 16:45:39', 5293, 'c9937a7b9e2ef994b386a667b', p0)
  ON CONFLICT (id) DO NOTHING;
  -- Newer FixFlow versions mark past work as manual entries and record who added them.
  IF EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name = 'TimeLog' AND column_name = 'manual') THEN
    log_ids := ARRAY['c655c337b0af10da3ddb9d11c', 'cc228d8c9c1bce6cc533fb100', 'ccbbf34d0a8eb15c8edfb3d7f', 'ca376b174d125c8082930ad39', 'c5d644baaa71cde96b36878c4', 'c5e4d7abec44e588232add478', 'c5c7002b3f24b904a3928c073', 'c59efc1062ea8d3053cbc9fdb', 'c6e5904caf5b3560366b56599', 'ce05e47fc5ed7e050e57182c7', 'ccdafeeff629ba280ea8d18a2', 'c8169f91c2843865797ee42af', 'c29033355f960f6c10ad28fef', 'c5e58ec85fe3a643149d28e6c', 'c12ccb6a57d7fcf3c06b359f2', 'c80682e5a2dbf50851655ddf6', 'c4808e0c9968dfa0b3284ac9f', 'cd452445003ddf56cade3b8ec', 'c708b6815b40b5e36a9dbbb49', 'c4278f521c7625c05ab36de90', 'c19842161efc05eb4d64ceb2c', 'c87747287c05cfa3e419f5aee', 'c42d10bf4c674497caab9541a', 'cc07ff5452bef7789c0ce75ba', 'c32f832cc3b59c0a26b81abca', 'cb325df1f36d9b33a9a942425', 'c63919ac4ea34116f8d44f3c9', 'c1dd98c3b0348ca9a2b85bf3f', 'c5fcf18292d09f838c9638fc8', 'cd8d14a0ac731caf595dfa92a', 'ce2cecb3c5416ad643a6ee567', 'cb55d29ab628901875159d162', 'c0d063cfb88d54d7655aed9cb', 'c8027607167ba6d2addfe058e', 'cf2ab1dc5bbe4ab8ad8a86301', 'c50475d09349b068ccd0eed1d', 'cc4754fac55a1ceb9e67a8689', 'c9e02fba7a801738a68faf15b', 'cb9510d7d04a975d32d56adc2', 'c3cb22068c12839285c31a5c9', 'c2a3fd2a85d7eb82d4c1b753c', 'c74774c2dc5df605f914b51b2', 'ce44e53ab0839ded2e6ae4480', 'c4594332c71516c9d8234eb19', 'c88d4a6c84339d9416ecdabb6', 'c10a3adb640ef55f002051b19', 'c7f642e40c14c56c56fef75f4', 'cc2116a55905b5c6bdd92c365', 'cd44f529d3d06d0636409eb11', 'c600745fec4f8db8fbda9f7b6', 'c7c66cf0d864f56c861f4e1f9', 'c31a4f600951163070c2dee00', 'ce8a502a84f79d2c4aa1cc10a', 'c6f8e164fa09cbb1ffc0a419a', 'cb493a4b9860f8dcba2d8cde3', 'ce1fd5bcc29328eff8b2aaef6', 'c097cbe9bed8438931fdf1ac2', 'c3bafe4a77289a880d5429026', 'c6689c379a9e0b52ddf6f64f7', 'c6f33c14ea2373ad394c86dbe', 'c9fa546a8b38c1b5d7fe54856', 'ceecafd9439bcd1611026421d', 'cad74e189fdba0d08453660c4', 'cd0482f583a9498d6f157b6c2', 'cd1afe28466dc677893f14e80', 'c6613be6d30c675df434170f0', 'c61a730b82da196f59853038e', 'c73bdb175466ec6c1b726c364', 'c44a260e293daf669c26aaa27', 'c70395c38e6ef0cc6ce775412', 'c932119736b7c2e32a4caf0f5', 'cb4b0efa0a9988e80c351c818', 'c14ed0c1a014b065168166367', 'c01f94c6843485d2d957d72c5', 'c527aab0f581dba99b9979c90', 'c38d95008cddca1ff65831cde', 'c1271e049391e9818404f54b6', 'c240754fa98e79b886cdd1057', 'cb1f66900e4b8b35748fd173b', 'ccea4d0c39c093bc33e24a8bf', 'c7af4f569d09111d3f2ec9662', 'cc177ea7ccf9725ca93e25975', 'c4191014b7768b25403288ab3', 'c18f7748693fb1bbafa4710aa', 'c9fc3ace8c8a0ab62d79db609', 'c08dee97b91a9967212d2a369', 'cd5788f3973c40381930ac7d7', 'cc1dfcf093ebbe3c7b3bc5367', 'c6990a994f95941d00f0bed9b', 'c1c8aa46e9dec03eeb1dfdc91', 'c5cd362f0eabb22cfaffdb455', 'ce8065f4501dd55f6474d0bb3', 'c89d9ef24ba59098cba75d4fb', 'c55ccf745b4bd30bb5a9ae7a3', 'c3205670ea90ed0b62fd8d693', 'cf4bae5fb1d844d4cba85c136', 'c76d0a420c2c0bbd567b1debb', 'c24f7256bad782268f26c9b49', 'ccb5f4d91673d2b2bd952ab8c', 'cd74ff38e2a07a1bff4e5dcd1', 'cf7fac862ae6546bef2b75ea9', 'cb531c504383721fb074c4ded', 'c1716e45bb4c55b3a8b9039ab', 'ca4958d3cbcd904a8b987e48a', 'c6a5b5575c45173d87beada71', 'c80a4743dc382264dc176477a', 'cf35ef2e2aed32e1a0c90c615', 'c069f5500236a208acf79dab5', 'c1ec1e05c45db29b967f80680', 'c14925b323a0bdf5d10682550', 'c9a09bf6396786cf413c2997d', 'ccc2b4facadde7af87317e2e3', 'c0bdada3f459c767b5e53ef23', 'cfcf8f514f504a6cf6f6c3482', 'c48b14c19809443fae4aeabf5', 'c3eae2f2040c4546bcf055465', 'c91689b9613ebca4eea36c4a1', 'c06ab01d23b4f1d422189b053', 'cdaecf76993f9c87abf482f57', 'cb919f0a19aae1d9ba9851561', 'cf1763fcb5a8a251998db46cb', 'cb2482d595570d10e96e7338b', 'ca92bb319e2097ec8918db0a0', 'cad7339581868368af461772c', 'c87ec033d0963a11aef9a247f', 'c043ed41fe66e45f474be70ba', 'ca45dfa447a040b20d4fabeef', 'c66c1951ca4a46a60500144e2', 'c867a2e64d2094b433d7f7b82', 'c1ce4230c93eb871ba431b688', 'c04da69c42d090d51d332bc6f', 'ca660af9923be49aa81af63d0', 'cc2ba27545618cd06eb54750f', 'ca8df8f6a1b35bdedc116c623', 'cb2d8ca8e2552350dcd9700ad', 'cf9d7851bc543e14f151a88e1', 'c6eb991db36cfa336edd70aad', 'c9a5af72180cee89ebfb17774', 'cfa8781b36d8edf1b699bd3ab', 'cbee64a58d055d9f7086c4ec8', 'c51cb93bb0871adbb994d80f8', 'c7242d817d17abb664f751429', 'cc21311c3d4e3b9e691a093c4', 'c0431577eba19b05b7afa60e9', 'cf3ebefbee423d732c9032455', 'c27c20819e7d8470d784c0245', 'c5e818a141c522b7e1e1c1ae7', 'c728a6c8e66924232bce4f3aa', 'c85a9ba4fa9929e4cc31263cc', 'cc636147298c8447366327a36', 'c80c16341ab98908b65659af5', 'c40414f3ec92802a8c63adc82', 'c95806b8b648fb9e78a642fee', 'c0e1fc8e169c8e8eae7c89c59', 'ceaa75dfa06d314cbd5093b00', 'c58a116870c3a15e9b220950f', 'cf12c3c13b126257d8f0eec74', 'c43cc6205e7ddd83fa34702e9', 'cb5e81f5d0e086bfe005b32ec', 'c255bab090911c2fc6ea35032', 'c105bfe2f02f9861db877e638', 'c8d524b86dece7e0d97b4cdef', 'c7ec1c89622a86b802433c44e', 'c8659bc275cd0a9a8e6e38510', 'c66f6a4ee402f38656dde9970', 'c4167788600826b8680f14ee7', 'c62e05ee76d5f47979d847343', 'cfa6f2047284cf5b6546abaf5', 'cece85679b1db8490efb276fa', 'c059130045228a1abf06b04d3', 'cc8992d487e400b2c844b9aee', 'ca287a4edd29154ba36525b08', 'cfeb4eec94f6fe18c9babefda', 'c64ea90a162f3cf1085190279', 'c20638b291e54ae477b071bb6', 'cda4e2cf42bb46f2cd9a010d4', 'cc2a1b5f71d72fc60a5fbe882', 'c70253c3f83c720132a9befb2', 'c0ad165a335ff72a1e1580798', 'ce497bda332728fd1d24887c8', 'c15e83d8c09629b036d2a91f2', 'cbfd25b341e0aee5ba6ab1ce5', 'cd61898543bf0b878d2f15df8', 'c465fbc0b115e0eec9b3ccdfd', 'c122be176109774694fefbb3b', 'c255d6a0728c6d3c2323c82c5', 'c85b462746debbe4c80c406ac'];
    EXECUTE 'UPDATE "TimeLog" SET manual = true, "addedById" = $1, note = $2 WHERE id = ANY($3)'
      USING admin_id, 'Imported from ClickUp time entries - ESP Worldwide LLC (Sep-26)', log_ids;
  END IF;

  INSERT INTO "Activity" (id, action, message, "actorId", "taskId", "createdAt") VALUES
    ('ce1f502c3ed68589463a22172', 'task.recorded', admin_name || ' recorded past work "Review – bank & credit card statement processing (ESP Worldwide LLC)" for ' || p2_name || ' (assigned 1 Sept 2026, 00:00, 1h 12m in 1 time entry, completed 1 Sept 2026, 01:17)', admin_id, 'c951473e88fed560a6f27766f', '2026-08-31 20:17:19'),
    ('c18cb5ac7328afcd98c76c143', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 1 Sept 2026, 00:07, 6h 26m in 14 time entries, completed 2 Sept 2026, 01:17)', admin_id, 'caf08cb8233494aac96305336', '2026-09-01 20:17:19'),
    ('cf14a80139f4d294499c47bcd', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 1 Sept 2026, 01:05, 6h 30m in 8 time entries, completed 2 Sept 2026, 02:02)', admin_id, 'c2766799403d301a6b1dd6fd2', '2026-09-01 21:02:32'),
    ('cf60e6c6751d2518a0b615a46', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 2 Sept 2026, 01:12, 6h 34m in 8 time entries, completed 3 Sept 2026, 02:45)', admin_id, 'cbe930b9a93f64dc0b72aa988', '2026-09-02 21:45:06'),
    ('c60c06c2ef4470ef69ff3cc0c', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 2 Sept 2026, 02:27, 4h 50m in 6 time entries, completed 3 Sept 2026, 00:24)', admin_id, 'c2c24ec90489de6308939d5c8', '2026-09-02 19:24:45'),
    ('c84c1c75421c2f517144ee383', 'task.recorded', admin_name || ' recorded past work "Review – bank & credit card statement processing (ESP Worldwide LLC)" for ' || p2_name || ' (assigned 3 Sept 2026, 00:10, 6h 12m in 2 time entries, completed 3 Sept 2026, 06:27)', admin_id, 'cd7c0edfef4645f2f4671422f', '2026-09-03 01:27:58'),
    ('c053b54b09861f0f1b2d48204', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 3 Sept 2026, 02:40, 5h 41m in 7 time entries, completed 3 Sept 2026, 08:37)', admin_id, 'c604511ae7fddb86b3013b52f', '2026-09-03 03:37:19'),
    ('cbd1a5c2c9303f390f456bee6', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 3 Sept 2026, 00:27, 6h 17m in 8 time entries, completed 4 Sept 2026, 00:08)', admin_id, 'cfebf043ad2ff0cda734e3ece', '2026-09-03 19:08:24'),
    ('ca1fc138b64bc515f8135ff1f', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 4 Sept 2026, 19:10, 3h 54m in 3 time entries, completed 4 Sept 2026, 23:48)', admin_id, 'c178c5b2d45c5ce3d9b47b9bd', '2026-09-04 18:48:00'),
    ('c13aa75f3ebcce8e488c3426c', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 4 Sept 2026, 19:00, 2h 34m in 2 time entries, completed 4 Sept 2026, 22:05)', admin_id, 'cfeb7066d9f1ec09b04e7a7d6', '2026-09-04 17:05:08'),
    ('cbdcc42ca4318ccbfae84ef72', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 5 Sept 2026, 00:02, 0h 46m in 1 time entry, completed 5 Sept 2026, 00:53)', admin_id, 'ccc82bef8b4b12769d6b64598', '2026-09-04 19:53:00'),
    ('c85359c2bc5a239d06d433dab', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 7 Sept 2026, 23:14, 0h 10m in 1 time entry, completed 7 Sept 2026, 23:30)', admin_id, 'c2477272aaaef97e9d47c0518', '2026-09-07 18:30:18'),
    ('c13ff9f82418f1f0ab91e030d', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 8 Sept 2026, 00:08, 2h 47m in 1 time entry, completed 8 Sept 2026, 03:00)', admin_id, 'ce55cd18eb9b15e4a1563f80e', '2026-09-07 22:00:00'),
    ('cc6f1f9c7b4fc66b32b4de7f2', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 8 Sept 2026, 00:17, 4h 31m in 5 time entries, completed 9 Sept 2026, 01:50)', admin_id, 'c9582a878d7a0be045cff5bf5', '2026-09-08 20:50:49'),
    ('ca59ce51604658b7e74339e6e', 'task.recorded', admin_name || ' recorded past work "Review – bank & credit card statement processing (ESP Worldwide LLC)" for ' || p2_name || ' (assigned 9 Sept 2026, 00:18, 3h 42m in 1 time entry, completed 9 Sept 2026, 04:05)', admin_id, 'cedc338a161cbe420d170d107', '2026-09-08 23:05:39'),
    ('cb5dd3869e1be15e7fd5f9e67', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 9 Sept 2026, 00:08, 5h 58m in 1 time entry, completed 9 Sept 2026, 06:11)', admin_id, 'ce19f1c622d93086f5aa144d5', '2026-09-09 01:11:00'),
    ('c9f688570cda2e34984ce9e4e', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 9 Sept 2026, 02:14, 7h 7m in 8 time entries, completed 10 Sept 2026, 02:40)', admin_id, 'c4c8265749ff43c643f98fff9', '2026-09-09 21:40:00'),
    ('c4b5299927ff5902df2192e60', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 10 Sept 2026, 23:48, 0h 24m in 1 time entry, completed 11 Sept 2026, 00:18)', admin_id, 'c3fcf7959093b4d0dbff12e43', '2026-09-10 19:18:44'),
    ('cfa4a506d250f557caaf7cb1b', 'task.recorded', admin_name || ' recorded past work "Review – bank & credit card statement processing (ESP Worldwide LLC)" for ' || p2_name || ' (assigned 11 Sept 2026, 01:09, 4h 16m in 1 time entry, completed 11 Sept 2026, 05:30)', admin_id, 'c658ade1b39d90fc4f1348c2e', '2026-09-11 00:30:00'),
    ('cf66427ab320d812acf82085f', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 11 Sept 2026, 00:09, 5h 20m in 1 time entry, completed 11 Sept 2026, 05:34)', admin_id, 'c409eddc5e1113f92d819e59e', '2026-09-11 00:34:00'),
    ('cd67744cb428cef88007e1991', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 11 Sept 2026, 18:59, 6h 28m in 3 time entries, completed 12 Sept 2026, 02:34)', admin_id, 'c4638211430fc249e9b6d86ca', '2026-09-11 21:34:46'),
    ('c5c266fd00b859fb2e4976c32', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 12 Sept 2026, 02:29, 3h 51m in 1 time entry, completed 12 Sept 2026, 06:26)', admin_id, 'c5e11857edf709f2a734b9944', '2026-09-12 01:26:24'),
    ('c9ef53aa5e5b7ef347a451305', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 14 Sept 2026, 00:15, 6h 25m in 5 time entries, completed 14 Sept 2026, 23:02)', admin_id, 'c7f4af4e882c2bfcfeae6d7c2', '2026-09-14 18:02:58'),
    ('cd54915e8bd55fdce969d9733', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 14 Sept 2026, 17:28, 6h 50m in 6 time entries, completed 15 Sept 2026, 03:35)', admin_id, 'cb4ed1a418b9f3395403d24f1', '2026-09-14 22:35:33'),
    ('c3487bdb92cc6db26bee049b3', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 15 Sept 2026, 00:16, 3h 17m in 1 time entry, completed 15 Sept 2026, 03:38)', admin_id, 'c3566895685b11304acd00564', '2026-09-14 22:38:00'),
    ('cc96fb3f841a7370441131427', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 15 Sept 2026, 01:02, 2h 42m in 3 time entries, completed 15 Sept 2026, 23:10)', admin_id, 'c9103934afb9c001aa18201ad', '2026-09-15 18:10:50'),
    ('c891fad0d5f083ef956cc2491', 'task.recorded', admin_name || ' recorded past work "Review – bank & credit card statement processing (ESP Worldwide LLC)" for ' || p2_name || ' (assigned 15 Sept 2026, 23:57, 7h 7m in 1 time entry, completed 16 Sept 2026, 07:09)', admin_id, 'c6275891e86c70419f4e223e7', '2026-09-16 02:09:00'),
    ('ca53c4855d5023b8d9d706f18', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 16 Sept 2026, 00:17, 4h 47m in 1 time entry, completed 16 Sept 2026, 05:09)', admin_id, 'ce0238e09ac0a0f33f39147c4', '2026-09-16 00:09:00'),
    ('c1aa86c7b004b8f540069f497', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 16 Sept 2026, 00:05, 8h 29m in 8 time entries, completed 17 Sept 2026, 02:05)', admin_id, 'c69f58f0559764b6e035f9854', '2026-09-16 21:05:31'),
    ('c86025aee6c32767f2f4586a6', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 17 Sept 2026, 16:55, 6h 5m in 5 time entries, completed 18 Sept 2026, 02:08)', admin_id, 'c85aa0e7b5511ffc07d1010a0', '2026-09-17 21:08:17'),
    ('cd6f6bc34d0f6a760b1c59d2b', 'task.recorded', admin_name || ' recorded past work "Review – bank & credit card statement processing (ESP Worldwide LLC)" for ' || p2_name || ' (assigned 18 Sept 2026, 20:49, 6h 14m in 1 time entry, completed 19 Sept 2026, 03:09)', admin_id, 'c443329f24075b2f9f5b2666c', '2026-09-18 22:09:00'),
    ('c3e0b1fde174885c6316f6960', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 18 Sept 2026, 02:20, 9h 59m in 7 time entries, completed 19 Sept 2026, 04:03)', admin_id, 'cee941ec580bc9de03df7d0e6', '2026-09-18 23:03:09'),
    ('c44138d234729942e49275956', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 21 Sept 2026, 17:14, 1h 9m in 1 time entry, completed 21 Sept 2026, 18:29)', admin_id, 'c006ca0b0e833eddff9852163', '2026-09-21 13:29:07'),
    ('cb1638a0b1012b88920a2232c', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 22 Sept 2026, 00:17, 5h 7m in 1 time entry, completed 22 Sept 2026, 05:29)', admin_id, 'cf800bbfce3c7087b8cdeddd3', '2026-09-22 00:29:00'),
    ('cc81ea7cf3d376c2d38296b48', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 22 Sept 2026, 00:10, 12h 24m in 8 time entries, completed 23 Sept 2026, 01:59)', admin_id, 'ca49473eb446364c3f371268a', '2026-09-22 20:59:50'),
    ('c1b3fcd241b5d121bf96439ab', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 23 Sept 2026, 00:18, 4h 37m in 1 time entry, completed 23 Sept 2026, 05:00)', admin_id, 'c554dfe0557da57bbd8f5ef29', '2026-09-23 00:00:00'),
    ('cb6e6306df2a3453b2881e7a9', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 23 Sept 2026, 17:16, 5h 45m in 5 time entries, completed 24 Sept 2026, 00:31)', admin_id, 'cf9828a41722571d4b301cefc', '2026-09-23 19:31:03'),
    ('c8ce3a7f37b1968c0a3c9e78e', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 24 Sept 2026, 01:47, 5h 3m in 3 time entries, completed 25 Sept 2026, 03:55)', admin_id, 'c5932f004645c4a51e2d2d566', '2026-09-24 22:55:08'),
    ('cabafb2ef4efa302385fa079d', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 24 Sept 2026, 01:41, 8h 19m in 9 time entries, completed 25 Sept 2026, 02:20)', admin_id, 'cb08eb5644ae67c57949968c3', '2026-09-24 21:20:27'),
    ('c69c44206f7f7e695bf3e8c5e', 'task.recorded', admin_name || ' recorded past work "Review – bank & credit card statement processing (ESP Worldwide LLC)" for ' || p3_name || ' (assigned 25 Sept 2026, 01:40, 5h 44m in 1 time entry, completed 25 Sept 2026, 07:29)', admin_id, 'cabea783cc628ba15727239fa', '2026-09-25 02:29:35'),
    ('c5ea112cdd74766e809fbe31c', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 25 Sept 2026, 03:50, 6h 22m in 3 time entries, completed 25 Sept 2026, 10:17)', admin_id, 'c8e6cd8734cbbedd163ca0798', '2026-09-25 05:17:53'),
    ('c27b5de97918e5916163f1741', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 25 Sept 2026, 17:08, 6h 13m in 6 time entries, completed 26 Sept 2026, 01:05)', admin_id, 'cec2194e2588732219a5e0100', '2026-09-25 20:05:14'),
    ('cd24068fb4d1aeba4b2986ab7', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 26 Sept 2026, 01:07, 1h 12m in 1 time entry, completed 26 Sept 2026, 02:25)', admin_id, 'c252efba9952def53cc48ff7b', '2026-09-25 21:25:31'),
    ('cbb89356159be8796b8932af7', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 28 Sept 2026, 20:25, 5h 8m in 3 time entries, completed 29 Sept 2026, 02:49)', admin_id, 'c34d480379f5a7634a10db409', '2026-09-28 21:49:19'),
    ('c682727cbc89796a9e97b727b', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 28 Sept 2026, 17:00, 4h 28m in 4 time entries, completed 28 Sept 2026, 22:23)', admin_id, 'c0c7c15a06f85ae516811a210', '2026-09-28 17:23:33'),
    ('cfaacbfae33066ef2fc504519', 'task.recorded', admin_name || ' recorded past work "Review – bank & credit card statement processing (ESP Worldwide LLC)" for ' || p3_name || ' (assigned 29 Sept 2026, 19:12, 3h 15m in 1 time entry, completed 29 Sept 2026, 22:33)', admin_id, 'c02d1c33a6d0abf0408298dec', '2026-09-29 17:33:21'),
    ('ccfce64999bb33111e026894c', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 29 Sept 2026, 02:44, 5h 6m in 5 time entries, completed 29 Sept 2026, 23:17)', admin_id, 'c43a825c262a885bb698618c3', '2026-09-29 18:17:38'),
    ('c5c15ec2dccb871379832976e', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 29 Sept 2026, 00:03, 7h 53m in 7 time entries, completed 30 Sept 2026, 01:59)', admin_id, 'ccd711ec30a0c04469c79d2b2', '2026-09-29 20:59:47'),
    ('c9d7e4da4b402fc80ff36196d', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p1_name || ' (assigned 29 Sept 2026, 23:55, 1h 44m in 2 time entries, completed 30 Sept 2026, 01:45)', admin_id, 'c1f3d5afa7067af31ebfc6ee0', '2026-09-29 20:45:56'),
    ('cb7d5153d7157ef5d861876d5', 'task.recorded', admin_name || ' recorded past work "Bank & credit card statement processing – ESP Worldwide LLC" for ' || p0_name || ' (assigned 30 Sept 2026, 17:07, 3h 51m in 4 time entries, completed 30 Sept 2026, 21:45)', admin_id, 'c9937a7b9e2ef994b386a667b', '2026-09-30 16:45:39')
  ON CONFLICT (id) DO NOTHING;
  INSERT INTO "Activity" (id, action, message, "actorId", "createdAt") VALUES
    ('cf514eaa5ad45b9a271bbd5c1', 'timesheet.imported', admin_name || ' imported 50 completed tasks (251h 3m) from "ClickUp time entries - ESP Worldwide LLC (Sep-26)"', admin_id, now());
  RAISE NOTICE 'ClickUp time entries - ESP Worldwide LLC (Sep-26): imported 50 tasks and 187 time entries (251h 3m).';
END
$import$;

-- ===== ESP Time sheet – task-wise summary (Oct-26 & Nov-26): 184 tasks, 758h 13m =====
DO $import$
DECLARE
  admin_id text; admin_name text; admin_domain text; client_id text; gen text; n int; log_ids text[];
  p0 text; p0_name text; p0_team text;
  p1 text; p1_name text; p1_team text;
  p2 text; p2_name text; p2_team text;
  pr0 text;
  pr1 text;
BEGIN
  IF EXISTS (SELECT 1 FROM "Activity" WHERE action = 'timesheet.imported' AND message LIKE '%ESP Time sheet – task-wise summary (Oct-26 & Nov-26)%') THEN
    RAISE NOTICE 'ESP Time sheet – task-wise summary (Oct-26 & Nov-26): already imported, skipped.'; RETURN;
  END IF;
  SELECT id, name, split_part(email, '@', 2) INTO admin_id, admin_name, admin_domain FROM "User"
    WHERE role = 'ADMIN' AND active ORDER BY "createdAt" LIMIT 1;
  IF admin_id IS NULL THEN RAISE EXCEPTION 'No active admin account found'; END IF;
  SELECT id INTO gen FROM "Channel" WHERE name = 'general' AND kind = 'PUBLIC' LIMIT 1;

  -- People: exact full name, otherwise the only account whose name contains the first name; else a new account.
  SELECT id INTO p0 FROM "User" WHERE lower(name) = lower('Ayesha Chen') ORDER BY "createdAt" LIMIT 1;
  IF p0 IS NULL THEN
    SELECT count(*), min(id) INTO n, p0 FROM "User" WHERE name ILIKE '%Ayesha%';
    IF n <> 1 THEN p0 := NULL; END IF;
  END IF;
  IF p0 IS NULL THEN
    p0 := 'c5ac46fa020e1c15bec848ec3';
    INSERT INTO "User" (id, name, email, "passwordHash", role, active, "createdAt")
      VALUES (p0, 'Ayesha Chen', 'ayesha.chen@' || admin_domain, '$2b$10$34hlt9haD/NRBW9U8pZwAuw50ELlpJgJ/WBIQp9ojunkgWh.Inxrq', 'ACCOUNTS_EXECUTIVE', true, now());
    IF gen IS NOT NULL THEN INSERT INTO "ChannelMember" ("channelId", "userId") VALUES (gen, p0) ON CONFLICT DO NOTHING; END IF;
    INSERT INTO "Activity" (id, action, message, "actorId", "createdAt")
      VALUES ('ca9b5168c579c14aad2148b18', 'user.created', admin_name || ' created accounts executive Ayesha Chen (time-sheet import)', admin_id, now())
      ON CONFLICT (id) DO NOTHING;
    RAISE NOTICE 'Created account % for Ayesha Chen: set the real email and a password under Users', 'ayesha.chen@' || admin_domain;
  END IF;
  SELECT name, "teamId" INTO p0_name, p0_team FROM "User" WHERE id = p0;
  SELECT id INTO p1 FROM "User" WHERE lower(name) = lower('Syed Huzaifa Sultan') ORDER BY "createdAt" LIMIT 1;
  IF p1 IS NULL THEN
    SELECT count(*), min(id) INTO n, p1 FROM "User" WHERE name ILIKE '%Huzaifa%';
    IF n <> 1 THEN p1 := NULL; END IF;
  END IF;
  IF p1 IS NULL THEN
    p1 := 'c82758889041ad479edc9c847';
    INSERT INTO "User" (id, name, email, "passwordHash", role, active, "createdAt")
      VALUES (p1, 'Syed Huzaifa Sultan', 'syed.huzaifa.sultan@' || admin_domain, '$2b$10$34hlt9haD/NRBW9U8pZwAuw50ELlpJgJ/WBIQp9ojunkgWh.Inxrq', 'ACCOUNTS_EXECUTIVE', true, now());
    IF gen IS NOT NULL THEN INSERT INTO "ChannelMember" ("channelId", "userId") VALUES (gen, p1) ON CONFLICT DO NOTHING; END IF;
    INSERT INTO "Activity" (id, action, message, "actorId", "createdAt")
      VALUES ('c72cbfbb8b6f1a8ed38502d68', 'user.created', admin_name || ' created accounts executive Syed Huzaifa Sultan (time-sheet import)', admin_id, now())
      ON CONFLICT (id) DO NOTHING;
    RAISE NOTICE 'Created account % for Syed Huzaifa Sultan: set the real email and a password under Users', 'syed.huzaifa.sultan@' || admin_domain;
  END IF;
  SELECT name, "teamId" INTO p1_name, p1_team FROM "User" WHERE id = p1;
  SELECT id INTO p2 FROM "User" WHERE lower(name) = lower('Talha Ahmed') ORDER BY "createdAt" LIMIT 1;
  IF p2 IS NULL THEN
    SELECT count(*), min(id) INTO n, p2 FROM "User" WHERE name ILIKE '%Talha%';
    IF n <> 1 THEN p2 := NULL; END IF;
  END IF;
  IF p2 IS NULL THEN
    p2 := 'cf997ced1af3eabbd06a2e948';
    INSERT INTO "User" (id, name, email, "passwordHash", role, active, "createdAt")
      VALUES (p2, 'Talha Ahmed', 'talha.ahmed@' || admin_domain, '$2b$10$34hlt9haD/NRBW9U8pZwAuw50ELlpJgJ/WBIQp9ojunkgWh.Inxrq', 'ACCOUNTS_EXECUTIVE', true, now());
    IF gen IS NOT NULL THEN INSERT INTO "ChannelMember" ("channelId", "userId") VALUES (gen, p2) ON CONFLICT DO NOTHING; END IF;
    INSERT INTO "Activity" (id, action, message, "actorId", "createdAt")
      VALUES ('cced91120203ea11b15cb32a8', 'user.created', admin_name || ' created accounts executive Talha Ahmed (time-sheet import)', admin_id, now())
      ON CONFLICT (id) DO NOTHING;
    RAISE NOTICE 'Created account % for Talha Ahmed: set the real email and a password under Users', 'talha.ahmed@' || admin_domain;
  END IF;
  SELECT name, "teamId" INTO p2_name, p2_team FROM "User" WHERE id = p2;

  -- Client (an existing ESP client is reused) and projects
  SELECT id INTO client_id FROM "Client" WHERE lower(name) = lower('ESP Group') ORDER BY "createdAt" LIMIT 1;
  IF client_id IS NULL THEN SELECT id INTO client_id FROM "Client" WHERE name ~* '^esp\M' ORDER BY "createdAt" LIMIT 1; END IF;
  IF client_id IS NULL THEN
    client_id := 'c68637e15dc9ab47080df08e7';
    INSERT INTO "Client" (id, name, description, "createdAt") VALUES (client_id, 'ESP Group', 'Multi-entity bookkeeping, intercompany reconciliation and financial statements. Entities: PBDC, Gobblin Sales (GS), Negrin Digital, Devonish, Refinement, RSS, ESP Medicinal, ESP Worldwide, EyeSpot, 2 Spot.', now());
  END IF;
  SELECT id INTO pr0 FROM "Project" WHERE "clientId" = client_id AND name = 'October 2026 – Bookkeeping cleanup & intercompany reconciliation' LIMIT 1;
  IF pr0 IS NULL THEN
    pr0 := 'ca02665adf5743e45c8b36943';
    INSERT INTO "Project" (id, name, description, "clientId", "managerId", "createdAt")
      VALUES (pr0, 'October 2026 – Bookkeeping cleanup & intercompany reconciliation', 'Cash activity ledgers, bank statement conversion, transaction categorisation, missing-transaction identification, intercompany (due-to/due-from) reconciliation and draft financials. Period: 1–31 Oct 2026.', client_id, (SELECT "managerId" FROM "Client" WHERE id = client_id), now());
  END IF;
  SELECT id INTO pr1 FROM "Project" WHERE "clientId" = client_id AND name = 'November 2026 – Financial statements & QBO finalisation' LIMIT 1;
  IF pr1 IS NULL THEN
    pr1 := 'c4c639c1e7728ecd1844d999c';
    INSERT INTO "Project" (id, name, description, "clientId", "managerId", "createdAt")
      VALUES (pr1, 'November 2026 – Financial statements & QBO finalisation', 'Draft and final financial statements per entity, LOC and loan schedules, client-comment adjustments, Excel reporting template, and QBO/QBD journal entry posting. Period: 1–25 Nov 2026.', client_id, (SELECT "managerId" FROM "Client" WHERE id = client_id), now());
  END IF;

  INSERT INTO "Task" (id, title, description, notes, status, priority, "dueDate", "startedAt", "completedAt", "totalSeconds",
    "finalNotes", "dueReminderSent", "createdAt", "updatedAt", "creatorId", "assigneeId", "teamId", "clientId", "projectId") VALUES
    ('c24ce0cd254dc556444e8b391', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Thursday, 1 October 2026
Entities: Negrin Digital, Devonish, Refinement
Work category: Intercompany transaction reconciliation

Team summary for the day:
Intercompany: reviewed three-entity transactions (Devonish, Negrin Digital, Refinement) at transaction level; Refinement payments treated as settlement of prior-year liabilities, not sales income. Ayesha: Negrin draft financials, QuickBooks file request. Huzaifa: cash activity ledger review, Citizens card statements uploaded.', 'Timesheet ref: ESP-TS-20261001-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-01 18:59:00', '2026-10-01 14:31:00', '2026-10-01 20:52:00', 22860, 'Negrin draft financials, QuickBooks file request.

1 session, 6h 21m logged.', true, '2026-10-01 14:26:00', '2026-10-01 20:52:00', admin_id, p0, p0_team, client_id, pr0),
    ('c4814d1993be66ae7548c23d5', 'Bank statement conversion', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Thursday, 1 October 2026
Entities: Negrin Digital, Devonish, Refinement
Work category: Bank statement conversion

Team summary for the day:
Intercompany: reviewed three-entity transactions (Devonish, Negrin Digital, Refinement) at transaction level; Refinement payments treated as settlement of prior-year liabilities, not sales income. Ayesha: Negrin draft financials, QuickBooks file request. Huzaifa: cash activity ledger review, Citizens card statements uploaded.', 'Timesheet ref: ESP-TS-20261001-AC-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-01 18:59:00', '2026-10-01 21:04:00', '2026-10-01 23:58:00', 10440, 'Negrin draft financials, QuickBooks file request.

1 session, 2h 54m logged.', true, '2026-10-01 20:59:00', '2026-10-01 23:58:00', admin_id, p0, p0_team, client_id, pr0),
    ('cfa875a5bb1c79de596822c82', 'Transactions categorisation / category merging', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Thursday, 1 October 2026
Entities: Negrin Digital, Devonish, Refinement
Work category: Transactions categorisation / category merging

Team summary for the day:
Intercompany: reviewed three-entity transactions (Devonish, Negrin Digital, Refinement) at transaction level; Refinement payments treated as settlement of prior-year liabilities, not sales income. Ayesha: Negrin draft financials, QuickBooks file request. Huzaifa: cash activity ledger review, Citizens card statements uploaded.', 'Timesheet ref: ESP-TS-20261001-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-01 18:59:00', '2026-10-01 14:49:00', '2026-10-01 19:48:00', 17100, 'Cash activity ledger review, Citizens card statements uploaded.

2 sessions, 4h 45m logged.', true, '2026-10-01 14:44:00', '2026-10-01 19:48:00', admin_id, p1, p1_team, client_id, pr0),
    ('c9b4a86fa7dce559e0d582cc6', 'Missing transaction identification', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 2 October 2026
Entities: Negrin Digital
Work category: Missing transaction identification

Team summary for the day:
Cash activity ledgers and bank transaction matching; unmatched items highlighted, not posted. Huzaifa: highlighted unclear transactions, checked Google Drive statements, applied edits, started master expense list. Ayesha: Negrin Digital draft, missing FNBO Amalgamated statements.', 'Timesheet ref: ESP-TS-20261002-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-02 18:59:00', '2026-10-02 13:53:00', '2026-10-02 22:59:00', 31500, 'Negrin Digital draft, missing FNBO Amalgamated statements.

2 sessions, 8h 45m logged.', true, '2026-10-02 13:48:00', '2026-10-02 22:59:00', admin_id, p0, p0_team, client_id, pr0),
    ('c4615f46fae49616e79afff72', 'Multiple rounds of revisions', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 2 October 2026
Entities: Negrin Digital
Work category: Multiple rounds of revisions

Team summary for the day:
Cash activity ledgers and bank transaction matching; unmatched items highlighted, not posted. Huzaifa: highlighted unclear transactions, checked Google Drive statements, applied edits, started master expense list. Ayesha: Negrin Digital draft, missing FNBO Amalgamated statements.', 'Timesheet ref: ESP-TS-20261002-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-02 18:59:00', '2026-10-02 14:51:00', '2026-10-02 18:30:00', 13140, 'Highlighted unclear transactions, checked Google Drive statements, applied edits, started master expense list.

1 session, 3h 39m logged.', true, '2026-10-02 14:46:00', '2026-10-02 18:30:00', admin_id, p1, p1_team, client_id, pr0),
    ('cdaeb976ad19746c3a6ee481d', 'Transactions categorisation / category merging', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 2 October 2026
Entities: Negrin Digital
Work category: Transactions categorisation / category merging

Team summary for the day:
Cash activity ledgers and bank transaction matching; unmatched items highlighted, not posted. Huzaifa: highlighted unclear transactions, checked Google Drive statements, applied edits, started master expense list. Ayesha: Negrin Digital draft, missing FNBO Amalgamated statements.', 'Timesheet ref: ESP-TS-20261002-HS-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-02 18:59:00', '2026-10-02 18:43:00', '2026-10-02 20:19:00', 5760, 'Highlighted unclear transactions, checked Google Drive statements, applied edits, started master expense list.

1 session, 1h 36m logged.', true, '2026-10-02 18:38:00', '2026-10-02 20:19:00', admin_id, p1, p1_team, client_id, pr0),
    ('cdb2ab26f2234f2ea717619e6', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 3 October 2026
Entities: Negrin Digital
Work category: Intercompany transaction reconciliation

Team summary for the day:
Bookkeeping cleanup and intercompany treatment. Huzaifa: separated Amex Cash Preferred expenses, checked vendor payment classes, recorded due-to/due-from entries, converted Nelnet loan and PayPal Loan Builder statements, updated Negrin Digital balances. Talha: verified contractor payment movement and recorded the entry. Ayesha: finalised financials.', 'Timesheet ref: ESP-TS-20261003-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-03 18:59:00', '2026-10-03 14:40:00', '2026-10-03 17:16:00', 9360, 'Finalised financials.

1 session, 2h 36m logged.', true, '2026-10-03 14:35:00', '2026-10-03 17:16:00', admin_id, p0, p0_team, client_id, pr0),
    ('c78618860a551e12ea15d5aee', 'Financial statement preparation & balancing', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 3 October 2026
Entities: Negrin Digital
Work category: Financial statement preparation & balancing

Team summary for the day:
Bookkeeping cleanup and intercompany treatment. Huzaifa: separated Amex Cash Preferred expenses, checked vendor payment classes, recorded due-to/due-from entries, converted Nelnet loan and PayPal Loan Builder statements, updated Negrin Digital balances. Talha: verified contractor payment movement and recorded the entry. Ayesha: finalised financials.', 'Timesheet ref: ESP-TS-20261003-AC-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-03 18:59:00', '2026-10-03 17:40:00', '2026-10-03 20:34:00', 10440, 'Finalised financials.

1 session, 2h 54m logged.', true, '2026-10-03 17:35:00', '2026-10-03 20:34:00', admin_id, p0, p0_team, client_id, pr0),
    ('ca7f0a0e5419e9475ab7f2a27', 'Transactions categorisation / category merging', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 3 October 2026
Entities: Negrin Digital
Work category: Transactions categorisation / category merging

Team summary for the day:
Bookkeeping cleanup and intercompany treatment. Huzaifa: separated Amex Cash Preferred expenses, checked vendor payment classes, recorded due-to/due-from entries, converted Nelnet loan and PayPal Loan Builder statements, updated Negrin Digital balances. Talha: verified contractor payment movement and recorded the entry. Ayesha: finalised financials.', 'Timesheet ref: ESP-TS-20261003-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-03 18:59:00', '2026-10-03 15:13:00', '2026-10-03 16:58:00', 6300, 'Separated Amex Cash Preferred expenses, checked vendor payment classes, recorded due-to/due-from entries, converted Nelnet loan and PayPal Loan Builder statements, updated Negrin Digital balances.

1 session, 1h 45m logged.', true, '2026-10-03 15:08:00', '2026-10-03 16:58:00', admin_id, p1, p1_team, client_id, pr0),
    ('c4d8b8955299d6dd8aeb24e98', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 3 October 2026
Entities: Negrin Digital
Work category: Intercompany transaction reconciliation

Team summary for the day:
Bookkeeping cleanup and intercompany treatment. Huzaifa: separated Amex Cash Preferred expenses, checked vendor payment classes, recorded due-to/due-from entries, converted Nelnet loan and PayPal Loan Builder statements, updated Negrin Digital balances. Talha: verified contractor payment movement and recorded the entry. Ayesha: finalised financials.', 'Timesheet ref: ESP-TS-20261003-HS-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-03 18:59:00', '2026-10-03 17:12:00', '2026-10-03 19:42:00', 9000, 'Separated Amex Cash Preferred expenses, checked vendor payment classes, recorded due-to/due-from entries, converted Nelnet loan and PayPal Loan Builder statements, updated Negrin Digital balances.

1 session, 2h 30m logged.', true, '2026-10-03 17:07:00', '2026-10-03 19:42:00', admin_id, p1, p1_team, client_id, pr0),
    ('c3db622ac1eda906e31d3a65f', 'Transactions categorisation / category merging', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 3 October 2026
Entities: Negrin Digital
Work category: Transactions categorisation / category merging

Team summary for the day:
Bookkeeping cleanup and intercompany treatment. Huzaifa: separated Amex Cash Preferred expenses, checked vendor payment classes, recorded due-to/due-from entries, converted Nelnet loan and PayPal Loan Builder statements, updated Negrin Digital balances. Talha: verified contractor payment movement and recorded the entry. Ayesha: finalised financials.', 'Timesheet ref: ESP-TS-20261003-TA-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-03 18:59:00', '2026-10-03 14:50:00', '2026-10-03 18:50:00', 14400, 'Verified contractor payment movement and recorded the entry.

1 session, 4h 00m logged.', true, '2026-10-03 14:45:00', '2026-10-03 18:50:00', admin_id, p2, p2_team, client_id, pr0),
    ('c5ac45f1968a695396b321517', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 3 October 2026
Entities: Negrin Digital
Work category: Intercompany transaction reconciliation

Team summary for the day:
Bookkeeping cleanup and intercompany treatment. Huzaifa: separated Amex Cash Preferred expenses, checked vendor payment classes, recorded due-to/due-from entries, converted Nelnet loan and PayPal Loan Builder statements, updated Negrin Digital balances. Talha: verified contractor payment movement and recorded the entry. Ayesha: finalised financials.', 'Timesheet ref: ESP-TS-20261003-TA-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-03 18:59:00', '2026-10-03 19:18:00', '2026-10-03 23:33:00', 15300, 'Verified contractor payment movement and recorded the entry.

1 session, 4h 15m logged.', true, '2026-10-03 19:13:00', '2026-10-03 23:33:00', admin_id, p2, p2_team, client_id, pr0),
    ('c73b6c66d53c54c3025009dec', 'Transactions categorisation / category merging', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Sunday, 4 October 2026
Entities: Negrin Digital, Devonish
Work category: Transactions categorisation / category merging

Team summary for the day:
Huzaifa: Amex expense and loan statements; Cash Activity Ledger categorisation per client comments; bank transaction identification against the cash ledger. Ayesha: Negrin financials compilation; Devonish intercompany transaction impact identification.', 'Timesheet ref: ESP-TS-20261004-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-04 18:59:00', '2026-10-04 14:42:00', '2026-10-04 17:45:00', 10980, 'Negrin financials compilation; Devonish intercompany transaction impact identification.

1 session, 3h 03m logged.', true, '2026-10-04 14:37:00', '2026-10-04 17:45:00', admin_id, p0, p0_team, client_id, pr0),
    ('c0dca7622103d5fa03bff2d78', 'Multiple rounds of revisions', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Sunday, 4 October 2026
Entities: Negrin Digital, Devonish
Work category: Multiple rounds of revisions

Team summary for the day:
Huzaifa: Amex expense and loan statements; Cash Activity Ledger categorisation per client comments; bank transaction identification against the cash ledger. Ayesha: Negrin financials compilation; Devonish intercompany transaction impact identification.', 'Timesheet ref: ESP-TS-20261004-AC-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-04 18:59:00', '2026-10-04 18:03:00', '2026-10-04 21:15:00', 11520, 'Negrin financials compilation; Devonish intercompany transaction impact identification.

1 session, 3h 12m logged.', true, '2026-10-04 17:58:00', '2026-10-04 21:15:00', admin_id, p0, p0_team, client_id, pr0),
    ('c2d28abd5c22ee64b192df412', 'Opening / closing balance reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Sunday, 4 October 2026
Entities: Negrin Digital, Devonish
Work category: Opening / closing balance reconciliation

Team summary for the day:
Huzaifa: Amex expense and loan statements; Cash Activity Ledger categorisation per client comments; bank transaction identification against the cash ledger. Ayesha: Negrin financials compilation; Devonish intercompany transaction impact identification.', 'Timesheet ref: ESP-TS-20261004-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-04 18:59:00', '2026-10-04 14:38:00', '2026-10-04 18:23:00', 13500, 'Amex expense and loan statements; Cash Activity Ledger categorisation per client comments; bank transaction identification against the cash ledger.

1 session, 3h 45m logged.', true, '2026-10-04 14:33:00', '2026-10-04 18:23:00', admin_id, p1, p1_team, client_id, pr0),
    ('cf1034b0fdad4380b9bd3255c', 'Opening / closing balance reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Monday, 5 October 2026
Work category: Opening / closing balance reconciliation

Team summary for the day:
Intercompany reconciliation, transactions categorisation and statement cleanup.', 'Timesheet ref: ESP-TS-20261005-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-05 18:59:00', '2026-10-05 14:38:00', '2026-10-05 19:44:00', 18360, 'Completed for the day: 1 session, 5h 06m logged.', true, '2026-10-05 14:33:00', '2026-10-05 19:44:00', admin_id, p0, p0_team, client_id, pr0),
    ('cf16c61809fcf55dfd8375bbd', 'Financial statement preparation & balancing', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Monday, 5 October 2026
Work category: Financial statement preparation & balancing

Team summary for the day:
Intercompany reconciliation, transactions categorisation and statement cleanup.', 'Timesheet ref: ESP-TS-20261005-AC-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-05 18:59:00', '2026-10-05 20:01:00', '2026-10-05 23:25:00', 12240, 'Completed for the day: 1 session, 3h 24m logged.', true, '2026-10-05 19:56:00', '2026-10-05 23:25:00', admin_id, p0, p0_team, client_id, pr0),
    ('cae1bc7cc85b7a77bad8e78b8', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Monday, 5 October 2026
Work category: Intercompany transaction reconciliation

Team summary for the day:
Intercompany reconciliation, transactions categorisation and statement cleanup.', 'Timesheet ref: ESP-TS-20261005-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-05 18:59:00', '2026-10-05 15:29:00', '2026-10-05 18:08:00', 9540, 'Completed for the day: 1 session, 2h 39m logged.', true, '2026-10-05 15:24:00', '2026-10-05 18:08:00', admin_id, p1, p1_team, client_id, pr0),
    ('c316d7a41b3772dae631cf9b3', 'Opening / closing balance reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Monday, 5 October 2026
Work category: Opening / closing balance reconciliation

Team summary for the day:
Intercompany reconciliation, transactions categorisation and statement cleanup.', 'Timesheet ref: ESP-TS-20261005-HS-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-05 18:59:00', '2026-10-05 18:20:00', '2026-10-05 20:56:00', 9360, 'Completed for the day: 1 session, 2h 36m logged.', true, '2026-10-05 18:15:00', '2026-10-05 20:56:00', admin_id, p1, p1_team, client_id, pr0),
    ('c8b2ef7383afe8182d40c70ca', 'Transactions categorisation / category merging', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Monday, 5 October 2026
Work category: Transactions categorisation / category merging

Team summary for the day:
Intercompany reconciliation, transactions categorisation and statement cleanup.', 'Timesheet ref: ESP-TS-20261005-TA-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-05 18:59:00', '2026-10-05 15:27:00', '2026-10-05 20:03:00', 15300, 'Completed for the day: 2 sessions, 4h 15m logged.', true, '2026-10-05 15:22:00', '2026-10-05 20:03:00', admin_id, p2, p2_team, client_id, pr0),
    ('c1ccceee0931ae69a1e314a49', 'Opening / closing balance reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Tuesday, 6 October 2026
Work category: Opening / closing balance reconciliation

Team summary for the day:
Statement cleanup, intercompany reconciliation and categorisation work; review schedule coordinated with the client.', 'Timesheet ref: ESP-TS-20261006-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-06 18:59:00', '2026-10-06 14:28:00', '2026-10-06 20:25:00', 21420, 'Completed for the day: 1 session, 5h 57m logged.', true, '2026-10-06 14:23:00', '2026-10-06 20:25:00', admin_id, p0, p0_team, client_id, pr0),
    ('ce8c2e282338ba07ce30ce3ec', 'Client-requested changes & discussions', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Tuesday, 6 October 2026
Work category: Client-requested changes & discussions

Team summary for the day:
Statement cleanup, intercompany reconciliation and categorisation work; review schedule coordinated with the client.', 'Timesheet ref: ESP-TS-20261006-AC-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-06 18:59:00', '2026-10-06 20:40:00', '2026-10-06 22:58:00', 8280, 'Completed for the day: 1 session, 2h 18m logged.', true, '2026-10-06 20:35:00', '2026-10-06 22:58:00', admin_id, p0, p0_team, client_id, pr0),
    ('c52f01912546a2f3634ff787a', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Tuesday, 6 October 2026
Work category: Intercompany transaction reconciliation

Team summary for the day:
Statement cleanup, intercompany reconciliation and categorisation work; review schedule coordinated with the client.', 'Timesheet ref: ESP-TS-20261006-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-06 18:59:00', '2026-10-06 14:40:00', '2026-10-06 17:31:00', 10260, 'Completed for the day: 1 session, 2h 51m logged.', true, '2026-10-06 14:35:00', '2026-10-06 17:31:00', admin_id, p1, p1_team, client_id, pr0),
    ('c631afeb235c87e7a033aa690', 'Client-requested changes & discussions', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Tuesday, 6 October 2026
Work category: Client-requested changes & discussions

Team summary for the day:
Statement cleanup, intercompany reconciliation and categorisation work; review schedule coordinated with the client.', 'Timesheet ref: ESP-TS-20261006-HS-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-06 18:59:00', '2026-10-06 17:43:00', '2026-10-06 19:37:00', 6840, 'Completed for the day: 1 session, 1h 54m logged.', true, '2026-10-06 17:38:00', '2026-10-06 19:37:00', admin_id, p1, p1_team, client_id, pr0),
    ('c903c1d68abd6f229129c67e3', 'Transactions categorisation / category merging', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Wednesday, 7 October 2026
Work category: Transactions categorisation / category merging

Team summary for the day:
Ayesha: continued statement cleanup; converted the education loan statement for deduction review; Bethpage home equity loan excluded from tax work. Intercompany reconciliation and categorisation continued.', 'Timesheet ref: ESP-TS-20261007-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-07 18:59:00', '2026-10-07 14:37:00', '2026-10-07 22:28:00', 27000, 'Continued statement cleanup; converted the education loan statement for deduction review; Bethpage home equity loan excluded from tax work. Intercompany reconciliation and categorisation continued.

2 sessions, 7h 30m logged.', true, '2026-10-07 14:32:00', '2026-10-07 22:28:00', admin_id, p0, p0_team, client_id, pr0),
    ('cd60a20dfd47ba9fef680720f', 'Multiple rounds of revisions', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Wednesday, 7 October 2026
Work category: Multiple rounds of revisions

Team summary for the day:
Ayesha: continued statement cleanup; converted the education loan statement for deduction review; Bethpage home equity loan excluded from tax work. Intercompany reconciliation and categorisation continued.', 'Timesheet ref: ESP-TS-20261007-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-07 18:59:00', '2026-10-07 15:23:00', '2026-10-07 19:02:00', 13140, 'Completed for the day: 1 session, 3h 39m logged.', true, '2026-10-07 15:18:00', '2026-10-07 19:02:00', admin_id, p1, p1_team, client_id, pr0),
    ('c3f13e7386c70f27bbbfb98a6', 'Transactions categorisation / category merging', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Wednesday, 7 October 2026
Work category: Transactions categorisation / category merging

Team summary for the day:
Ayesha: continued statement cleanup; converted the education loan statement for deduction review; Bethpage home equity loan excluded from tax work. Intercompany reconciliation and categorisation continued.', 'Timesheet ref: ESP-TS-20261007-HS-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-07 18:59:00', '2026-10-07 19:29:00', '2026-10-07 21:05:00', 5760, 'Completed for the day: 1 session, 1h 36m logged.', true, '2026-10-07 19:24:00', '2026-10-07 21:05:00', admin_id, p1, p1_team, client_id, pr0),
    ('cb1736cb3e2e132ebfc826162', 'Bank statement conversion', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Wednesday, 7 October 2026
Work category: Bank statement conversion

Team summary for the day:
Ayesha: continued statement cleanup; converted the education loan statement for deduction review; Bethpage home equity loan excluded from tax work. Intercompany reconciliation and categorisation continued.', 'Timesheet ref: ESP-TS-20261007-TA-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-07 18:59:00', '2026-10-07 14:56:00', '2026-10-07 20:24:00', 18900, 'Completed for the day: 2 sessions, 5h 15m logged.', true, '2026-10-07 14:51:00', '2026-10-07 20:24:00', admin_id, p2, p2_team, client_id, pr0),
    ('cef13d6ff08978c3a0c00f35c', 'Multiple rounds of revisions', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Thursday, 8 October 2026
Work category: Multiple rounds of revisions

Team summary for the day:
Intercompany reconciliation, transactions categorisation and statement cleanup.', 'Timesheet ref: ESP-TS-20261008-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-08 18:59:00', '2026-10-08 14:24:00', '2026-10-08 20:21:00', 21420, 'Completed for the day: 1 session, 5h 57m logged.', true, '2026-10-08 14:19:00', '2026-10-08 20:21:00', admin_id, p0, p0_team, client_id, pr0),
    ('c160a201f457a437d94c683fe', 'Client-requested changes & discussions', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Thursday, 8 October 2026
Work category: Client-requested changes & discussions

Team summary for the day:
Intercompany reconciliation, transactions categorisation and statement cleanup.', 'Timesheet ref: ESP-TS-20261008-AC-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-08 18:59:00', '2026-10-08 20:42:00', '2026-10-08 23:30:00', 10080, 'Completed for the day: 1 session, 2h 48m logged.', true, '2026-10-08 20:37:00', '2026-10-08 23:30:00', admin_id, p0, p0_team, client_id, pr0),
    ('cbb66ef5d3cdc79caab80acf4', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Thursday, 8 October 2026
Work category: Intercompany transaction reconciliation

Team summary for the day:
Intercompany reconciliation, transactions categorisation and statement cleanup.', 'Timesheet ref: ESP-TS-20261008-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-08 18:59:00', '2026-10-08 15:19:00', '2026-10-08 17:25:00', 7560, 'Completed for the day: 1 session, 2h 06m logged.', true, '2026-10-08 15:14:00', '2026-10-08 17:25:00', admin_id, p1, p1_team, client_id, pr0),
    ('cf40a5753ae2c084c6afd451b', 'Transactions categorisation / category merging', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Thursday, 8 October 2026
Work category: Transactions categorisation / category merging

Team summary for the day:
Intercompany reconciliation, transactions categorisation and statement cleanup.', 'Timesheet ref: ESP-TS-20261008-HS-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-08 18:59:00', '2026-10-08 17:45:00', '2026-10-08 20:24:00', 9540, 'Completed for the day: 1 session, 2h 39m logged.', true, '2026-10-08 17:40:00', '2026-10-08 20:24:00', admin_id, p1, p1_team, client_id, pr0),
    ('cb29dd5ab3cc8006786e90de4', 'Transactions categorisation / category merging', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Thursday, 8 October 2026
Work category: Transactions categorisation / category merging

Team summary for the day:
Intercompany reconciliation, transactions categorisation and statement cleanup.', 'Timesheet ref: ESP-TS-20261008-TA-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-08 18:59:00', '2026-10-08 15:32:00', '2026-10-08 18:17:00', 9900, 'Completed for the day: 1 session, 2h 45m logged.', true, '2026-10-08 15:27:00', '2026-10-08 18:17:00', admin_id, p2, p2_team, client_id, pr0),
    ('c5a888c392d5ea81aa84763d0', 'Missing transaction identification', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Thursday, 8 October 2026
Work category: Missing transaction identification

Team summary for the day:
Intercompany reconciliation, transactions categorisation and statement cleanup.', 'Timesheet ref: ESP-TS-20261008-TA-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-08 18:59:00', '2026-10-08 18:33:00', '2026-10-08 20:18:00', 6300, 'Completed for the day: 1 session, 1h 45m logged.', true, '2026-10-08 18:28:00', '2026-10-08 20:18:00', admin_id, p2, p2_team, client_id, pr0),
    ('c1423a3677d44ee789135a4b7', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 9 October 2026
Entities: PBDC, Gobblin Sales (GS), Negrin Digital, Devonish
Work category: Intercompany transaction reconciliation

Team summary for the day:
Ayesha: checked due-to/due-from balances and sister transactions across entities; prepared entity-level summary. Huzaifa: completed accounting adjustments. Priority entities: PBDC, Gobblin Sales, Negrin and Devonish.', 'Timesheet ref: ESP-TS-20261009-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-09 18:59:00', '2026-10-09 14:26:00', '2026-10-10 00:28:00', 35100, 'Checked due-to/due-from balances and sister transactions across entities; prepared entity-level summary.

2 sessions, 9h 45m logged.', true, '2026-10-09 14:21:00', '2026-10-10 00:28:00', admin_id, p0, p0_team, client_id, pr0),
    ('c8a85e9449cf9b5e19f142f1b', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 9 October 2026
Entities: PBDC, Gobblin Sales (GS), Negrin Digital, Devonish
Work category: Intercompany transaction reconciliation

Team summary for the day:
Ayesha: checked due-to/due-from balances and sister transactions across entities; prepared entity-level summary. Huzaifa: completed accounting adjustments. Priority entities: PBDC, Gobblin Sales, Negrin and Devonish.', 'Timesheet ref: ESP-TS-20261009-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-09 18:59:00', '2026-10-09 15:15:00', '2026-10-09 18:33:00', 11880, 'Completed accounting adjustments. Priority entities: PBDC, Gobblin Sales, Negrin and Devonish.

1 session, 3h 18m logged.', true, '2026-10-09 15:10:00', '2026-10-09 18:33:00', admin_id, p1, p1_team, client_id, pr0),
    ('c37fade3032324a2461912c42', 'Financial statement preparation & balancing', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 9 October 2026
Entities: PBDC, Gobblin Sales (GS), Negrin Digital, Devonish
Work category: Financial statement preparation & balancing

Team summary for the day:
Ayesha: checked due-to/due-from balances and sister transactions across entities; prepared entity-level summary. Huzaifa: completed accounting adjustments. Priority entities: PBDC, Gobblin Sales, Negrin and Devonish.', 'Timesheet ref: ESP-TS-20261009-HS-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-09 18:59:00', '2026-10-09 18:47:00', '2026-10-09 20:14:00', 5220, 'Completed accounting adjustments. Priority entities: PBDC, Gobblin Sales, Negrin and Devonish.

1 session, 1h 27m logged.', true, '2026-10-09 18:42:00', '2026-10-09 20:14:00', admin_id, p1, p1_team, client_id, pr0),
    ('ced442943d33e5a136ee31f11', 'Transactions categorisation / category merging', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 9 October 2026
Entities: PBDC, Gobblin Sales (GS), Negrin Digital, Devonish
Work category: Transactions categorisation / category merging

Team summary for the day:
Ayesha: checked due-to/due-from balances and sister transactions across entities; prepared entity-level summary. Huzaifa: completed accounting adjustments. Priority entities: PBDC, Gobblin Sales, Negrin and Devonish.', 'Timesheet ref: ESP-TS-20261009-TA-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-09 18:59:00', '2026-10-09 14:46:00', '2026-10-09 19:32:00', 16200, 'Completed for the day: 2 sessions, 4h 30m logged.', true, '2026-10-09 14:41:00', '2026-10-09 19:32:00', admin_id, p2, p2_team, client_id, pr0),
    ('cb26f0e1b2e0668415dd571d1', 'Transactions categorisation / category merging', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 10 October 2026
Entities: Gobblin Sales (GS), Negrin Digital
Work category: Transactions categorisation / category merging

Team summary for the day:
Ayesha: reconciled due-to/due-from and AR/AP balances; recorded Negrin Digital residual income ($25,214.45); cleared closed account through cash clearing; intercompany renewals and corrections (equipment lease to Gobblin Sales); PayPal and Sitting Room Gallery classification. Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261010-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-10 18:59:00', '2026-10-10 14:48:00', '2026-10-10 17:51:00', 10980, 'Reconciled due-to/due-from and AR/AP balances; recorded Negrin Digital residual income ($25,214.45); cleared closed account through cash clearing; intercompany renewals and corrections (equipment lease to Gobblin Sales); PayPal and Sitting Room Gallery classification. financials and intercompany transactions.

1 session, 3h 03m logged.', true, '2026-10-10 14:43:00', '2026-10-10 17:51:00', admin_id, p0, p0_team, client_id, pr0),
    ('c73cf111fbe08b18f9b849ddc', 'Client-requested changes & discussions', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 10 October 2026
Entities: Gobblin Sales (GS), Negrin Digital
Work category: Client-requested changes & discussions

Team summary for the day:
Ayesha: reconciled due-to/due-from and AR/AP balances; recorded Negrin Digital residual income ($25,214.45); cleared closed account through cash clearing; intercompany renewals and corrections (equipment lease to Gobblin Sales); PayPal and Sitting Room Gallery classification. Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261010-AC-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-10 18:59:00', '2026-10-10 18:14:00', '2026-10-10 20:56:00', 9720, 'Reconciled due-to/due-from and AR/AP balances; recorded Negrin Digital residual income ($25,214.45); cleared closed account through cash clearing; intercompany renewals and corrections (equipment lease to Gobblin Sales); PayPal and Sitting Room Gallery classification. financials and intercompany transactions.

1 session, 2h 42m logged.', true, '2026-10-10 18:09:00', '2026-10-10 20:56:00', admin_id, p0, p0_team, client_id, pr0),
    ('c727d05aeafb61207d855b064', 'Opening / closing balance reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 10 October 2026
Entities: Gobblin Sales (GS), Negrin Digital
Work category: Opening / closing balance reconciliation

Team summary for the day:
Ayesha: reconciled due-to/due-from and AR/AP balances; recorded Negrin Digital residual income ($25,214.45); cleared closed account through cash clearing; intercompany renewals and corrections (equipment lease to Gobblin Sales); PayPal and Sitting Room Gallery classification. Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261010-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-10 18:59:00', '2026-10-10 14:38:00', '2026-10-10 17:32:00', 10440, 'Bank categorisation verification; helped Ayesha with intercompany.

1 session, 2h 54m logged.', true, '2026-10-10 14:33:00', '2026-10-10 17:32:00', admin_id, p1, p1_team, client_id, pr0),
    ('c017929ee32fb5586045ef40e', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 10 October 2026
Entities: Gobblin Sales (GS), Negrin Digital
Work category: Intercompany transaction reconciliation

Team summary for the day:
Ayesha: reconciled due-to/due-from and AR/AP balances; recorded Negrin Digital residual income ($25,214.45); cleared closed account through cash clearing; intercompany renewals and corrections (equipment lease to Gobblin Sales); PayPal and Sitting Room Gallery classification. Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261010-HS-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-10 18:59:00', '2026-10-10 17:43:00', '2026-10-10 19:04:00', 4860, 'Bank categorisation verification; helped Ayesha with intercompany.

1 session, 1h 21m logged.', true, '2026-10-10 17:38:00', '2026-10-10 19:04:00', admin_id, p1, p1_team, client_id, pr0),
    ('ce32a269b337dc3abad0a63b4', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Sunday, 11 October 2026
Work category: Intercompany transaction reconciliation

Team summary for the day:
Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261011-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-11 18:59:00', '2026-10-11 14:33:00', '2026-10-11 17:36:00', 10980, 'Financials and intercompany transactions.

1 session, 3h 03m logged.', true, '2026-10-11 14:28:00', '2026-10-11 17:36:00', admin_id, p0, p0_team, client_id, pr0),
    ('c8ca403ffac0673ba2cb46d62', 'Financial statement preparation & balancing', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Sunday, 11 October 2026
Work category: Financial statement preparation & balancing

Team summary for the day:
Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261011-AC-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-11 18:59:00', '2026-10-11 18:03:00', '2026-10-11 20:45:00', 9720, 'Financials and intercompany transactions.

1 session, 2h 42m logged.', true, '2026-10-11 17:58:00', '2026-10-11 20:45:00', admin_id, p0, p0_team, client_id, pr0),
    ('cf231fa470440ee17148584d4', 'Bank statement conversion', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Sunday, 11 October 2026
Work category: Bank statement conversion

Team summary for the day:
Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261011-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-11 18:59:00', '2026-10-11 15:29:00', '2026-10-11 17:35:00', 7560, 'Bank categorisation verification; helped Ayesha with intercompany.

1 session, 2h 06m logged.', true, '2026-10-11 15:24:00', '2026-10-11 17:35:00', admin_id, p1, p1_team, client_id, pr0),
    ('cd4a859c9cffa06c0a5dc560a', 'Financial statement preparation & balancing', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Sunday, 11 October 2026
Work category: Financial statement preparation & balancing

Team summary for the day:
Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261011-HS-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-11 18:59:00', '2026-10-11 17:59:00', '2026-10-11 20:08:00', 7740, 'Bank categorisation verification; helped Ayesha with intercompany.

1 session, 2h 09m logged.', true, '2026-10-11 17:54:00', '2026-10-11 20:08:00', admin_id, p1, p1_team, client_id, pr0),
    ('ccd7acdceacb4b10d7e248499', 'Opening / closing balance reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Monday, 12 October 2026
Work category: Opening / closing balance reconciliation

Team summary for the day:
Intercompany reconciliation, transactions categorisation and statement cleanup.', 'Timesheet ref: ESP-TS-20261012-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-12 18:59:00', '2026-10-12 13:48:00', '2026-10-12 18:39:00', 17460, 'Completed for the day: 1 session, 4h 51m logged.', true, '2026-10-12 13:43:00', '2026-10-12 18:39:00', admin_id, p0, p0_team, client_id, pr0),
    ('ceae16a763bce8e2c736b9ac2', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Monday, 12 October 2026
Work category: Intercompany transaction reconciliation

Team summary for the day:
Intercompany reconciliation, transactions categorisation and statement cleanup.', 'Timesheet ref: ESP-TS-20261012-AC-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-12 18:59:00', '2026-10-12 18:56:00', '2026-10-12 22:35:00', 13140, 'Completed for the day: 1 session, 3h 39m logged.', true, '2026-10-12 18:51:00', '2026-10-12 22:35:00', admin_id, p0, p0_team, client_id, pr0),
    ('cd46703a039ba0bf724cfe67a', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Monday, 12 October 2026
Work category: Intercompany transaction reconciliation

Team summary for the day:
Intercompany reconciliation, transactions categorisation and statement cleanup.', 'Timesheet ref: ESP-TS-20261012-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-12 18:59:00', '2026-10-12 15:09:00', '2026-10-12 17:36:00', 8820, 'Completed for the day: 1 session, 2h 27m logged.', true, '2026-10-12 15:04:00', '2026-10-12 17:36:00', admin_id, p1, p1_team, client_id, pr0),
    ('c1ff67543306e6a0fdb4d1c76', 'Transactions categorisation / category merging', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Monday, 12 October 2026
Work category: Transactions categorisation / category merging

Team summary for the day:
Intercompany reconciliation, transactions categorisation and statement cleanup.', 'Timesheet ref: ESP-TS-20261012-HS-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-12 18:59:00', '2026-10-12 18:04:00', '2026-10-12 20:52:00', 10080, 'Completed for the day: 1 session, 2h 48m logged.', true, '2026-10-12 17:59:00', '2026-10-12 20:52:00', admin_id, p1, p1_team, client_id, pr0),
    ('cf0408a97fe4a9ca75e4ab4f7', 'Bank statement conversion', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Monday, 12 October 2026
Work category: Bank statement conversion

Team summary for the day:
Intercompany reconciliation, transactions categorisation and statement cleanup.', 'Timesheet ref: ESP-TS-20261012-TA-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-12 18:59:00', '2026-10-12 14:44:00', '2026-10-12 16:59:00', 8100, 'Completed for the day: 1 session, 2h 15m logged.', true, '2026-10-12 14:39:00', '2026-10-12 16:59:00', admin_id, p2, p2_team, client_id, pr0),
    ('c7f1ecbc1dc86cd53590efaf8', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Tuesday, 13 October 2026
Entities: PBDC, Negrin Digital, Devonish
Work category: Intercompany transaction reconciliation

Team summary for the day:
Ayesha: reworked Devonish AR/AP; Negrin draft. Huzaifa: master expense list; verified USAA account and Genus bank statements. PBDC accounts reviewed; credit card revenue recorded net of fees; unmatched items to cash clearing.', 'Timesheet ref: ESP-TS-20261013-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-13 18:59:00', '2026-10-13 13:54:00', '2026-10-13 19:21:00', 19620, 'Reworked Devonish AR/AP; Negrin draft.

1 session, 5h 27m logged.', true, '2026-10-13 13:49:00', '2026-10-13 19:21:00', admin_id, p0, p0_team, client_id, pr0),
    ('c74a9099711c054d7df693b90', 'Multiple rounds of revisions', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Tuesday, 13 October 2026
Entities: PBDC, Negrin Digital, Devonish
Work category: Multiple rounds of revisions

Team summary for the day:
Ayesha: reworked Devonish AR/AP; Negrin draft. Huzaifa: master expense list; verified USAA account and Genus bank statements. PBDC accounts reviewed; credit card revenue recorded net of fees; unmatched items to cash clearing.', 'Timesheet ref: ESP-TS-20261013-AC-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-13 18:59:00', '2026-10-13 19:45:00', '2026-10-14 00:03:00', 15480, 'Reworked Devonish AR/AP; Negrin draft.

1 session, 4h 18m logged.', true, '2026-10-13 19:40:00', '2026-10-14 00:03:00', admin_id, p0, p0_team, client_id, pr0),
    ('cc375eb8ec5528e11a01f7aa7', 'Client-requested changes & discussions', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Tuesday, 13 October 2026
Entities: PBDC, Negrin Digital, Devonish
Work category: Client-requested changes & discussions

Team summary for the day:
Ayesha: reworked Devonish AR/AP; Negrin draft. Huzaifa: master expense list; verified USAA account and Genus bank statements. PBDC accounts reviewed; credit card revenue recorded net of fees; unmatched items to cash clearing.', 'Timesheet ref: ESP-TS-20261013-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-13 18:59:00', '2026-10-13 15:03:00', '2026-10-13 17:09:00', 7560, 'Master expense list; verified USAA account and Genus bank statements. PBDC accounts reviewed; credit card revenue recorded net of fees; unmatched items to cash clearing.

1 session, 2h 06m logged.', true, '2026-10-13 14:58:00', '2026-10-13 17:09:00', admin_id, p1, p1_team, client_id, pr0),
    ('cf33b9db219ff84fcacb3b2de', 'Opening / closing balance reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Tuesday, 13 October 2026
Entities: PBDC, Negrin Digital, Devonish
Work category: Opening / closing balance reconciliation

Team summary for the day:
Ayesha: reworked Devonish AR/AP; Negrin draft. Huzaifa: master expense list; verified USAA account and Genus bank statements. PBDC accounts reviewed; credit card revenue recorded net of fees; unmatched items to cash clearing.', 'Timesheet ref: ESP-TS-20261013-HS-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-13 18:59:00', '2026-10-13 17:32:00', '2026-10-13 20:11:00', 9540, 'Master expense list; verified USAA account and Genus bank statements. PBDC accounts reviewed; credit card revenue recorded net of fees; unmatched items to cash clearing.

1 session, 2h 39m logged.', true, '2026-10-13 17:27:00', '2026-10-13 20:11:00', admin_id, p1, p1_team, client_id, pr0),
    ('c421ed9e03efb42b77d741693', 'Transactions categorisation / category merging', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Tuesday, 13 October 2026
Entities: PBDC, Negrin Digital, Devonish
Work category: Transactions categorisation / category merging

Team summary for the day:
Ayesha: reworked Devonish AR/AP; Negrin draft. Huzaifa: master expense list; verified USAA account and Genus bank statements. PBDC accounts reviewed; credit card revenue recorded net of fees; unmatched items to cash clearing.', 'Timesheet ref: ESP-TS-20261013-TA-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-13 18:59:00', '2026-10-13 14:54:00', '2026-10-13 16:24:00', 5400, 'Completed for the day: 1 session, 1h 30m logged.', true, '2026-10-13 14:49:00', '2026-10-13 16:24:00', admin_id, p2, p2_team, client_id, pr0),
    ('c951bab7a7c125417cdb78857', 'Opening / closing balance reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Wednesday, 14 October 2026
Entities: Gobblin Sales (GS), Negrin Digital, Devonish
Work category: Opening / closing balance reconciliation

Team summary for the day:
Huzaifa: reviewed Gobblin Sales transactions and categorised per client comments; separated cash sales in Cash Activity Ledgers. Ayesha: revised Negrin and Devonish financials per client comments; intercompany agreements, accrual basis, 2025 agreements. Talha: reviewed Cash Activity as of 2025, updated per client comments, identified cash clearing transactions.', 'Timesheet ref: ESP-TS-20261014-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-14 18:59:00', '2026-10-14 14:16:00', '2026-10-14 19:07:00', 17460, 'Revised Negrin and Devonish financials per client comments; intercompany agreements, accrual basis, 2025 agreements.

1 session, 4h 51m logged.', true, '2026-10-14 14:11:00', '2026-10-14 19:07:00', admin_id, p0, p0_team, client_id, pr0),
    ('c7161d2ae8a68e73ca7db7d21', 'Transactions categorisation / category merging', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Wednesday, 14 October 2026
Entities: Gobblin Sales (GS), Negrin Digital, Devonish
Work category: Transactions categorisation / category merging

Team summary for the day:
Huzaifa: reviewed Gobblin Sales transactions and categorised per client comments; separated cash sales in Cash Activity Ledgers. Ayesha: revised Negrin and Devonish financials per client comments; intercompany agreements, accrual basis, 2025 agreements. Talha: reviewed Cash Activity as of 2025, updated per client comments, identified cash clearing transactions.', 'Timesheet ref: ESP-TS-20261014-AC-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-14 18:59:00', '2026-10-14 19:32:00', '2026-10-14 23:11:00', 13140, 'Revised Negrin and Devonish financials per client comments; intercompany agreements, accrual basis, 2025 agreements.

1 session, 3h 39m logged.', true, '2026-10-14 19:27:00', '2026-10-14 23:11:00', admin_id, p0, p0_team, client_id, pr0),
    ('cd7282552549c0058536b2581', 'Missing transaction identification', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Wednesday, 14 October 2026
Entities: Gobblin Sales (GS), Negrin Digital, Devonish
Work category: Missing transaction identification

Team summary for the day:
Huzaifa: reviewed Gobblin Sales transactions and categorised per client comments; separated cash sales in Cash Activity Ledgers. Ayesha: revised Negrin and Devonish financials per client comments; intercompany agreements, accrual basis, 2025 agreements. Talha: reviewed Cash Activity as of 2025, updated per client comments, identified cash clearing transactions.', 'Timesheet ref: ESP-TS-20261014-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-14 18:59:00', '2026-10-14 14:57:00', '2026-10-14 18:33:00', 12960, 'Reviewed Gobblin Sales transactions and categorised per client comments; separated cash sales in Cash Activity Ledgers.

1 session, 3h 36m logged.', true, '2026-10-14 14:52:00', '2026-10-14 18:33:00', admin_id, p1, p1_team, client_id, pr0),
    ('cc996db92a150f21bf2504865', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Wednesday, 14 October 2026
Entities: Gobblin Sales (GS), Negrin Digital, Devonish
Work category: Intercompany transaction reconciliation

Team summary for the day:
Huzaifa: reviewed Gobblin Sales transactions and categorised per client comments; separated cash sales in Cash Activity Ledgers. Ayesha: revised Negrin and Devonish financials per client comments; intercompany agreements, accrual basis, 2025 agreements. Talha: reviewed Cash Activity as of 2025, updated per client comments, identified cash clearing transactions.', 'Timesheet ref: ESP-TS-20261014-HS-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-14 18:59:00', '2026-10-14 19:01:00', '2026-10-14 21:40:00', 9540, 'Reviewed Gobblin Sales transactions and categorised per client comments; separated cash sales in Cash Activity Ledgers.

1 session, 2h 39m logged.', true, '2026-10-14 18:56:00', '2026-10-14 21:40:00', admin_id, p1, p1_team, client_id, pr0),
    ('cc73be9f68f8b8e811da822a7', 'Missing transaction identification', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Wednesday, 14 October 2026
Entities: Gobblin Sales (GS), Negrin Digital, Devonish
Work category: Missing transaction identification

Team summary for the day:
Huzaifa: reviewed Gobblin Sales transactions and categorised per client comments; separated cash sales in Cash Activity Ledgers. Ayesha: revised Negrin and Devonish financials per client comments; intercompany agreements, accrual basis, 2025 agreements. Talha: reviewed Cash Activity as of 2025, updated per client comments, identified cash clearing transactions.', 'Timesheet ref: ESP-TS-20261014-TA-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-14 18:59:00', '2026-10-14 15:13:00', '2026-10-14 21:19:00', 21960, 'Reviewed Cash Activity as of 2025, updated per client comments, identified cash clearing transactions.

1 session, 6h 06m logged.', true, '2026-10-14 15:08:00', '2026-10-14 21:19:00', admin_id, p2, p2_team, client_id, pr0),
    ('c17fed23bfa346accc30123ee', 'Transactions categorisation / category merging', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Wednesday, 14 October 2026
Entities: Gobblin Sales (GS), Negrin Digital, Devonish
Work category: Transactions categorisation / category merging

Team summary for the day:
Huzaifa: reviewed Gobblin Sales transactions and categorised per client comments; separated cash sales in Cash Activity Ledgers. Ayesha: revised Negrin and Devonish financials per client comments; intercompany agreements, accrual basis, 2025 agreements. Talha: reviewed Cash Activity as of 2025, updated per client comments, identified cash clearing transactions.', 'Timesheet ref: ESP-TS-20261014-TA-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-14 18:59:00', '2026-10-14 21:36:00', '2026-10-14 23:45:00', 7740, 'Reviewed Cash Activity as of 2025, updated per client comments, identified cash clearing transactions.

1 session, 2h 09m logged.', true, '2026-10-14 21:31:00', '2026-10-14 23:45:00', admin_id, p2, p2_team, client_id, pr0),
    ('ce0af38631e2d7ae1cbcc1da0', 'Transactions categorisation / category merging', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Thursday, 15 October 2026
Entities: Negrin Digital, Devonish
Work category: Transactions categorisation / category merging

Team summary for the day:
Huzaifa: Cash Activity Ledger categorisation, cash wages vs bank wages, cash clearing account review, rent transactions; separated cash-clearing items and compared ledger versions. Ayesha: Negrin and Devonish draft financials per client comments; Devonish classifications, intercompany balances, vendor liabilities.', 'Timesheet ref: ESP-TS-20261015-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-15 18:59:00', '2026-10-15 14:20:00', '2026-10-16 00:19:00', 35100, 'Negrin and Devonish draft financials per client comments; Devonish classifications, intercompany balances, vendor liabilities.

2 sessions, 9h 45m logged.', true, '2026-10-15 14:15:00', '2026-10-16 00:19:00', admin_id, p0, p0_team, client_id, pr0),
    ('c9ad35990de7526e6a67c8a07', 'Opening / closing balance reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Thursday, 15 October 2026
Entities: Negrin Digital, Devonish
Work category: Opening / closing balance reconciliation

Team summary for the day:
Huzaifa: Cash Activity Ledger categorisation, cash wages vs bank wages, cash clearing account review, rent transactions; separated cash-clearing items and compared ledger versions. Ayesha: Negrin and Devonish draft financials per client comments; Devonish classifications, intercompany balances, vendor liabilities.', 'Timesheet ref: ESP-TS-20261015-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-15 18:59:00', '2026-10-15 14:33:00', '2026-10-15 18:06:00', 12780, 'Cash Activity Ledger categorisation, cash wages vs bank wages, cash clearing account review, rent transactions; separated cash-clearing items and compared ledger versions.

1 session, 3h 33m logged.', true, '2026-10-15 14:28:00', '2026-10-15 18:06:00', admin_id, p1, p1_team, client_id, pr0),
    ('c3c994550d7f5e107ad7a0631', 'Missing transaction identification', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Thursday, 15 October 2026
Entities: Negrin Digital, Devonish
Work category: Missing transaction identification

Team summary for the day:
Huzaifa: Cash Activity Ledger categorisation, cash wages vs bank wages, cash clearing account review, rent transactions; separated cash-clearing items and compared ledger versions. Ayesha: Negrin and Devonish draft financials per client comments; Devonish classifications, intercompany balances, vendor liabilities.', 'Timesheet ref: ESP-TS-20261015-HS-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-15 18:59:00', '2026-10-15 18:32:00', '2026-10-15 21:14:00', 9720, 'Cash Activity Ledger categorisation, cash wages vs bank wages, cash clearing account review, rent transactions; separated cash-clearing items and compared ledger versions.

1 session, 2h 42m logged.', true, '2026-10-15 18:27:00', '2026-10-15 21:14:00', admin_id, p1, p1_team, client_id, pr0),
    ('cd0246fc0e576b265f85e06aa', 'Client-requested changes & discussions', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 16 October 2026
Entities: Negrin Digital
Work category: Client-requested changes & discussions

Team summary for the day:
Ayesha & Huzaifa: Negrin categorisation; confirmed intercompany transactions. Huzaifa: updated cash sheet per client comments.', 'Timesheet ref: ESP-TS-20261016-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-16 18:59:00', '2026-10-16 14:14:00', '2026-10-16 21:02:00', 24480, 'Negrin categorisation; confirmed intercompany transactions.

1 session, 6h 48m logged.', true, '2026-10-16 14:09:00', '2026-10-16 21:02:00', admin_id, p0, p0_team, client_id, pr0),
    ('cd2a87210a276f7dcaf01d82b', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 16 October 2026
Entities: Negrin Digital
Work category: Intercompany transaction reconciliation

Team summary for the day:
Ayesha & Huzaifa: Negrin categorisation; confirmed intercompany transactions. Huzaifa: updated cash sheet per client comments.', 'Timesheet ref: ESP-TS-20261016-AC-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-16 18:59:00', '2026-10-16 21:18:00', '2026-10-16 23:45:00', 8820, 'Negrin categorisation; confirmed intercompany transactions.

1 session, 2h 27m logged.', true, '2026-10-16 21:13:00', '2026-10-16 23:45:00', admin_id, p0, p0_team, client_id, pr0),
    ('c3c309a029a728b24180c014a', 'Multiple rounds of revisions', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 16 October 2026
Entities: Negrin Digital
Work category: Multiple rounds of revisions

Team summary for the day:
Ayesha & Huzaifa: Negrin categorisation; confirmed intercompany transactions. Huzaifa: updated cash sheet per client comments.', 'Timesheet ref: ESP-TS-20261016-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-16 18:59:00', '2026-10-16 14:39:00', '2026-10-16 18:09:00', 12600, 'Negrin categorisation; confirmed intercompany transactions. updated cash sheet per client comments.

1 session, 3h 30m logged.', true, '2026-10-16 14:34:00', '2026-10-16 18:09:00', admin_id, p1, p1_team, client_id, pr0),
    ('cc7c4a2bcd6cdcba41e91f2bc', 'Financial statement preparation & balancing', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 16 October 2026
Entities: Negrin Digital
Work category: Financial statement preparation & balancing

Team summary for the day:
Ayesha & Huzaifa: Negrin categorisation; confirmed intercompany transactions. Huzaifa: updated cash sheet per client comments.', 'Timesheet ref: ESP-TS-20261016-HS-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-16 18:59:00', '2026-10-16 18:26:00', '2026-10-16 20:41:00', 8100, 'Negrin categorisation; confirmed intercompany transactions. updated cash sheet per client comments.

1 session, 2h 15m logged.', true, '2026-10-16 18:21:00', '2026-10-16 20:41:00', admin_id, p1, p1_team, client_id, pr0),
    ('cd2b056a3c874d0058ca898e4', 'Opening / closing balance reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 17 October 2026
Entities: PBDC, Negrin Digital, Devonish
Work category: Opening / closing balance reconciliation

Team summary for the day:
Huzaifa: classified and applied rent entries; cleared cash activity (owner contribution and miscellaneous expense entries for PBDC; Genus Bank loan carried forward at 2024 balance). Ayesha: continued Negrin and Devonish work; master sheet and draft materials. Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261017-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-17 18:59:00', '2026-10-17 14:22:00', '2026-10-17 17:43:00', 12060, 'Continued Negrin and Devonish work; master sheet and draft materials. financials and intercompany transactions.

1 session, 3h 21m logged.', true, '2026-10-17 14:17:00', '2026-10-17 17:43:00', admin_id, p0, p0_team, client_id, pr0),
    ('cd05a25b83b3bcb14e71078ce', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 17 October 2026
Entities: PBDC, Negrin Digital, Devonish
Work category: Intercompany transaction reconciliation

Team summary for the day:
Huzaifa: classified and applied rent entries; cleared cash activity (owner contribution and miscellaneous expense entries for PBDC; Genus Bank loan carried forward at 2024 balance). Ayesha: continued Negrin and Devonish work; master sheet and draft materials. Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261017-AC-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-17 18:59:00', '2026-10-17 18:02:00', '2026-10-17 20:56:00', 10440, 'Continued Negrin and Devonish work; master sheet and draft materials. financials and intercompany transactions.

1 session, 2h 54m logged.', true, '2026-10-17 17:57:00', '2026-10-17 20:56:00', admin_id, p0, p0_team, client_id, pr0),
    ('c0b89d88109ae94b653a9fc28', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 17 October 2026
Entities: PBDC, Negrin Digital, Devonish
Work category: Intercompany transaction reconciliation

Team summary for the day:
Huzaifa: classified and applied rent entries; cleared cash activity (owner contribution and miscellaneous expense entries for PBDC; Genus Bank loan carried forward at 2024 balance). Ayesha: continued Negrin and Devonish work; master sheet and draft materials. Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261017-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-17 18:59:00', '2026-10-17 14:46:00', '2026-10-17 16:58:00', 7920, 'Classified and applied rent entries; cleared cash activity (owner contribution and miscellaneous expense entries for PBDC; Genus Bank loan carried forward at 2024 balance). bank categorisation verification; helped Ayesha with intercompany.

1 session, 2h 12m logged.', true, '2026-10-17 14:41:00', '2026-10-17 16:58:00', admin_id, p1, p1_team, client_id, pr0),
    ('c0ae5366797e12948a096f2d6', 'Financial statement preparation & balancing', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 17 October 2026
Entities: PBDC, Negrin Digital, Devonish
Work category: Financial statement preparation & balancing

Team summary for the day:
Huzaifa: classified and applied rent entries; cleared cash activity (owner contribution and miscellaneous expense entries for PBDC; Genus Bank loan carried forward at 2024 balance). Ayesha: continued Negrin and Devonish work; master sheet and draft materials. Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261017-HS-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-17 18:59:00', '2026-10-17 17:20:00', '2026-10-17 18:53:00', 5580, 'Classified and applied rent entries; cleared cash activity (owner contribution and miscellaneous expense entries for PBDC; Genus Bank loan carried forward at 2024 balance). bank categorisation verification; helped Ayesha with intercompany.

1 session, 1h 33m logged.', true, '2026-10-17 17:15:00', '2026-10-17 18:53:00', admin_id, p1, p1_team, client_id, pr0),
    ('c8f5dd31c557d29d55f0c5ec7', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Sunday, 18 October 2026
Work category: Intercompany transaction reconciliation

Team summary for the day:
Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261018-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-18 18:59:00', '2026-10-18 13:52:00', '2026-10-18 17:04:00', 11520, 'Financials and intercompany transactions.

1 session, 3h 12m logged.', true, '2026-10-18 13:47:00', '2026-10-18 17:04:00', admin_id, p0, p0_team, client_id, pr0),
    ('c95e7efa70512a41d5757f03a', 'Client-requested changes & discussions', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Sunday, 18 October 2026
Work category: Client-requested changes & discussions

Team summary for the day:
Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261018-AC-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-18 18:59:00', '2026-10-18 17:27:00', '2026-10-18 20:00:00', 9180, 'Financials and intercompany transactions.

1 session, 2h 33m logged.', true, '2026-10-18 17:22:00', '2026-10-18 20:00:00', admin_id, p0, p0_team, client_id, pr0),
    ('ccf49d06dda3d1cebfa241b39', 'Client-requested changes & discussions', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Sunday, 18 October 2026
Work category: Client-requested changes & discussions

Team summary for the day:
Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261018-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-18 18:59:00', '2026-10-18 15:24:00', '2026-10-18 17:30:00', 7560, 'Bank categorisation verification; helped Ayesha with intercompany.

1 session, 2h 06m logged.', true, '2026-10-18 15:19:00', '2026-10-18 17:30:00', admin_id, p1, p1_team, client_id, pr0),
    ('c42f1674be5515fd1b705f14c', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Sunday, 18 October 2026
Work category: Intercompany transaction reconciliation

Team summary for the day:
Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261018-HS-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-18 18:59:00', '2026-10-18 17:50:00', '2026-10-18 19:59:00', 7740, 'Bank categorisation verification; helped Ayesha with intercompany.

1 session, 2h 09m logged.', true, '2026-10-18 17:45:00', '2026-10-18 19:59:00', admin_id, p1, p1_team, client_id, pr0),
    ('c15c8cec43916eec73becba2d', 'Missing transaction identification', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Monday, 19 October 2026
Entities: Gobblin Sales (GS), Negrin Digital
Work category: Missing transaction identification

Team summary for the day:
Ayesha & Huzaifa: Finalising Negrin financials and Cash Activity sheet; GS Due To / Due From transactions.', 'Timesheet ref: ESP-TS-20261019-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-19 18:59:00', '2026-10-19 14:53:00', '2026-10-19 21:20:00', 23220, 'Finalising Negrin financials and Cash Activity sheet; GS Due To / Due From transactions.

1 session, 6h 27m logged.', true, '2026-10-19 14:48:00', '2026-10-19 21:20:00', admin_id, p0, p0_team, client_id, pr0),
    ('c311f7f6b55d28fe42adc6de2', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Monday, 19 October 2026
Entities: Gobblin Sales (GS), Negrin Digital
Work category: Intercompany transaction reconciliation

Team summary for the day:
Ayesha & Huzaifa: Finalising Negrin financials and Cash Activity sheet; GS Due To / Due From transactions.', 'Timesheet ref: ESP-TS-20261019-AC-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-19 18:59:00', '2026-10-19 21:36:00', '2026-10-20 00:24:00', 10080, 'Finalising Negrin financials and Cash Activity sheet; GS Due To / Due From transactions.

1 session, 2h 48m logged.', true, '2026-10-19 21:31:00', '2026-10-20 00:24:00', admin_id, p0, p0_team, client_id, pr0),
    ('c4385cbea5aaf3a05a97ad9e9', 'Client-requested changes & discussions', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Monday, 19 October 2026
Entities: Gobblin Sales (GS), Negrin Digital
Work category: Client-requested changes & discussions

Team summary for the day:
Ayesha & Huzaifa: Finalising Negrin financials and Cash Activity sheet; GS Due To / Due From transactions.', 'Timesheet ref: ESP-TS-20261019-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-19 18:59:00', '2026-10-19 14:25:00', '2026-10-19 20:31:00', 20700, 'Finalising Negrin financials and Cash Activity sheet; GS Due To / Due From transactions.

2 sessions, 5h 45m logged.', true, '2026-10-19 14:20:00', '2026-10-19 20:31:00', admin_id, p1, p1_team, client_id, pr0),
    ('cba97b9c9786b1deb228da583', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Tuesday, 20 October 2026
Entities: Gobblin Sales (GS), Negrin Digital, Devonish
Work category: Intercompany transaction reconciliation

Team summary for the day:
Ayesha: uploaded Negrin package; Negrin and Devonish drafts completed; master transaction list for eight entities mostly complete except due-to/due-from balances. Huzaifa: Gobblin Sales accounting work.', 'Timesheet ref: ESP-TS-20261020-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-20 18:59:00', '2026-10-20 14:13:00', '2026-10-20 18:43:00', 16200, 'Uploaded Negrin package; Negrin and Devonish drafts completed; master transaction list for eight entities mostly complete except due-to/due-from balances.

1 session, 4h 30m logged.', true, '2026-10-20 14:08:00', '2026-10-20 18:43:00', admin_id, p0, p0_team, client_id, pr0),
    ('c56c93e3ff5174d6cb4b2a679', 'Multiple rounds of revisions', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Tuesday, 20 October 2026
Entities: Gobblin Sales (GS), Negrin Digital, Devonish
Work category: Multiple rounds of revisions

Team summary for the day:
Ayesha: uploaded Negrin package; Negrin and Devonish drafts completed; master transaction list for eight entities mostly complete except due-to/due-from balances. Huzaifa: Gobblin Sales accounting work.', 'Timesheet ref: ESP-TS-20261020-AC-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-20 18:59:00', '2026-10-20 18:55:00', '2026-10-20 23:40:00', 17100, 'Uploaded Negrin package; Negrin and Devonish drafts completed; master transaction list for eight entities mostly complete except due-to/due-from balances.

1 session, 4h 45m logged.', true, '2026-10-20 18:50:00', '2026-10-20 23:40:00', admin_id, p0, p0_team, client_id, pr0),
    ('c9ba6a4c588cc317612fb9e08', 'Client-requested changes & discussions', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Tuesday, 20 October 2026
Entities: Gobblin Sales (GS), Negrin Digital, Devonish
Work category: Client-requested changes & discussions

Team summary for the day:
Ayesha: uploaded Negrin package; Negrin and Devonish drafts completed; master transaction list for eight entities mostly complete except due-to/due-from balances. Huzaifa: Gobblin Sales accounting work.', 'Timesheet ref: ESP-TS-20261020-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-20 18:59:00', '2026-10-20 15:11:00', '2026-10-20 17:26:00', 8100, 'Gobblin Sales accounting work.

1 session, 2h 15m logged.', true, '2026-10-20 15:06:00', '2026-10-20 17:26:00', admin_id, p1, p1_team, client_id, pr0),
    ('cc08eb9459cb5c29bc3552471', 'Transactions categorisation / category merging', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Tuesday, 20 October 2026
Entities: Gobblin Sales (GS), Negrin Digital, Devonish
Work category: Transactions categorisation / category merging

Team summary for the day:
Ayesha: uploaded Negrin package; Negrin and Devonish drafts completed; master transaction list for eight entities mostly complete except due-to/due-from balances. Huzaifa: Gobblin Sales accounting work.', 'Timesheet ref: ESP-TS-20261020-HS-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-20 18:59:00', '2026-10-20 17:50:00', '2026-10-20 20:20:00', 9000, 'Gobblin Sales accounting work.

1 session, 2h 30m logged.', true, '2026-10-20 17:45:00', '2026-10-20 20:20:00', admin_id, p1, p1_team, client_id, pr0),
    ('ce2027ab3aa1ad45a2950c39b', 'Financial statement preparation & balancing', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Wednesday, 21 October 2026
Entities: Negrin Digital, Devonish, EyeSpot
Work category: Financial statement preparation & balancing

Team summary for the day:
Ayesha & Huzaifa: finalisation of total ESP bank; pending transactions of master list. Devonish, Negrin and I Spot drafts completed; intercompany transfers without comments recorded as due-to/due-from.', 'Timesheet ref: ESP-TS-20261021-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-21 18:59:00', '2026-10-21 13:57:00', '2026-10-21 18:27:00', 16200, 'Finalisation of total ESP bank; pending transactions of master list. Devonish, Negrin and I Spot drafts completed; intercompany transfers without comments recorded as due-to/due-from.

1 session, 4h 30m logged.', true, '2026-10-21 13:52:00', '2026-10-21 18:27:00', admin_id, p0, p0_team, client_id, pr0),
    ('c4b289a7137ef3444fe3151b0', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Wednesday, 21 October 2026
Entities: Negrin Digital, Devonish, EyeSpot
Work category: Intercompany transaction reconciliation

Team summary for the day:
Ayesha & Huzaifa: finalisation of total ESP bank; pending transactions of master list. Devonish, Negrin and I Spot drafts completed; intercompany transfers without comments recorded as due-to/due-from.', 'Timesheet ref: ESP-TS-20261021-AC-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-21 18:59:00', '2026-10-21 18:41:00', '2026-10-21 23:26:00', 17100, 'Finalisation of total ESP bank; pending transactions of master list. Devonish, Negrin and I Spot drafts completed; intercompany transfers without comments recorded as due-to/due-from.

1 session, 4h 45m logged.', true, '2026-10-21 18:36:00', '2026-10-21 23:26:00', admin_id, p0, p0_team, client_id, pr0),
    ('c31dfbeb88bbdd5380a873920', 'Financial statement preparation & balancing', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Wednesday, 21 October 2026
Entities: Negrin Digital, Devonish, EyeSpot
Work category: Financial statement preparation & balancing

Team summary for the day:
Ayesha & Huzaifa: finalisation of total ESP bank; pending transactions of master list. Devonish, Negrin and I Spot drafts completed; intercompany transfers without comments recorded as due-to/due-from.', 'Timesheet ref: ESP-TS-20261021-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-21 18:59:00', '2026-10-21 14:57:00', '2026-10-21 17:33:00', 9360, 'Finalisation of total ESP bank; pending transactions of master list. Devonish, Negrin and I Spot drafts completed; intercompany transfers without comments recorded as due-to/due-from.

1 session, 2h 36m logged.', true, '2026-10-21 14:52:00', '2026-10-21 17:33:00', admin_id, p1, p1_team, client_id, pr0),
    ('ceeb8647863bf5ab6b5bb616f', 'Missing transaction identification', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Wednesday, 21 October 2026
Entities: Negrin Digital, Devonish, EyeSpot
Work category: Missing transaction identification

Team summary for the day:
Ayesha & Huzaifa: finalisation of total ESP bank; pending transactions of master list. Devonish, Negrin and I Spot drafts completed; intercompany transfers without comments recorded as due-to/due-from.', 'Timesheet ref: ESP-TS-20261021-HS-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-21 18:59:00', '2026-10-21 17:48:00', '2026-10-21 20:57:00', 11340, 'Finalisation of total ESP bank; pending transactions of master list. Devonish, Negrin and I Spot drafts completed; intercompany transfers without comments recorded as due-to/due-from.

1 session, 3h 09m logged.', true, '2026-10-21 17:43:00', '2026-10-21 20:57:00', admin_id, p1, p1_team, client_id, pr0),
    ('c9bd1072011401bcb3e4bc26c', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Thursday, 22 October 2026
Work category: Intercompany transaction reconciliation

Team summary for the day:
Ayesha & Huzaifa: Verified all ESP bank accounts and count per entity; reviewed active/closed status; consolidated duplicate bank accounts and credit cards; master list in progress.', 'Timesheet ref: ESP-TS-20261022-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-22 18:59:00', '2026-10-22 14:29:00', '2026-10-22 20:14:00', 20700, 'Verified all ESP bank accounts and count per entity; reviewed active/closed status; consolidated duplicate bank accounts and credit cards; master list in progress.

1 session, 5h 45m logged.', true, '2026-10-22 14:24:00', '2026-10-22 20:14:00', admin_id, p0, p0_team, client_id, pr0),
    ('cade47d6e4a5243e881a0f77d', 'Multiple rounds of revisions', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Thursday, 22 October 2026
Work category: Multiple rounds of revisions

Team summary for the day:
Ayesha & Huzaifa: Verified all ESP bank accounts and count per entity; reviewed active/closed status; consolidated duplicate bank accounts and credit cards; master list in progress.', 'Timesheet ref: ESP-TS-20261022-AC-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-22 18:59:00', '2026-10-22 20:31:00', '2026-10-22 23:31:00', 10800, 'Verified all ESP bank accounts and count per entity; reviewed active/closed status; consolidated duplicate bank accounts and credit cards; master list in progress.

1 session, 3h 00m logged.', true, '2026-10-22 20:26:00', '2026-10-22 23:31:00', admin_id, p0, p0_team, client_id, pr0),
    ('c842b5e3229c6e4de406304a5', 'Transactions categorisation / category merging', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Thursday, 22 October 2026
Work category: Transactions categorisation / category merging

Team summary for the day:
Ayesha & Huzaifa: Verified all ESP bank accounts and count per entity; reviewed active/closed status; consolidated duplicate bank accounts and credit cards; master list in progress.', 'Timesheet ref: ESP-TS-20261022-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-22 18:59:00', '2026-10-22 15:21:00', '2026-10-22 18:30:00', 11340, 'Verified all ESP bank accounts and count per entity; reviewed active/closed status; consolidated duplicate bank accounts and credit cards; master list in progress.

1 session, 3h 09m logged.', true, '2026-10-22 15:16:00', '2026-10-22 18:30:00', admin_id, p1, p1_team, client_id, pr0),
    ('cf66493411afb87af74c15b61', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Thursday, 22 October 2026
Work category: Intercompany transaction reconciliation

Team summary for the day:
Ayesha & Huzaifa: Verified all ESP bank accounts and count per entity; reviewed active/closed status; consolidated duplicate bank accounts and credit cards; master list in progress.', 'Timesheet ref: ESP-TS-20261022-HS-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-22 18:59:00', '2026-10-22 18:56:00', '2026-10-22 22:02:00', 11160, 'Verified all ESP bank accounts and count per entity; reviewed active/closed status; consolidated duplicate bank accounts and credit cards; master list in progress.

1 session, 3h 06m logged.', true, '2026-10-22 18:51:00', '2026-10-22 22:02:00', admin_id, p1, p1_team, client_id, pr0),
    ('c894e354fa891443d6f5c705f', 'Missing transaction identification', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 23 October 2026
Entities: Gobblin Sales (GS)
Work category: Missing transaction identification

Team summary for the day:
Ayesha, Huzaifa & Talha: GS Financials; reviewed and updated intercompany transactions; updated master list (banks/credit cards, added missing CC); consolidated duplicates; master list almost done.', 'Timesheet ref: ESP-TS-20261023-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-23 18:59:00', '2026-10-23 14:58:00', '2026-10-23 19:13:00', 15300, 'GS Financials; reviewed and updated intercompany transactions; updated master list (banks/credit cards, added missing CC); consolidated duplicates; master list almost done.

1 session, 4h 15m logged.', true, '2026-10-23 14:53:00', '2026-10-23 19:13:00', admin_id, p0, p0_team, client_id, pr0),
    ('ccce5205e06e88942ef5954ba', 'Financial statement preparation & balancing', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 23 October 2026
Entities: Gobblin Sales (GS)
Work category: Financial statement preparation & balancing

Team summary for the day:
Ayesha, Huzaifa & Talha: GS Financials; reviewed and updated intercompany transactions; updated master list (banks/credit cards, added missing CC); consolidated duplicates; master list almost done.', 'Timesheet ref: ESP-TS-20261023-AC-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-23 18:59:00', '2026-10-23 19:30:00', '2026-10-23 23:45:00', 15300, 'GS Financials; reviewed and updated intercompany transactions; updated master list (banks/credit cards, added missing CC); consolidated duplicates; master list almost done.

1 session, 4h 15m logged.', true, '2026-10-23 19:25:00', '2026-10-23 23:45:00', admin_id, p0, p0_team, client_id, pr0),
    ('cb5df1cd36177b96aff7d9594', 'Financial statement preparation & balancing', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 23 October 2026
Entities: Gobblin Sales (GS)
Work category: Financial statement preparation & balancing

Team summary for the day:
Ayesha, Huzaifa & Talha: GS Financials; reviewed and updated intercompany transactions; updated master list (banks/credit cards, added missing CC); consolidated duplicates; master list almost done.', 'Timesheet ref: ESP-TS-20261023-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-23 18:59:00', '2026-10-23 14:28:00', '2026-10-23 17:22:00', 10440, 'GS Financials; reviewed and updated intercompany transactions; updated master list (banks/credit cards, added missing CC); consolidated duplicates; master list almost done.

1 session, 2h 54m logged.', true, '2026-10-23 14:23:00', '2026-10-23 17:22:00', admin_id, p1, p1_team, client_id, pr0),
    ('c2f8157fc7e7c8929470d5dc6', 'Transactions categorisation / category merging', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 23 October 2026
Entities: Gobblin Sales (GS)
Work category: Transactions categorisation / category merging

Team summary for the day:
Ayesha, Huzaifa & Talha: GS Financials; reviewed and updated intercompany transactions; updated master list (banks/credit cards, added missing CC); consolidated duplicates; master list almost done.', 'Timesheet ref: ESP-TS-20261023-HS-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-23 18:59:00', '2026-10-23 17:50:00', '2026-10-23 21:11:00', 12060, 'GS Financials; reviewed and updated intercompany transactions; updated master list (banks/credit cards, added missing CC); consolidated duplicates; master list almost done.

1 session, 3h 21m logged.', true, '2026-10-23 17:45:00', '2026-10-23 21:11:00', admin_id, p1, p1_team, client_id, pr0),
    ('cd3b751c87d47ba6339e8b19e', 'Missing transaction identification', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 23 October 2026
Entities: Gobblin Sales (GS)
Work category: Missing transaction identification

Team summary for the day:
Ayesha, Huzaifa & Talha: GS Financials; reviewed and updated intercompany transactions; updated master list (banks/credit cards, added missing CC); consolidated duplicates; master list almost done.', 'Timesheet ref: ESP-TS-20261023-TA-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-23 18:59:00', '2026-10-23 15:45:00', '2026-10-23 18:09:00', 8640, 'GS Financials; reviewed and updated intercompany transactions; updated master list (banks/credit cards, added missing CC); consolidated duplicates; master list almost done.

1 session, 2h 24m logged.', true, '2026-10-23 15:40:00', '2026-10-23 18:09:00', admin_id, p2, p2_team, client_id, pr0),
    ('c77934f42a2edcb7dd30c2112', 'Bank statement conversion', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 23 October 2026
Entities: Gobblin Sales (GS)
Work category: Bank statement conversion

Team summary for the day:
Ayesha, Huzaifa & Talha: GS Financials; reviewed and updated intercompany transactions; updated master list (banks/credit cards, added missing CC); consolidated duplicates; master list almost done.', 'Timesheet ref: ESP-TS-20261023-TA-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-23 18:59:00', '2026-10-23 18:09:00', '2026-10-23 23:15:00', 15300, 'GS Financials; reviewed and updated intercompany transactions; updated master list (banks/credit cards, added missing CC); consolidated duplicates; master list almost done.

2 sessions, 4h 15m logged.', true, '2026-10-23 18:04:00', '2026-10-23 23:15:00', admin_id, p2, p2_team, client_id, pr0),
    ('c139e073a7be91425ff97272e', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 23 October 2026
Entities: Gobblin Sales (GS)
Work category: Intercompany transaction reconciliation

Team summary for the day:
Ayesha, Huzaifa & Talha: GS Financials; reviewed and updated intercompany transactions; updated master list (banks/credit cards, added missing CC); consolidated duplicates; master list almost done.', 'Timesheet ref: ESP-TS-20261023-TA-03
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-23 18:59:00', '2026-10-23 22:00:00', '2026-10-23 22:30:00', 1800, 'GS Financials; reviewed and updated intercompany transactions; updated master list (banks/credit cards, added missing CC); consolidated duplicates; master list almost done.

1 session, 0h 30m logged.', true, '2026-10-23 21:55:00', '2026-10-23 22:30:00', admin_id, p2, p2_team, client_id, pr0),
    ('c120b05c4cc2ac6d6b8ed1678', 'Transactions categorisation / category merging', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 23 October 2026
Entities: Gobblin Sales (GS)
Work category: Transactions categorisation / category merging

Team summary for the day:
Ayesha, Huzaifa & Talha: GS Financials; reviewed and updated intercompany transactions; updated master list (banks/credit cards, added missing CC); consolidated duplicates; master list almost done.', 'Timesheet ref: ESP-TS-20261023-TA-04
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-23 18:59:00', '2026-10-23 23:15:00', '2026-10-24 00:21:00', 3960, 'GS Financials; reviewed and updated intercompany transactions; updated master list (banks/credit cards, added missing CC); consolidated duplicates; master list almost done.

1 session, 1h 06m logged.', true, '2026-10-23 23:10:00', '2026-10-24 00:21:00', admin_id, p2, p2_team, client_id, pr0),
    ('ca13304f68b5e8af99c74e51d', 'Transactions categorisation / category merging', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 24 October 2026
Work category: Transactions categorisation / category merging

Team summary for the day:
Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261024-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-24 18:59:00', '2026-10-24 14:04:00', '2026-10-24 20:38:00', 22500, 'Financials and intercompany transactions.

2 sessions, 6h 15m logged.', true, '2026-10-24 13:59:00', '2026-10-24 20:38:00', admin_id, p0, p0_team, client_id, pr0),
    ('ce20839a3d0da057b42fb8650', 'Missing transaction identification', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 24 October 2026
Work category: Missing transaction identification

Team summary for the day:
Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261024-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-24 18:59:00', '2026-10-24 15:01:00', '2026-10-24 16:46:00', 6300, 'Bank categorisation verification; helped Ayesha with intercompany.

1 session, 1h 45m logged.', true, '2026-10-24 14:56:00', '2026-10-24 16:46:00', admin_id, p1, p1_team, client_id, pr0),
    ('cc784461a3b4d8107a35b20ae', 'Financial statement preparation & balancing', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 24 October 2026
Work category: Financial statement preparation & balancing

Team summary for the day:
Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261024-HS-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-24 18:59:00', '2026-10-24 17:08:00', '2026-10-24 19:08:00', 7200, 'Bank categorisation verification; helped Ayesha with intercompany.

1 session, 2h 00m logged.', true, '2026-10-24 17:03:00', '2026-10-24 19:08:00', admin_id, p1, p1_team, client_id, pr0),
    ('c90a6c1b13e9300cbe7b630ea', 'Client-requested changes & discussions', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Sunday, 25 October 2026
Work category: Client-requested changes & discussions

Team summary for the day:
Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261025-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-25 18:59:00', '2026-10-25 14:13:00', '2026-10-25 18:04:00', 13860, 'Financials and intercompany transactions.

1 session, 3h 51m logged.', true, '2026-10-25 14:08:00', '2026-10-25 18:04:00', admin_id, p0, p0_team, client_id, pr0),
    ('c88ac6e26304b800a14fd9e6e', 'Bank statement conversion', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Sunday, 25 October 2026
Work category: Bank statement conversion

Team summary for the day:
Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261025-AC-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-25 18:59:00', '2026-10-25 18:15:00', '2026-10-25 20:09:00', 6840, 'Financials and intercompany transactions.

1 session, 1h 54m logged.', true, '2026-10-25 18:10:00', '2026-10-25 20:09:00', admin_id, p0, p0_team, client_id, pr0),
    ('ca17082f7d7274036eab2566a', 'Multiple rounds of revisions', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Sunday, 25 October 2026
Work category: Multiple rounds of revisions

Team summary for the day:
Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261025-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-25 18:59:00', '2026-10-25 14:36:00', '2026-10-25 16:21:00', 6300, 'Bank categorisation verification; helped Ayesha with intercompany.

1 session, 1h 45m logged.', true, '2026-10-25 14:31:00', '2026-10-25 16:21:00', admin_id, p1, p1_team, client_id, pr0),
    ('cb20545ca4a820bbd670de6c5', 'Bank statement conversion', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Sunday, 25 October 2026
Work category: Bank statement conversion

Team summary for the day:
Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261025-HS-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-25 18:59:00', '2026-10-25 16:33:00', '2026-10-25 19:03:00', 9000, 'Bank categorisation verification; helped Ayesha with intercompany.

1 session, 2h 30m logged.', true, '2026-10-25 16:28:00', '2026-10-25 19:03:00', admin_id, p1, p1_team, client_id, pr0),
    ('c20234e86eea5c5b0435f9cec', 'Client-requested changes & discussions', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Monday, 26 October 2026
Entities: Gobblin Sales (GS)
Work category: Client-requested changes & discussions

Team summary for the day:
Ayesha & Huzaifa: GS Financials; reviewed and updated intercompany transactions.', 'Timesheet ref: ESP-TS-20261026-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-26 18:59:00', '2026-10-26 13:49:00', '2026-10-26 23:16:00', 33300, 'GS Financials; reviewed and updated intercompany transactions.

2 sessions, 9h 15m logged.', true, '2026-10-26 13:44:00', '2026-10-26 23:16:00', admin_id, p0, p0_team, client_id, pr0),
    ('cafdbb437f0d41dd6cec2cef2', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Monday, 26 October 2026
Entities: Gobblin Sales (GS)
Work category: Intercompany transaction reconciliation

Team summary for the day:
Ayesha & Huzaifa: GS Financials; reviewed and updated intercompany transactions.', 'Timesheet ref: ESP-TS-20261026-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-26 18:59:00', '2026-10-26 15:20:00', '2026-10-26 17:53:00', 9180, 'GS Financials; reviewed and updated intercompany transactions.

1 session, 2h 33m logged.', true, '2026-10-26 15:15:00', '2026-10-26 17:53:00', admin_id, p1, p1_team, client_id, pr0),
    ('cdc9c30deefcecd09345cc7eb', 'Missing transaction identification', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Monday, 26 October 2026
Entities: Gobblin Sales (GS)
Work category: Missing transaction identification

Team summary for the day:
Ayesha & Huzaifa: GS Financials; reviewed and updated intercompany transactions.', 'Timesheet ref: ESP-TS-20261026-HS-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-26 18:59:00', '2026-10-26 18:20:00', '2026-10-26 20:32:00', 7920, 'GS Financials; reviewed and updated intercompany transactions.

1 session, 2h 12m logged.', true, '2026-10-26 18:15:00', '2026-10-26 20:32:00', admin_id, p1, p1_team, client_id, pr0),
    ('c4f08e1421bf0d2e288941ee4', 'Transactions categorisation / category merging', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Tuesday, 27 October 2026
Entities: Gobblin Sales (GS)
Work category: Transactions categorisation / category merging

Team summary for the day:
Ayesha & Huzaifa: Reviewed GS intercompany and unidentified transactions; resolved per client comments.', 'Timesheet ref: ESP-TS-20261027-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-27 18:59:00', '2026-10-27 14:57:00', '2026-10-27 20:36:00', 20340, 'Reviewed GS intercompany and unidentified transactions; resolved per client comments.

1 session, 5h 39m logged.', true, '2026-10-27 14:52:00', '2026-10-27 20:36:00', admin_id, p0, p0_team, client_id, pr0),
    ('c187619d76520ac038c50fce2', 'Opening / closing balance reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Tuesday, 27 October 2026
Entities: Gobblin Sales (GS)
Work category: Opening / closing balance reconciliation

Team summary for the day:
Ayesha & Huzaifa: Reviewed GS intercompany and unidentified transactions; resolved per client comments.', 'Timesheet ref: ESP-TS-20261027-AC-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-27 18:59:00', '2026-10-27 20:52:00', '2026-10-28 00:43:00', 13860, 'Reviewed GS intercompany and unidentified transactions; resolved per client comments.

1 session, 3h 51m logged.', true, '2026-10-27 20:47:00', '2026-10-28 00:43:00', admin_id, p0, p0_team, client_id, pr0),
    ('c1767e22433e65ea842d79792', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Tuesday, 27 October 2026
Entities: Gobblin Sales (GS)
Work category: Intercompany transaction reconciliation

Team summary for the day:
Ayesha & Huzaifa: Reviewed GS intercompany and unidentified transactions; resolved per client comments.', 'Timesheet ref: ESP-TS-20261027-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-27 18:59:00', '2026-10-27 14:47:00', '2026-10-27 19:33:00', 16200, 'Reviewed GS intercompany and unidentified transactions; resolved per client comments.

2 sessions, 4h 30m logged.', true, '2026-10-27 14:42:00', '2026-10-27 19:33:00', admin_id, p1, p1_team, client_id, pr0),
    ('c45758740e705fa615fc37b3a', 'Financial statement preparation & balancing', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Wednesday, 28 October 2026
Entities: Gobblin Sales (GS)
Work category: Financial statement preparation & balancing

Team summary for the day:
Ayesha & Huzaifa: GS transactions; preparing Loan and LOC schedule.', 'Timesheet ref: ESP-TS-20261028-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-28 18:59:00', '2026-10-28 14:38:00', '2026-10-28 18:44:00', 14760, 'GS transactions; preparing Loan and LOC schedule.

1 session, 4h 06m logged.', true, '2026-10-28 14:33:00', '2026-10-28 18:44:00', admin_id, p0, p0_team, client_id, pr0),
    ('cebfa60ee85b4893df07fcab4', 'Bank statement conversion', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Wednesday, 28 October 2026
Entities: Gobblin Sales (GS)
Work category: Bank statement conversion

Team summary for the day:
Ayesha & Huzaifa: GS transactions; preparing Loan and LOC schedule.', 'Timesheet ref: ESP-TS-20261028-AC-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-28 18:59:00', '2026-10-28 19:01:00', '2026-10-28 23:40:00', 16740, 'GS transactions; preparing Loan and LOC schedule.

1 session, 4h 39m logged.', true, '2026-10-28 18:56:00', '2026-10-28 23:40:00', admin_id, p0, p0_team, client_id, pr0),
    ('cc01a9b188e15101549fb91c7', 'Client-requested changes & discussions', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Wednesday, 28 October 2026
Entities: Gobblin Sales (GS)
Work category: Client-requested changes & discussions

Team summary for the day:
Ayesha & Huzaifa: GS transactions; preparing Loan and LOC schedule.', 'Timesheet ref: ESP-TS-20261028-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-28 18:59:00', '2026-10-28 14:50:00', '2026-10-28 17:56:00', 11160, 'GS transactions; preparing Loan and LOC schedule.

1 session, 3h 06m logged.', true, '2026-10-28 14:45:00', '2026-10-28 17:56:00', admin_id, p1, p1_team, client_id, pr0),
    ('cbb7c32bbedd4b3fad788f175', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Wednesday, 28 October 2026
Entities: Gobblin Sales (GS)
Work category: Intercompany transaction reconciliation

Team summary for the day:
Ayesha & Huzaifa: GS transactions; preparing Loan and LOC schedule.', 'Timesheet ref: ESP-TS-20261028-HS-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-28 18:59:00', '2026-10-28 18:17:00', '2026-10-28 20:26:00', 7740, 'GS transactions; preparing Loan and LOC schedule.

1 session, 2h 09m logged.', true, '2026-10-28 18:12:00', '2026-10-28 20:26:00', admin_id, p1, p1_team, client_id, pr0),
    ('c624610da4a9186a4295c3c1e', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Thursday, 29 October 2026
Entities: Gobblin Sales (GS)
Work category: Intercompany transaction reconciliation

Team summary for the day:
Ayesha & Huzaifa: GS – prepared LOC and loan schedules; verified loan repayments; resolved classification of uncategorised transactions.', 'Timesheet ref: ESP-TS-20261029-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-29 18:59:00', '2026-10-29 14:29:00', '2026-10-29 17:47:00', 11880, 'GS – prepared LOC and loan schedules; verified loan repayments; resolved classification of uncategorised transactions.

1 session, 3h 18m logged.', true, '2026-10-29 14:24:00', '2026-10-29 17:47:00', admin_id, p0, p0_team, client_id, pr0),
    ('ca1bd923f081b721ac05e4911', 'Missing transaction identification', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Thursday, 29 October 2026
Entities: Gobblin Sales (GS)
Work category: Missing transaction identification

Team summary for the day:
Ayesha & Huzaifa: GS – prepared LOC and loan schedules; verified loan repayments; resolved classification of uncategorised transactions.', 'Timesheet ref: ESP-TS-20261029-AC-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-29 18:59:00', '2026-10-29 17:47:00', '2026-10-29 20:44:00', 10620, 'GS – prepared LOC and loan schedules; verified loan repayments; resolved classification of uncategorised transactions.

1 session, 2h 57m logged.', true, '2026-10-29 17:42:00', '2026-10-29 20:44:00', admin_id, p0, p0_team, client_id, pr0),
    ('cb7c62161b72e501bb37eae5f', 'Financial statement preparation & balancing', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Thursday, 29 October 2026
Entities: Gobblin Sales (GS)
Work category: Financial statement preparation & balancing

Team summary for the day:
Ayesha & Huzaifa: GS – prepared LOC and loan schedules; verified loan repayments; resolved classification of uncategorised transactions.', 'Timesheet ref: ESP-TS-20261029-AC-03
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-29 18:59:00', '2026-10-29 21:03:00', '2026-10-29 23:33:00', 9000, 'GS – prepared LOC and loan schedules; verified loan repayments; resolved classification of uncategorised transactions.

1 session, 2h 30m logged.', true, '2026-10-29 20:58:00', '2026-10-29 23:33:00', admin_id, p0, p0_team, client_id, pr0),
    ('c6834769b24a3676ac70b33c1', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Thursday, 29 October 2026
Entities: Gobblin Sales (GS)
Work category: Intercompany transaction reconciliation

Team summary for the day:
Ayesha & Huzaifa: GS – prepared LOC and loan schedules; verified loan repayments; resolved classification of uncategorised transactions.', 'Timesheet ref: ESP-TS-20261029-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-29 18:59:00', '2026-10-29 15:05:00', '2026-10-29 17:17:00', 7920, 'GS – prepared LOC and loan schedules; verified loan repayments; resolved classification of uncategorised transactions.

1 session, 2h 12m logged.', true, '2026-10-29 15:00:00', '2026-10-29 17:17:00', admin_id, p1, p1_team, client_id, pr0),
    ('ccb6dcbbe638731e3572db163', 'Client-requested changes & discussions', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Thursday, 29 October 2026
Entities: Gobblin Sales (GS)
Work category: Client-requested changes & discussions

Team summary for the day:
Ayesha & Huzaifa: GS – prepared LOC and loan schedules; verified loan repayments; resolved classification of uncategorised transactions.', 'Timesheet ref: ESP-TS-20261029-HS-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-29 18:59:00', '2026-10-29 17:30:00', '2026-10-29 20:33:00', 10980, 'GS – prepared LOC and loan schedules; verified loan repayments; resolved classification of uncategorised transactions.

1 session, 3h 03m logged.', true, '2026-10-29 17:25:00', '2026-10-29 20:33:00', admin_id, p1, p1_team, client_id, pr0),
    ('c7e8cde634a372ebc6691ccf0', 'Transactions categorisation / category merging', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 30 October 2026
Entities: Gobblin Sales (GS)
Work category: Transactions categorisation / category merging

Team summary for the day:
Ayesha & Huzaifa: Verified intercompany transactions; rechecked LOC; prepared depreciation schedule; finalising GS data for draft financials.', 'Timesheet ref: ESP-TS-20261030-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-30 18:59:00', '2026-10-30 14:54:00', '2026-10-30 15:30:00', 2160, 'Verified intercompany transactions; rechecked LOC; prepared depreciation schedule; finalising GS data for draft financials.

1 session, 0h 36m logged.', true, '2026-10-30 14:49:00', '2026-10-30 15:30:00', admin_id, p0, p0_team, client_id, pr0),
    ('c190d9a8d29d1e40af03ccff1', 'Financial statement preparation & balancing', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 30 October 2026
Entities: Gobblin Sales (GS)
Work category: Financial statement preparation & balancing

Team summary for the day:
Ayesha & Huzaifa: Verified intercompany transactions; rechecked LOC; prepared depreciation schedule; finalising GS data for draft financials.', 'Timesheet ref: ESP-TS-20261030-AC-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-30 18:59:00', '2026-10-30 15:30:00', '2026-10-30 16:39:00', 4140, 'Verified intercompany transactions; rechecked LOC; prepared depreciation schedule; finalising GS data for draft financials.

1 session, 1h 09m logged.', true, '2026-10-30 15:25:00', '2026-10-30 16:39:00', admin_id, p0, p0_team, client_id, pr0),
    ('cb51e3386ff4b7e8f3490ea8b', 'Multiple rounds of revisions', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 30 October 2026
Entities: Gobblin Sales (GS)
Work category: Multiple rounds of revisions

Team summary for the day:
Ayesha & Huzaifa: Verified intercompany transactions; rechecked LOC; prepared depreciation schedule; finalising GS data for draft financials.', 'Timesheet ref: ESP-TS-20261030-AC-03
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-30 18:59:00', '2026-10-30 16:39:00', '2026-10-30 19:57:00', 11880, 'Verified intercompany transactions; rechecked LOC; prepared depreciation schedule; finalising GS data for draft financials.

1 session, 3h 18m logged.', true, '2026-10-30 16:34:00', '2026-10-30 19:57:00', admin_id, p0, p0_team, client_id, pr0),
    ('c170f9cea599cb4e32698746a', 'Opening / closing balance reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 30 October 2026
Entities: Gobblin Sales (GS)
Work category: Opening / closing balance reconciliation

Team summary for the day:
Ayesha & Huzaifa: Verified intercompany transactions; rechecked LOC; prepared depreciation schedule; finalising GS data for draft financials.', 'Timesheet ref: ESP-TS-20261030-AC-04
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-30 18:59:00', '2026-10-30 19:57:00', '2026-10-30 21:18:00', 4860, 'Verified intercompany transactions; rechecked LOC; prepared depreciation schedule; finalising GS data for draft financials.

1 session, 1h 21m logged.', true, '2026-10-30 19:52:00', '2026-10-30 21:18:00', admin_id, p0, p0_team, client_id, pr0),
    ('ca81da9850a050ffb8fc58425', 'Bank statement conversion', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 30 October 2026
Entities: Gobblin Sales (GS)
Work category: Bank statement conversion

Team summary for the day:
Ayesha & Huzaifa: Verified intercompany transactions; rechecked LOC; prepared depreciation schedule; finalising GS data for draft financials.', 'Timesheet ref: ESP-TS-20261030-AC-05
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-30 18:59:00', '2026-10-30 21:46:00', '2026-10-31 00:07:00', 8460, 'Verified intercompany transactions; rechecked LOC; prepared depreciation schedule; finalising GS data for draft financials.

1 session, 2h 21m logged.', true, '2026-10-30 21:41:00', '2026-10-31 00:07:00', admin_id, p0, p0_team, client_id, pr0),
    ('c8f1c9933f39198100ed652ff', 'Transactions categorisation / category merging', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 30 October 2026
Entities: Gobblin Sales (GS)
Work category: Transactions categorisation / category merging

Team summary for the day:
Ayesha & Huzaifa: Verified intercompany transactions; rechecked LOC; prepared depreciation schedule; finalising GS data for draft financials.', 'Timesheet ref: ESP-TS-20261030-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-30 18:59:00', '2026-10-30 14:56:00', '2026-10-30 16:02:00', 3960, 'Verified intercompany transactions; rechecked LOC; prepared depreciation schedule; finalising GS data for draft financials.

1 session, 1h 06m logged.', true, '2026-10-30 14:51:00', '2026-10-30 16:02:00', admin_id, p1, p1_team, client_id, pr0),
    ('c93f9ae23dd3dfceb9e8615e9', 'Opening / closing balance reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 30 October 2026
Entities: Gobblin Sales (GS)
Work category: Opening / closing balance reconciliation

Team summary for the day:
Ayesha & Huzaifa: Verified intercompany transactions; rechecked LOC; prepared depreciation schedule; finalising GS data for draft financials.', 'Timesheet ref: ESP-TS-20261030-HS-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-30 18:59:00', '2026-10-30 16:02:00', '2026-10-30 18:05:00', 7380, 'Verified intercompany transactions; rechecked LOC; prepared depreciation schedule; finalising GS data for draft financials.

1 session, 2h 03m logged.', true, '2026-10-30 15:57:00', '2026-10-30 18:05:00', admin_id, p1, p1_team, client_id, pr0),
    ('c24854474f0f204c8715e6fd3', 'Multiple rounds of revisions', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 30 October 2026
Entities: Gobblin Sales (GS)
Work category: Multiple rounds of revisions

Team summary for the day:
Ayesha & Huzaifa: Verified intercompany transactions; rechecked LOC; prepared depreciation schedule; finalising GS data for draft financials.', 'Timesheet ref: ESP-TS-20261030-HS-03
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-30 18:59:00', '2026-10-30 18:28:00', '2026-10-30 19:25:00', 3420, 'Verified intercompany transactions; rechecked LOC; prepared depreciation schedule; finalising GS data for draft financials.

1 session, 0h 57m logged.', true, '2026-10-30 18:23:00', '2026-10-30 19:25:00', admin_id, p1, p1_team, client_id, pr0),
    ('c8b3db930835ff3905dbc3cc9', 'Missing transaction identification', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 30 October 2026
Entities: Gobblin Sales (GS)
Work category: Missing transaction identification

Team summary for the day:
Ayesha & Huzaifa: Verified intercompany transactions; rechecked LOC; prepared depreciation schedule; finalising GS data for draft financials.', 'Timesheet ref: ESP-TS-20261030-HS-04
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-30 18:59:00', '2026-10-30 19:25:00', '2026-10-30 20:34:00', 4140, 'Verified intercompany transactions; rechecked LOC; prepared depreciation schedule; finalising GS data for draft financials.

1 session, 1h 09m logged.', true, '2026-10-30 19:20:00', '2026-10-30 20:34:00', admin_id, p1, p1_team, client_id, pr0),
    ('c4bfcd8e05760172984ac546b', 'Opening / closing balance reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 31 October 2026
Work category: Opening / closing balance reconciliation

Team summary for the day:
Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261031-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-31 18:59:00', '2026-10-31 14:52:00', '2026-10-31 15:49:00', 3420, 'Financials and intercompany transactions.

1 session, 0h 57m logged.', true, '2026-10-31 14:47:00', '2026-10-31 15:49:00', admin_id, p0, p0_team, client_id, pr0),
    ('cd4b0f467d14aa5c23bc17a49', 'Missing transaction identification', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 31 October 2026
Work category: Missing transaction identification

Team summary for the day:
Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261031-AC-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-31 18:59:00', '2026-10-31 15:49:00', '2026-10-31 17:55:00', 7560, 'Financials and intercompany transactions.

1 session, 2h 06m logged.', true, '2026-10-31 15:44:00', '2026-10-31 17:55:00', admin_id, p0, p0_team, client_id, pr0),
    ('cc5b7f3f09569547fc424cffd', 'Bank statement conversion', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 31 October 2026
Work category: Bank statement conversion

Team summary for the day:
Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261031-AC-03
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-31 18:59:00', '2026-10-31 17:55:00', '2026-10-31 18:37:00', 2520, 'Financials and intercompany transactions.

1 session, 0h 42m logged.', true, '2026-10-31 17:50:00', '2026-10-31 18:37:00', admin_id, p0, p0_team, client_id, pr0),
    ('cea1f858766c35f4574aad24e', 'Client-requested changes & discussions', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 31 October 2026
Work category: Client-requested changes & discussions

Team summary for the day:
Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261031-AC-04
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-31 18:59:00', '2026-10-31 19:03:00', '2026-10-31 21:33:00', 9000, 'Financials and intercompany transactions.

1 session, 2h 30m logged.', true, '2026-10-31 18:58:00', '2026-10-31 21:33:00', admin_id, p0, p0_team, client_id, pr0),
    ('c9dd2528a87131a376c4fcbb8', 'Intercompany transaction reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 31 October 2026
Work category: Intercompany transaction reconciliation

Team summary for the day:
Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261031-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-31 18:59:00', '2026-10-31 14:52:00', '2026-10-31 15:55:00', 3780, 'Bank categorisation verification; helped Ayesha with intercompany.

1 session, 1h 03m logged.', true, '2026-10-31 14:47:00', '2026-10-31 15:55:00', admin_id, p1, p1_team, client_id, pr0),
    ('c970e6d6583c4fb64fff1f2bf', 'Missing transaction identification', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 31 October 2026
Work category: Missing transaction identification

Team summary for the day:
Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261031-HS-02
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-31 18:59:00', '2026-10-31 15:55:00', '2026-10-31 16:37:00', 2520, 'Bank categorisation verification; helped Ayesha with intercompany.

1 session, 0h 42m logged.', true, '2026-10-31 15:50:00', '2026-10-31 16:37:00', admin_id, p1, p1_team, client_id, pr0),
    ('c1bd5516ec38d406b56d53938', 'Financial statement preparation & balancing', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 31 October 2026
Work category: Financial statement preparation & balancing

Team summary for the day:
Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261031-HS-03
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-31 18:59:00', '2026-10-31 16:37:00', '2026-10-31 17:13:00', 2160, 'Bank categorisation verification; helped Ayesha with intercompany.

1 session, 0h 36m logged.', true, '2026-10-31 16:32:00', '2026-10-31 17:13:00', admin_id, p1, p1_team, client_id, pr0),
    ('ced16be2006d85bbc756cc57a', 'Bank statement conversion', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 31 October 2026
Work category: Bank statement conversion

Team summary for the day:
Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261031-HS-04
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-31 18:59:00', '2026-10-31 17:13:00', '2026-10-31 18:22:00', 4140, 'Bank categorisation verification; helped Ayesha with intercompany.

1 session, 1h 09m logged.', true, '2026-10-31 17:08:00', '2026-10-31 18:22:00', admin_id, p1, p1_team, client_id, pr0),
    ('c86a208ad7932d5acd61efb1d', 'Opening / closing balance reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 31 October 2026
Work category: Opening / closing balance reconciliation

Team summary for the day:
Ayesha: financials and intercompany transactions. Huzaifa: bank categorisation verification; helped Ayesha with intercompany.', 'Timesheet ref: ESP-TS-20261031-HS-05
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Oct-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-10-31 18:59:00', '2026-10-31 18:22:00', '2026-10-31 18:37:00', 900, 'Bank categorisation verification; helped Ayesha with intercompany.

1 session, 0h 15m logged.', true, '2026-10-31 18:17:00', '2026-10-31 18:37:00', admin_id, p1, p1_team, client_id, pr0),
    ('cd91a9ed6e24fcb8c2ecffb30', 'Draft financials finalisation – Gobblin Sales (GS)', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Sunday, 1 November 2026
Entities: Gobblin Sales (GS)', 'Timesheet ref: ESP-TS-20261101-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-01 18:59:00', '2026-11-01 03:00:00', '2026-11-01 11:15:00', 29700, 'Completed for the day: 1 session, 8h 15m logged.', true, '2026-11-01 02:55:00', '2026-11-01 11:15:00', admin_id, p0, p0_team, client_id, pr1),
    ('cebd9c7cd81960bffcac2b217', 'PBDC – bank & card balances, expense categorisation and intercompany reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Monday, 2 November 2026
Entities: PBDC', 'Timesheet ref: ESP-TS-20261102-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-02 18:59:00', '2026-11-02 03:00:00', '2026-11-02 10:50:00', 28200, 'Completed for the day: 2 sessions, 7h 50m logged.', true, '2026-11-02 02:55:00', '2026-11-02 10:50:00', admin_id, p0, p0_team, client_id, pr1),
    ('c1af7adb9abb17a9706c49561', 'PBDC – bank & card balances, expense categorisation and intercompany reconciliation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Monday, 2 November 2026
Entities: PBDC', 'Timesheet ref: ESP-TS-20261102-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-02 18:59:00', '2026-11-02 13:44:41', '2026-11-02 19:52:41', 22080, 'Completed for the day: 1 session, 6h 08m logged.', true, '2026-11-02 13:39:41', '2026-11-02 19:52:41', admin_id, p1, p1_team, client_id, pr1),
    ('c429cd7bce0ea6140f71a2a41', 'PBDC – bank & card transactions and intercompany review', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Tuesday, 3 November 2026
Entities: PBDC', 'Timesheet ref: ESP-TS-20261103-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-03 18:59:00', '2026-11-03 03:00:00', '2026-11-03 11:10:00', 29400, 'Completed for the day: 2 sessions, 8h 10m logged.', true, '2026-11-03 02:55:00', '2026-11-03 11:10:00', admin_id, p0, p0_team, client_id, pr1),
    ('c467c6ac6ae7a29de25a41edd', 'PBDC – bank & card transactions and intercompany review', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Tuesday, 3 November 2026
Entities: PBDC', 'Timesheet ref: ESP-TS-20261103-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-03 18:59:00', '2026-11-02 19:52:41', '2026-11-03 01:46:41', 21240, 'Completed for the day: 1 session, 5h 54m logged.', true, '2026-11-02 19:47:41', '2026-11-03 01:46:41', admin_id, p1, p1_team, client_id, pr1),
    ('c27fce7b1690b0dde16b41e95', 'PBDC – bank clearing, LOC & loan schedules and financial statement preparation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Wednesday, 4 November 2026
Entities: PBDC', 'Timesheet ref: ESP-TS-20261104-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-04 18:59:00', '2026-11-04 03:00:00', '2026-11-04 10:45:00', 27900, 'Completed for the day: 1 session, 7h 45m logged.', true, '2026-11-04 02:55:00', '2026-11-04 10:45:00', admin_id, p0, p0_team, client_id, pr1),
    ('c44afb434c285e4d885e6856e', 'PBDC – bank clearing, LOC & loan schedules and financial statement preparation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Wednesday, 4 November 2026
Entities: PBDC', 'Timesheet ref: ESP-TS-20261104-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-04 18:59:00', '2026-11-04 03:00:00', '2026-11-04 09:27:00', 23220, 'Completed for the day: 1 session, 6h 27m logged.', true, '2026-11-04 02:55:00', '2026-11-04 09:27:00', admin_id, p1, p1_team, client_id, pr1),
    ('c76dceea67e1fcb159f209986', 'PBDC LOC schedules & intercompany review; ESP Med and RSS categorisation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Thursday, 5 November 2026
Entities: PBDC, RSS, ESP Medicinal', 'Timesheet ref: ESP-TS-20261105-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-05 18:59:00', '2026-11-05 03:00:00', '2026-11-05 10:55:00', 28500, 'Completed for the day: 1 session, 7h 55m logged.', true, '2026-11-05 02:55:00', '2026-11-05 10:55:00', admin_id, p0, p0_team, client_id, pr1),
    ('c633c5a65f7fb6430593f83a7', 'PBDC LOC schedules & intercompany review; ESP Med and RSS categorisation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Thursday, 5 November 2026
Entities: PBDC, RSS, ESP Medicinal', 'Timesheet ref: ESP-TS-20261105-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-05 18:59:00', '2026-11-05 03:00:00', '2026-11-05 08:40:00', 20400, 'Completed for the day: 1 session, 5h 40m logged.', true, '2026-11-05 02:55:00', '2026-11-05 08:40:00', admin_id, p1, p1_team, client_id, pr1),
    ('cd29b94c9ad34c4f3639b847d', 'RSS transaction review and PBDC finalisation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 6 November 2026
Entities: PBDC, RSS', 'Timesheet ref: ESP-TS-20261106-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-06 18:59:00', '2026-11-06 03:00:00', '2026-11-06 11:20:00', 30000, 'Completed for the day: 1 session, 8h 20m logged.', true, '2026-11-06 02:55:00', '2026-11-06 11:20:00', admin_id, p0, p0_team, client_id, pr1),
    ('cfc2bfd73538f6f1f5e148812', 'RSS transaction review and PBDC finalisation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 6 November 2026
Entities: PBDC, RSS', 'Timesheet ref: ESP-TS-20261106-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-06 18:59:00', '2026-11-06 03:00:00', '2026-11-06 09:10:00', 22200, 'Completed for the day: 1 session, 6h 10m logged.', true, '2026-11-06 02:55:00', '2026-11-06 09:10:00', admin_id, p1, p1_team, client_id, pr1),
    ('c2ff748d67bd3622b0d3dff71', 'Draft financials finalisation – PBDC', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 7 November 2026
Entities: PBDC', 'Timesheet ref: ESP-TS-20261107-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-07 18:59:00', '2026-11-07 03:00:00', '2026-11-07 11:17:00', 29820, 'Completed for the day: 1 session, 8h 17m logged.', true, '2026-11-07 02:55:00', '2026-11-07 11:17:00', admin_id, p0, p0_team, client_id, pr1),
    ('cb810b61e2e28dcd745627bc1', 'Draft financials finalisation – PBDC', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Sunday, 8 November 2026
Entities: PBDC', 'Timesheet ref: ESP-TS-20261108-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-08 18:59:00', '2026-11-08 03:00:00', '2026-11-08 11:25:00', 30300, 'Completed for the day: 1 session, 8h 25m logged.', true, '2026-11-08 02:55:00', '2026-11-08 11:25:00', admin_id, p0, p0_team, client_id, pr1),
    ('cfb30912f309e622337d9c129', 'Draft financials finalisation – PBDC', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Sunday, 8 November 2026
Entities: PBDC', 'Timesheet ref: ESP-TS-20261108-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-08 18:59:00', '2026-11-08 03:00:00', '2026-11-08 04:45:00', 6300, 'Completed for the day: 1 session, 1h 45m logged.', true, '2026-11-08 02:55:00', '2026-11-08 04:45:00', admin_id, p1, p1_team, client_id, pr1),
    ('c0e8f116778c0e264ee53b152', 'RSS & ESP Med bank categorisation; draft financials for PBDC, GS, Negrin and Devonish', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Monday, 9 November 2026
Entities: PBDC, Gobblin Sales (GS), Negrin Digital, Devonish, RSS, ESP Medicinal', 'Timesheet ref: ESP-TS-20261109-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-09 18:59:00', '2026-11-09 03:00:00', '2026-11-09 12:25:00', 33900, 'Completed for the day: 1 session, 9h 25m logged.', true, '2026-11-09 02:55:00', '2026-11-09 12:25:00', admin_id, p0, p0_team, client_id, pr1),
    ('cb8a8185bfda46cd78a86bc7e', 'RSS & ESP Med bank categorisation; draft financials for PBDC, GS, Negrin and Devonish', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Monday, 9 November 2026
Entities: PBDC, Gobblin Sales (GS), Negrin Digital, Devonish, RSS, ESP Medicinal', 'Timesheet ref: ESP-TS-20261109-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-09 18:59:00', '2026-11-09 13:53:52', '2026-11-09 20:03:52', 22200, 'Completed for the day: 1 session, 6h 10m logged.', true, '2026-11-09 13:48:52', '2026-11-09 20:03:52', admin_id, p1, p1_team, client_id, pr1),
    ('c44159df28e5d08d3b3ad68ed', 'ESP Medicinal transaction categorisation and ESP Worldwide financials', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Tuesday, 10 November 2026
Entities: ESP Medicinal, ESP Worldwide', 'Timesheet ref: ESP-TS-20261110-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-10 18:59:00', '2026-11-10 03:00:00', '2026-11-10 10:50:00', 28200, 'Completed for the day: 1 session, 7h 50m logged.', true, '2026-11-10 02:55:00', '2026-11-10 10:50:00', admin_id, p0, p0_team, client_id, pr1),
    ('ca50147abe581609bc4a13eac', 'ESP Medicinal transaction categorisation and ESP Worldwide financials', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Tuesday, 10 November 2026
Entities: ESP Medicinal, ESP Worldwide', 'Timesheet ref: ESP-TS-20261110-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-10 18:59:00', '2026-11-10 03:00:00', '2026-11-10 09:00:00', 21600, 'Completed for the day: 1 session, 6h 00m logged.', true, '2026-11-10 02:55:00', '2026-11-10 09:00:00', admin_id, p1, p1_team, client_id, pr1),
    ('ccdbb460357e49e7a4eff2ca6', 'ESP Med transactions & draft financials; RSS transaction categorisation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Wednesday, 11 November 2026
Entities: RSS, ESP Medicinal', 'Timesheet ref: ESP-TS-20261111-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-11 18:59:00', '2026-11-11 03:00:00', '2026-11-11 10:40:00', 27600, 'Completed for the day: 1 session, 7h 40m logged.', true, '2026-11-11 02:55:00', '2026-11-11 10:40:00', admin_id, p0, p0_team, client_id, pr1),
    ('ce83ea0015e20954b3d593099', 'ESP Med transactions & draft financials; RSS transaction categorisation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Wednesday, 11 November 2026
Entities: RSS, ESP Medicinal', 'Timesheet ref: ESP-TS-20261111-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-11 18:59:00', '2026-11-11 03:00:00', '2026-11-11 09:45:00', 24300, 'Completed for the day: 1 session, 6h 45m logged.', true, '2026-11-11 02:55:00', '2026-11-11 09:45:00', admin_id, p1, p1_team, client_id, pr1),
    ('c33392f6210fb91b135be4bef', 'ESP Medicinal financials, group financial & bank review and RSS reclassifications', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Thursday, 12 November 2026
Entities: RSS, ESP Medicinal', 'Timesheet ref: ESP-TS-20261112-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-12 18:59:00', '2026-11-12 03:00:00', '2026-11-12 11:07:00', 29220, 'Completed for the day: 1 session, 8h 07m logged.', true, '2026-11-12 02:55:00', '2026-11-12 11:07:00', admin_id, p0, p0_team, client_id, pr1),
    ('c9d0423717807ec2320794561', 'ESP Medicinal financials, group financial & bank review and RSS reclassifications', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Thursday, 12 November 2026
Entities: RSS, ESP Medicinal', 'Timesheet ref: ESP-TS-20261112-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-12 18:59:00', '2026-11-12 03:00:00', '2026-11-12 09:25:00', 23100, 'Completed for the day: 1 session, 6h 25m logged.', true, '2026-11-12 02:55:00', '2026-11-12 09:25:00', admin_id, p1, p1_team, client_id, pr1),
    ('c21f4cd6480f3776319d4471a', 'RSS, EyeSpot & 2 Spot – transaction finalisation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 13 November 2026
Entities: RSS, EyeSpot, 2 Spot', 'Timesheet ref: ESP-TS-20261113-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-13 18:59:00', '2026-11-13 03:00:00', '2026-11-13 12:15:00', 33300, 'Completed for the day: 1 session, 9h 15m logged.', true, '2026-11-13 02:55:00', '2026-11-13 12:15:00', admin_id, p0, p0_team, client_id, pr1),
    ('c407414a8cbfbc9a1addc994f', 'RSS, EyeSpot & 2 Spot – transaction finalisation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 13 November 2026
Entities: RSS, EyeSpot, 2 Spot', 'Timesheet ref: ESP-TS-20261113-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-13 18:59:00', '2026-11-13 03:00:00', '2026-11-13 09:05:00', 21900, 'Completed for the day: 1 session, 6h 05m logged.', true, '2026-11-13 02:55:00', '2026-11-13 09:05:00', admin_id, p1, p1_team, client_id, pr1),
    ('c0e7606316c2836dd6afba7af', 'Financial statement preparation – RSS', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 14 November 2026
Entities: RSS', 'Timesheet ref: ESP-TS-20261114-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-14 18:59:00', '2026-11-14 03:00:00', '2026-11-14 11:25:00', 30300, 'Completed for the day: 1 session, 8h 25m logged.', true, '2026-11-14 02:55:00', '2026-11-14 11:25:00', admin_id, p0, p0_team, client_id, pr1),
    ('c2da17194ffa3e4f7b234db32', 'Financial statement preparation – RSS', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Sunday, 15 November 2026
Entities: RSS', 'Timesheet ref: ESP-TS-20261115-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-15 18:59:00', '2026-11-15 13:36:56', '2026-11-15 21:33:56', 28620, 'Completed for the day: 1 session, 7h 57m logged.', true, '2026-11-15 13:31:56', '2026-11-15 21:33:56', admin_id, p0, p0_team, client_id, pr1),
    ('ced5b0981180698f163832184', 'Financial statement preparation – RSS', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Sunday, 15 November 2026
Entities: RSS', 'Timesheet ref: ESP-TS-20261115-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-15 18:59:00', '2026-11-15 03:00:00', '2026-11-15 05:48:00', 10080, 'Completed for the day: 2 sessions, 2h 48m logged.', true, '2026-11-15 02:55:00', '2026-11-15 05:48:00', admin_id, p1, p1_team, client_id, pr1),
    ('cca86b2a5d01e948efafcc4f2', 'RSS – transactions and financial records', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Monday, 16 November 2026
Entities: RSS', 'Timesheet ref: ESP-TS-20261116-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-16 18:59:00', '2026-11-16 03:00:00', '2026-11-16 11:27:00', 30420, 'Completed for the day: 1 session, 8h 27m logged.', true, '2026-11-16 02:55:00', '2026-11-16 11:27:00', admin_id, p0, p0_team, client_id, pr1),
    ('c9df40197b59b49116ce8949b', 'RSS – transactions and financial records', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Monday, 16 November 2026
Entities: RSS', 'Timesheet ref: ESP-TS-20261116-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-16 18:59:00', '2026-11-16 03:00:00', '2026-11-16 10:35:00', 27300, 'Completed for the day: 2 sessions, 7h 35m logged.', true, '2026-11-16 02:55:00', '2026-11-16 10:35:00', admin_id, p1, p1_team, client_id, pr1),
    ('ce81aeee05dfd74f363ffdbae', 'RSS – transactions and financial records', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Tuesday, 17 November 2026
Entities: RSS', 'Timesheet ref: ESP-TS-20261117-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-17 18:59:00', '2026-11-17 03:00:00', '2026-11-17 12:27:00', 34020, 'Completed for the day: 1 session, 9h 27m logged.', true, '2026-11-17 02:55:00', '2026-11-17 12:27:00', admin_id, p0, p0_team, client_id, pr1),
    ('c297ad64b2b0fadf7556db7e4', 'RSS – transactions and financial records', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Tuesday, 17 November 2026
Entities: RSS', 'Timesheet ref: ESP-TS-20261117-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-17 18:59:00', '2026-11-17 03:00:00', '2026-11-17 09:40:00', 24000, 'Completed for the day: 1 session, 6h 40m logged.', true, '2026-11-17 02:55:00', '2026-11-17 09:40:00', admin_id, p1, p1_team, client_id, pr1),
    ('c2767b28ddf57c2247a76e45d', 'RSS, EyeSpot & 2 Spot – financial statements', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Wednesday, 18 November 2026
Entities: RSS, EyeSpot, 2 Spot', 'Timesheet ref: ESP-TS-20261118-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-18 18:59:00', '2026-11-18 03:00:00', '2026-11-18 11:37:00', 31020, 'Completed for the day: 1 session, 8h 37m logged.', true, '2026-11-18 02:55:00', '2026-11-18 11:37:00', admin_id, p0, p0_team, client_id, pr1),
    ('cd4979871b72542087365a1b6', 'RSS, EyeSpot & 2 Spot – financial statements', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Wednesday, 18 November 2026
Entities: RSS, EyeSpot, 2 Spot', 'Timesheet ref: ESP-TS-20261118-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-18 18:59:00', '2026-11-18 03:00:00', '2026-11-18 07:08:00', 14880, 'Completed for the day: 1 session, 4h 08m logged.', true, '2026-11-18 02:55:00', '2026-11-18 07:08:00', admin_id, p1, p1_team, client_id, pr1),
    ('c1d8a12d1f44be0ffdd3cdce7', 'Financial statement finalisation – all entities', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Thursday, 19 November 2026
Entities: All entities', 'Timesheet ref: ESP-TS-20261119-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-19 18:59:00', '2026-11-19 03:00:00', '2026-11-19 10:47:00', 28020, 'Completed for the day: 1 session, 7h 47m logged.', true, '2026-11-19 02:55:00', '2026-11-19 10:47:00', admin_id, p0, p0_team, client_id, pr1),
    ('c7130aa6c535aadb16a631ae3', 'Financial statement finalisation – all entities', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Thursday, 19 November 2026
Entities: All entities', 'Timesheet ref: ESP-TS-20261119-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-19 18:59:00', '2026-11-19 03:00:00', '2026-11-19 07:15:00', 15300, 'Completed for the day: 1 session, 4h 15m logged.', true, '2026-11-19 02:55:00', '2026-11-19 07:15:00', admin_id, p1, p1_team, client_id, pr1),
    ('c593d9b71466994104ceb5790', 'Financial statement adjustments per client comments', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 20 November 2026', 'Timesheet ref: ESP-TS-20261120-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-20 18:59:00', '2026-11-20 03:00:00', '2026-11-20 11:37:00', 31020, 'Completed for the day: 1 session, 8h 37m logged.', true, '2026-11-20 02:55:00', '2026-11-20 11:37:00', admin_id, p0, p0_team, client_id, pr1),
    ('c126d63c761de5c32165b0269', 'QuickBooks Online (QBO) journal entry posting', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Friday, 20 November 2026', 'Timesheet ref: ESP-TS-20261120-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-20 18:59:00', '2026-11-20 03:00:00', '2026-11-20 09:19:00', 22740, 'Completed for the day: 1 session, 6h 19m logged.', true, '2026-11-20 02:55:00', '2026-11-20 09:19:00', admin_id, p1, p1_team, client_id, pr1),
    ('c510497fc01c16835fa69002c', 'Excel reporting template build', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Saturday, 21 November 2026', 'Timesheet ref: ESP-TS-20261121-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-21 18:59:00', '2026-11-21 03:00:00', '2026-11-21 12:01:00', 32460, 'Completed for the day: 1 session, 9h 01m logged.', true, '2026-11-21 02:55:00', '2026-11-21 12:01:00', admin_id, p0, p0_team, client_id, pr1),
    ('c72a80352fc3e2c605839a59f', 'Excel reporting template build', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Sunday, 22 November 2026', 'Timesheet ref: ESP-TS-20261122-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-22 18:59:00', '2026-11-21 21:36:00', '2026-11-22 05:51:00', 29700, 'Completed for the day: 1 session, 8h 15m logged.', true, '2026-11-21 21:31:00', '2026-11-22 05:51:00', admin_id, p0, p0_team, client_id, pr1),
    ('c90ca9260ae0f869721ec084f', 'QuickBooks Online (QBO) finalisation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Monday, 23 November 2026', 'Timesheet ref: ESP-TS-20261123-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-23 18:59:00', '2026-11-23 03:00:00', '2026-11-23 08:10:00', 18600, 'Completed for the day: 1 session, 5h 10m logged.', true, '2026-11-23 02:55:00', '2026-11-23 08:10:00', admin_id, p0, p0_team, client_id, pr1),
    ('cd691ef92212ca505e17ba9d9', 'QuickBooks Online (QBO) finalisation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Monday, 23 November 2026', 'Timesheet ref: ESP-TS-20261123-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-23 18:59:00', '2026-11-23 03:00:00', '2026-11-23 09:12:00', 22320, 'Completed for the day: 2 sessions, 6h 12m logged.', true, '2026-11-23 02:55:00', '2026-11-23 09:12:00', admin_id, p1, p1_team, client_id, pr1),
    ('c0c45f99ad8a1c11054c22b8f', 'Excel reporting template build', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Tuesday, 24 November 2026', 'Timesheet ref: ESP-TS-20261124-AC-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-24 18:59:00', '2026-11-24 03:00:00', '2026-11-24 09:15:00', 22500, 'Completed for the day: 1 session, 6h 15m logged.', true, '2026-11-24 02:55:00', '2026-11-24 09:15:00', admin_id, p0, p0_team, client_id, pr1),
    ('cd6ccf0b58f493e031c118559', 'QuickBooks Online (QBO) finalisation', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Tuesday, 24 November 2026', 'Timesheet ref: ESP-TS-20261124-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-24 18:59:00', '2026-11-24 03:00:00', '2026-11-24 09:40:00', 24000, 'Completed for the day: 1 session, 6h 40m logged.', true, '2026-11-24 02:55:00', '2026-11-24 09:40:00', admin_id, p1, p1_team, client_id, pr1),
    ('c02061e7fd17f1761bdaaf491', 'QBO & QBD journal entry posting', 'Client engagement: ESP Group – multi-entity bookkeeping & financial statements
Work date: Wednesday, 25 November 2026', 'Timesheet ref: ESP-TS-20261125-HS-01
Source: ESP Time sheet – task-wise summary (Oct-26 & Nov-26), Nov-26 Time Periods sheet', 'COMPLETED', 'MEDIUM', '2026-11-25 18:59:00', '2026-11-25 13:12:00', '2026-11-25 18:07:00', 17700, 'Completed for the day: 1 session, 4h 55m logged.', true, '2026-11-25 13:07:00', '2026-11-25 18:07:00', admin_id, p1, p1_team, client_id, pr1)
  ON CONFLICT (id) DO NOTHING;

  INSERT INTO "TimeLog" (id, "startedAt", "endedAt", seconds, "taskId", "userId") VALUES
    ('cd4af797702a0052f00877e60', '2026-10-01 14:31:00', '2026-10-01 20:52:00', 22860, 'c24ce0cd254dc556444e8b391', p0),
    ('c28498a2be367d6b09d74840a', '2026-10-01 21:04:00', '2026-10-01 23:58:00', 10440, 'c4814d1993be66ae7548c23d5', p0),
    ('cf391f0e3489d73192ab73c81', '2026-10-01 14:49:00', '2026-10-01 17:07:00', 8280, 'cfa875a5bb1c79de596822c82', p1),
    ('cfcdb8ba290d3682f2b455aa0', '2026-10-01 17:21:00', '2026-10-01 19:48:00', 8820, 'cfa875a5bb1c79de596822c82', p1),
    ('c3923b2f8082a30d940beff2e', '2026-10-02 13:53:00', '2026-10-02 18:26:00', 16380, 'c9b4a86fa7dce559e0d582cc6', p0),
    ('c4577cc3e54c9d7055d8c5eeb', '2026-10-02 18:47:00', '2026-10-02 22:59:00', 15120, 'c9b4a86fa7dce559e0d582cc6', p0),
    ('c8f9b7b9e28ecc47b035a23be', '2026-10-02 14:51:00', '2026-10-02 18:30:00', 13140, 'c4615f46fae49616e79afff72', p1),
    ('cc4bd91dd4afb69e1b3593ba0', '2026-10-02 18:43:00', '2026-10-02 20:19:00', 5760, 'cdaeb976ad19746c3a6ee481d', p1),
    ('c8cc3d6c5d711b7bf134e1150', '2026-10-03 14:40:00', '2026-10-03 17:16:00', 9360, 'cdb2ab26f2234f2ea717619e6', p0),
    ('cc105121356b55b33c72c230a', '2026-10-03 17:40:00', '2026-10-03 20:34:00', 10440, 'c78618860a551e12ea15d5aee', p0),
    ('ca0970fffa57204dddf225fa1', '2026-10-03 15:13:00', '2026-10-03 16:58:00', 6300, 'ca7f0a0e5419e9475ab7f2a27', p1),
    ('ca3531e9237e16977b78b7a24', '2026-10-03 17:12:00', '2026-10-03 19:42:00', 9000, 'c4d8b8955299d6dd8aeb24e98', p1),
    ('cbcce1adc9c411cb7ee4c3e5c', '2026-10-03 14:50:00', '2026-10-03 18:50:00', 14400, 'c3db622ac1eda906e31d3a65f', p2),
    ('c4f8a1cc078115d595fa19f00', '2026-10-03 19:18:00', '2026-10-03 23:33:00', 15300, 'c5ac45f1968a695396b321517', p2),
    ('cc9d7fc0c7706d0fa977dd9c7', '2026-10-04 14:42:00', '2026-10-04 17:45:00', 10980, 'c73b6c66d53c54c3025009dec', p0),
    ('cecf56a7e5e91079c2b89c41c', '2026-10-04 18:03:00', '2026-10-04 21:15:00', 11520, 'c0dca7622103d5fa03bff2d78', p0),
    ('cad82102b198ab9ab4c594c21', '2026-10-04 14:38:00', '2026-10-04 18:23:00', 13500, 'c2d28abd5c22ee64b192df412', p1),
    ('c8648c2346908c81c84154457', '2026-10-05 14:38:00', '2026-10-05 19:44:00', 18360, 'cf1034b0fdad4380b9bd3255c', p0),
    ('c0f70c4392459de9fae405c61', '2026-10-05 20:01:00', '2026-10-05 23:25:00', 12240, 'cf16c61809fcf55dfd8375bbd', p0),
    ('c8d9b9aa57838f4df5a71e78c', '2026-10-05 15:29:00', '2026-10-05 18:08:00', 9540, 'cae1bc7cc85b7a77bad8e78b8', p1),
    ('ce46a5976e60d8043ed4447de', '2026-10-05 18:20:00', '2026-10-05 20:56:00', 9360, 'c316d7a41b3772dae631cf9b3', p1),
    ('c7d7102c33467d3c01a110653', '2026-10-05 15:27:00', '2026-10-05 18:06:00', 9540, 'c8b2ef7383afe8182d40c70ca', p2),
    ('c2f5b07fc99216c1ac9b8e721', '2026-10-05 18:27:00', '2026-10-05 20:03:00', 5760, 'c8b2ef7383afe8182d40c70ca', p2),
    ('cababb4798894cda259904e92', '2026-10-06 14:28:00', '2026-10-06 20:25:00', 21420, 'c1ccceee0931ae69a1e314a49', p0),
    ('c2aa854643750e8ca3dfc6fc0', '2026-10-06 20:40:00', '2026-10-06 22:58:00', 8280, 'ce8c2e282338ba07ce30ce3ec', p0),
    ('c8633ba79d8dcbce5da3782e2', '2026-10-06 14:40:00', '2026-10-06 17:31:00', 10260, 'c52f01912546a2f3634ff787a', p1),
    ('c5bf9fd20e432c4b9e6808b09', '2026-10-06 17:43:00', '2026-10-06 19:37:00', 6840, 'c631afeb235c87e7a033aa690', p1),
    ('ca730e4be824aa133e429804a', '2026-10-07 14:37:00', '2026-10-07 20:01:00', 19440, 'c903c1d68abd6f229129c67e3', p0),
    ('ce745972590651d7f6d4ddb05', '2026-10-07 20:22:00', '2026-10-07 22:28:00', 7560, 'c903c1d68abd6f229129c67e3', p0),
    ('c3a208f89cf582e2d5548d74e', '2026-10-07 15:23:00', '2026-10-07 19:02:00', 13140, 'cd60a20dfd47ba9fef680720f', p1),
    ('c899d7d901ec84008cc3f6603', '2026-10-07 19:29:00', '2026-10-07 21:05:00', 5760, 'c3f13e7386c70f27bbbfb98a6', p1),
    ('cc1f323ba287c27e243013f3d', '2026-10-07 14:56:00', '2026-10-07 17:50:00', 10440, 'cb1736cb3e2e132ebfc826162', p2),
    ('ca0e6c015cd114e65e045c6ff', '2026-10-07 18:03:00', '2026-10-07 20:24:00', 8460, 'cb1736cb3e2e132ebfc826162', p2),
    ('c566e32b10de3f403efe038d1', '2026-10-08 14:24:00', '2026-10-08 20:21:00', 21420, 'cef13d6ff08978c3a0c00f35c', p0),
    ('c8766ab2e4ac4f9bc39adb013', '2026-10-08 20:42:00', '2026-10-08 23:30:00', 10080, 'c160a201f457a437d94c683fe', p0),
    ('cd951af45b079246d8e384b21', '2026-10-08 15:19:00', '2026-10-08 17:25:00', 7560, 'cbb66ef5d3cdc79caab80acf4', p1),
    ('cf78f9672fb37351d8f917f5e', '2026-10-08 17:45:00', '2026-10-08 20:24:00', 9540, 'cf40a5753ae2c084c6afd451b', p1),
    ('cccdfcc000d7bf8dd8f171e75', '2026-10-08 15:32:00', '2026-10-08 18:17:00', 9900, 'cb29dd5ab3cc8006786e90de4', p2),
    ('cced6aa83b1db7122158972a9', '2026-10-08 18:33:00', '2026-10-08 20:18:00', 6300, 'c5a888c392d5ea81aa84763d0', p2),
    ('c34baa4885326482746332d47', '2026-10-09 14:26:00', '2026-10-09 22:32:00', 29160, 'c1423a3677d44ee789135a4b7', p0),
    ('c422b94a3bbe6dfcb2bf0a5d4', '2026-10-09 22:49:00', '2026-10-10 00:28:00', 5940, 'c1423a3677d44ee789135a4b7', p0),
    ('cbcff86969ac8f3174c39aa6f', '2026-10-09 15:15:00', '2026-10-09 18:33:00', 11880, 'c8a85e9449cf9b5e19f142f1b', p1),
    ('cdb0bf5962a7773146848b7d5', '2026-10-09 18:47:00', '2026-10-09 20:14:00', 5220, 'c37fade3032324a2461912c42', p1),
    ('c74c9188024f9e30e7b0f7f3e', '2026-10-09 14:46:00', '2026-10-09 17:01:00', 8100, 'ced442943d33e5a136ee31f11', p2),
    ('c42186b6b5927a28511a27e68', '2026-10-09 17:17:00', '2026-10-09 19:32:00', 8100, 'ced442943d33e5a136ee31f11', p2),
    ('c49141dd28079b74735e2cb57', '2026-10-10 14:48:00', '2026-10-10 17:51:00', 10980, 'cb26f0e1b2e0668415dd571d1', p0),
    ('c303a4f2000fb94d6b908d748', '2026-10-10 18:14:00', '2026-10-10 20:56:00', 9720, 'c73cf111fbe08b18f9b849ddc', p0),
    ('c2f3f199c05864edc5b251608', '2026-10-10 14:38:00', '2026-10-10 17:32:00', 10440, 'c727d05aeafb61207d855b064', p1),
    ('cd37f2dc6f7a2381b651f7a85', '2026-10-10 17:43:00', '2026-10-10 19:04:00', 4860, 'c017929ee32fb5586045ef40e', p1),
    ('cd86bdbdc37258e0bac74a911', '2026-10-11 14:33:00', '2026-10-11 17:36:00', 10980, 'ce32a269b337dc3abad0a63b4', p0),
    ('c4d29dac0958923c2d8bf93a4', '2026-10-11 18:03:00', '2026-10-11 20:45:00', 9720, 'c8ca403ffac0673ba2cb46d62', p0),
    ('c436b729c9ef9b6127ec1c83e', '2026-10-11 15:29:00', '2026-10-11 17:35:00', 7560, 'cf231fa470440ee17148584d4', p1),
    ('c2ac01dd4ad4071180f376be7', '2026-10-11 17:59:00', '2026-10-11 20:08:00', 7740, 'cd4a859c9cffa06c0a5dc560a', p1),
    ('c080848a246d733d24fcda834', '2026-10-12 13:48:00', '2026-10-12 18:39:00', 17460, 'ccd7acdceacb4b10d7e248499', p0),
    ('ce94a7543cc5f32d7e2c115ab', '2026-10-12 18:56:00', '2026-10-12 22:35:00', 13140, 'ceae16a763bce8e2c736b9ac2', p0),
    ('cc864db0e5ae3005bda68d75d', '2026-10-12 15:09:00', '2026-10-12 17:36:00', 8820, 'cd46703a039ba0bf724cfe67a', p1),
    ('c8865def5037b6026218a55ab', '2026-10-12 18:04:00', '2026-10-12 20:52:00', 10080, 'c1ff67543306e6a0fdb4d1c76', p1),
    ('c5b3b81afeaa2c10c1fd6ae69', '2026-10-12 14:44:00', '2026-10-12 16:59:00', 8100, 'cf0408a97fe4a9ca75e4ab4f7', p2),
    ('cfe693c4a86e728add395c32c', '2026-10-13 13:54:00', '2026-10-13 19:21:00', 19620, 'c7f1ecbc1dc86cd53590efaf8', p0),
    ('c3c422fc32b0f09bc948087ee', '2026-10-13 19:45:00', '2026-10-14 00:03:00', 15480, 'c74a9099711c054d7df693b90', p0),
    ('c638a169c5acb8912a18a5c4a', '2026-10-13 15:03:00', '2026-10-13 17:09:00', 7560, 'cc375eb8ec5528e11a01f7aa7', p1),
    ('c2c4d5d250b51200e55c229c9', '2026-10-13 17:32:00', '2026-10-13 20:11:00', 9540, 'cf33b9db219ff84fcacb3b2de', p1),
    ('c6a4cae8dfddf2995d8499ca4', '2026-10-13 14:54:00', '2026-10-13 16:24:00', 5400, 'c421ed9e03efb42b77d741693', p2),
    ('c22f8ec0168ad4142a4cefaef', '2026-10-14 14:16:00', '2026-10-14 19:07:00', 17460, 'c951bab7a7c125417cdb78857', p0),
    ('c8cccda118ad1b72fe4a774e8', '2026-10-14 19:32:00', '2026-10-14 23:11:00', 13140, 'c7161d2ae8a68e73ca7db7d21', p0),
    ('ce8212044936e791e25f3ac68', '2026-10-14 14:57:00', '2026-10-14 18:33:00', 12960, 'cd7282552549c0058536b2581', p1),
    ('cf32070dd394c8a0ba27e3741', '2026-10-14 19:01:00', '2026-10-14 21:40:00', 9540, 'cc996db92a150f21bf2504865', p1),
    ('cdbb717fb96c0421c2194b765', '2026-10-14 15:13:00', '2026-10-14 21:19:00', 21960, 'cc73be9f68f8b8e811da822a7', p2),
    ('c58e8169b604adb6e613cad65', '2026-10-14 21:36:00', '2026-10-14 23:45:00', 7740, 'c17fed23bfa346accc30123ee', p2),
    ('c291704feeb03e25222088dc0', '2026-10-15 14:20:00', '2026-10-15 20:44:00', 23040, 'ce0af38631e2d7ae1cbcc1da0', p0),
    ('cc9cbc9eb64747401554a9319', '2026-10-15 20:58:00', '2026-10-16 00:19:00', 12060, 'ce0af38631e2d7ae1cbcc1da0', p0),
    ('c488498a49cfb4425e2593a24', '2026-10-15 14:33:00', '2026-10-15 18:06:00', 12780, 'c9ad35990de7526e6a67c8a07', p1),
    ('c02fd3008cec2d828ba366c27', '2026-10-15 18:32:00', '2026-10-15 21:14:00', 9720, 'c3c994550d7f5e107ad7a0631', p1),
    ('c26263c19482573512e2fa3fd', '2026-10-16 14:14:00', '2026-10-16 21:02:00', 24480, 'cd0246fc0e576b265f85e06aa', p0),
    ('c1483c0b00a7a429521225428', '2026-10-16 21:18:00', '2026-10-16 23:45:00', 8820, 'cd2a87210a276f7dcaf01d82b', p0),
    ('cdeb04e2e91b5f1c330f3ff74', '2026-10-16 14:39:00', '2026-10-16 18:09:00', 12600, 'c3c309a029a728b24180c014a', p1),
    ('cf39fa2c733840d4dad6f04ce', '2026-10-16 18:26:00', '2026-10-16 20:41:00', 8100, 'cc7c4a2bcd6cdcba41e91f2bc', p1),
    ('c953fc5f86e6e204374de3871', '2026-10-17 14:22:00', '2026-10-17 17:43:00', 12060, 'cd2b056a3c874d0058ca898e4', p0),
    ('c8d8e75d754ebc281f406e31c', '2026-10-17 18:02:00', '2026-10-17 20:56:00', 10440, 'cd05a25b83b3bcb14e71078ce', p0),
    ('c93ae20192741baa2ccc33e67', '2026-10-17 14:46:00', '2026-10-17 16:58:00', 7920, 'c0b89d88109ae94b653a9fc28', p1),
    ('c35e86b5158af90147d2d4951', '2026-10-17 17:20:00', '2026-10-17 18:53:00', 5580, 'c0ae5366797e12948a096f2d6', p1),
    ('cca9659c88d3af1ed72c52fc7', '2026-10-18 13:52:00', '2026-10-18 17:04:00', 11520, 'c8f5dd31c557d29d55f0c5ec7', p0),
    ('c73fee227a347555b4acada12', '2026-10-18 17:27:00', '2026-10-18 20:00:00', 9180, 'c95e7efa70512a41d5757f03a', p0),
    ('c7503e4241b3b4a9b2bf48463', '2026-10-18 15:24:00', '2026-10-18 17:30:00', 7560, 'ccf49d06dda3d1cebfa241b39', p1),
    ('c560aaa5bb7b3ae332cf4e22d', '2026-10-18 17:50:00', '2026-10-18 19:59:00', 7740, 'c42f1674be5515fd1b705f14c', p1),
    ('cea7e82530fd848ad18567cba', '2026-10-19 14:53:00', '2026-10-19 21:20:00', 23220, 'c15c8cec43916eec73becba2d', p0),
    ('c431f5038fbf8e5ae10d3b68b', '2026-10-19 21:36:00', '2026-10-20 00:24:00', 10080, 'c311f7f6b55d28fe42adc6de2', p0),
    ('c617f3ab2fba4483f63d5fdcd', '2026-10-19 14:25:00', '2026-10-19 18:25:00', 14400, 'c4385cbea5aaf3a05a97ad9e9', p1),
    ('c349c10bbca7e57f76096d413', '2026-10-19 18:46:00', '2026-10-19 20:31:00', 6300, 'c4385cbea5aaf3a05a97ad9e9', p1),
    ('c9e2e4f4c0763254a0d13e99a', '2026-10-20 14:13:00', '2026-10-20 18:43:00', 16200, 'cba97b9c9786b1deb228da583', p0),
    ('c46b5dd48f392a583857f77c7', '2026-10-20 18:55:00', '2026-10-20 23:40:00', 17100, 'c56c93e3ff5174d6cb4b2a679', p0),
    ('c80608b78060924cb02b53ce1', '2026-10-20 15:11:00', '2026-10-20 17:26:00', 8100, 'c9ba6a4c588cc317612fb9e08', p1),
    ('c935fad293cf93f692dd4c4f9', '2026-10-20 17:50:00', '2026-10-20 20:20:00', 9000, 'cc08eb9459cb5c29bc3552471', p1),
    ('c20605bac5ab733b6e5db980d', '2026-10-21 13:57:00', '2026-10-21 18:27:00', 16200, 'ce2027ab3aa1ad45a2950c39b', p0),
    ('c3da09e8da090ae5917682242', '2026-10-21 18:41:00', '2026-10-21 23:26:00', 17100, 'c4b289a7137ef3444fe3151b0', p0),
    ('c85de3ecc6aa4e0f9426020db', '2026-10-21 14:57:00', '2026-10-21 17:33:00', 9360, 'c31dfbeb88bbdd5380a873920', p1),
    ('c98dfe8796986790f81cc7e23', '2026-10-21 17:48:00', '2026-10-21 20:57:00', 11340, 'ceeb8647863bf5ab6b5bb616f', p1),
    ('ce0c2e8855e758d7ec99947ce', '2026-10-22 14:29:00', '2026-10-22 20:14:00', 20700, 'c9bd1072011401bcb3e4bc26c', p0),
    ('cae89ad84e3e87dac522d2059', '2026-10-22 20:31:00', '2026-10-22 23:31:00', 10800, 'cade47d6e4a5243e881a0f77d', p0),
    ('c4a37e681a9cb25ff07c1f56e', '2026-10-22 15:21:00', '2026-10-22 18:30:00', 11340, 'c842b5e3229c6e4de406304a5', p1),
    ('c76c6c99ed3eaa9910ab25713', '2026-10-22 18:56:00', '2026-10-22 22:02:00', 11160, 'cf66493411afb87af74c15b61', p1),
    ('c12329ca43121572aefddaace', '2026-10-23 14:58:00', '2026-10-23 19:13:00', 15300, 'c894e354fa891443d6f5c705f', p0),
    ('c63ebf4b92211594da3d53d99', '2026-10-23 19:30:00', '2026-10-23 23:45:00', 15300, 'ccce5205e06e88942ef5954ba', p0),
    ('c72effbf0502df6b91fbc658c', '2026-10-23 14:28:00', '2026-10-23 17:22:00', 10440, 'cb5df1cd36177b96aff7d9594', p1),
    ('c4567529dbf633e84385f167a', '2026-10-23 17:50:00', '2026-10-23 21:11:00', 12060, 'c2f8157fc7e7c8929470d5dc6', p1),
    ('c8b3b7a55c32859c0840f5191', '2026-10-23 15:45:00', '2026-10-23 18:09:00', 8640, 'cd3b751c87d47ba6339e8b19e', p2),
    ('ca50da8841dab514a89db90a6', '2026-10-23 18:09:00', '2026-10-23 21:39:00', 12600, 'c77934f42a2edcb7dd30c2112', p2),
    ('c2a9a1db42e0e8145c93722c5', '2026-10-23 22:30:00', '2026-10-23 23:15:00', 2700, 'c77934f42a2edcb7dd30c2112', p2),
    ('cd09a1844376d6613295130e7', '2026-10-23 22:00:00', '2026-10-23 22:30:00', 1800, 'c139e073a7be91425ff97272e', p2),
    ('c06f8c097a881ce7f3c3ca6c3', '2026-10-23 23:15:00', '2026-10-24 00:21:00', 3960, 'c120b05c4cc2ac6d6b8ed1678', p2),
    ('c4ba6f89c3bac6076de817c17', '2026-10-24 14:04:00', '2026-10-24 17:34:00', 12600, 'ca13304f68b5e8af99c74e51d', p0),
    ('cd0f485e9867efbc8d704d85f', '2026-10-24 17:53:00', '2026-10-24 20:38:00', 9900, 'ca13304f68b5e8af99c74e51d', p0),
    ('c9c3881b847ccb9a4c02c185c', '2026-10-24 15:01:00', '2026-10-24 16:46:00', 6300, 'ce20839a3d0da057b42fb8650', p1),
    ('c153eb43a5df92c0df2f64ebd', '2026-10-24 17:08:00', '2026-10-24 19:08:00', 7200, 'cc784461a3b4d8107a35b20ae', p1),
    ('cc0618ad05f47a1f68a82d43e', '2026-10-25 14:13:00', '2026-10-25 18:04:00', 13860, 'c90a6c1b13e9300cbe7b630ea', p0),
    ('cd29cb5bfce8f85f018f575d9', '2026-10-25 18:15:00', '2026-10-25 20:09:00', 6840, 'c88ac6e26304b800a14fd9e6e', p0),
    ('ced0e009cad377ed72a95119b', '2026-10-25 14:36:00', '2026-10-25 16:21:00', 6300, 'ca17082f7d7274036eab2566a', p1),
    ('c5f8637b16f06608213354fb5', '2026-10-25 16:33:00', '2026-10-25 19:03:00', 9000, 'cb20545ca4a820bbd670de6c5', p1),
    ('c1b3230ae059d8a43fd6bf2a3', '2026-10-26 13:49:00', '2026-10-26 18:49:00', 18000, 'c20234e86eea5c5b0435f9cec', p0),
    ('c9f0f03e0df33c7869b1dcc5d', '2026-10-26 19:01:00', '2026-10-26 23:16:00', 15300, 'c20234e86eea5c5b0435f9cec', p0),
    ('c3eb833e6775935a62b0fc340', '2026-10-26 15:20:00', '2026-10-26 17:53:00', 9180, 'cafdbb437f0d41dd6cec2cef2', p1),
    ('ce3a23bf70bfc91c7780dbdcb', '2026-10-26 18:20:00', '2026-10-26 20:32:00', 7920, 'cdc9c30deefcecd09345cc7eb', p1),
    ('c3416af2d70a717d1795adf82', '2026-10-27 14:57:00', '2026-10-27 20:36:00', 20340, 'c4f08e1421bf0d2e288941ee4', p0),
    ('caa6f235f75d6e73972f9f333', '2026-10-27 20:52:00', '2026-10-28 00:43:00', 13860, 'c187619d76520ac038c50fce2', p0),
    ('c06b88ee0fed3c47b35209ae9', '2026-10-27 14:47:00', '2026-10-27 16:50:00', 7380, 'c1767e22433e65ea842d79792', p1),
    ('ced4c53c9799e44c5419b8a05', '2026-10-27 17:06:00', '2026-10-27 19:33:00', 8820, 'c1767e22433e65ea842d79792', p1),
    ('c10d8018d4529e84300b28045', '2026-10-28 14:38:00', '2026-10-28 18:44:00', 14760, 'c45758740e705fa615fc37b3a', p0),
    ('c36dd945e948b810d607970ad', '2026-10-28 19:01:00', '2026-10-28 23:40:00', 16740, 'cebfa60ee85b4893df07fcab4', p0),
    ('c2a2e1d39f822df5a902e8a10', '2026-10-28 14:50:00', '2026-10-28 17:56:00', 11160, 'cc01a9b188e15101549fb91c7', p1),
    ('c5390d4b2080e3a9037840655', '2026-10-28 18:17:00', '2026-10-28 20:26:00', 7740, 'cbb7c32bbedd4b3fad788f175', p1),
    ('c74d59450d1174cb3d1c76501', '2026-10-29 14:29:00', '2026-10-29 17:47:00', 11880, 'c624610da4a9186a4295c3c1e', p0),
    ('cc60806197b2a10564fed00d7', '2026-10-29 17:47:00', '2026-10-29 20:44:00', 10620, 'ca1bd923f081b721ac05e4911', p0),
    ('c8fd380f2676e0d55b942b79c', '2026-10-29 21:03:00', '2026-10-29 23:33:00', 9000, 'cb7c62161b72e501bb37eae5f', p0),
    ('c551375c63cb5af75d96e6c37', '2026-10-29 15:05:00', '2026-10-29 17:17:00', 7920, 'c6834769b24a3676ac70b33c1', p1),
    ('c58236cad3bcc3e7b31b93624', '2026-10-29 17:30:00', '2026-10-29 20:33:00', 10980, 'ccb6dcbbe638731e3572db163', p1),
    ('c43eb0d0ad9222bf1d0c2fb31', '2026-10-30 14:54:00', '2026-10-30 15:30:00', 2160, 'c7e8cde634a372ebc6691ccf0', p0),
    ('c16cde34da49e1a286badb515', '2026-10-30 15:30:00', '2026-10-30 16:39:00', 4140, 'c190d9a8d29d1e40af03ccff1', p0),
    ('ce269037cf8c579875dfe5f34', '2026-10-30 16:39:00', '2026-10-30 19:57:00', 11880, 'cb51e3386ff4b7e8f3490ea8b', p0),
    ('cd913c20b54f0676c8a70f4f9', '2026-10-30 19:57:00', '2026-10-30 21:18:00', 4860, 'c170f9cea599cb4e32698746a', p0),
    ('c4128a9cd71851a749667b9f3', '2026-10-30 21:46:00', '2026-10-31 00:07:00', 8460, 'ca81da9850a050ffb8fc58425', p0),
    ('cdd4bf768abfcab29f5da566a', '2026-10-30 14:56:00', '2026-10-30 16:02:00', 3960, 'c8f1c9933f39198100ed652ff', p1),
    ('c0dc6f76c6b7bfd7149721018', '2026-10-30 16:02:00', '2026-10-30 18:05:00', 7380, 'c93f9ae23dd3dfceb9e8615e9', p1),
    ('c55c182c67827ed82d5ed71cd', '2026-10-30 18:28:00', '2026-10-30 19:25:00', 3420, 'c24854474f0f204c8715e6fd3', p1),
    ('ceee70178cfb322bb610bd41d', '2026-10-30 19:25:00', '2026-10-30 20:34:00', 4140, 'c8b3db930835ff3905dbc3cc9', p1),
    ('c91f5555273708484f2067099', '2026-10-31 14:52:00', '2026-10-31 15:49:00', 3420, 'c4bfcd8e05760172984ac546b', p0),
    ('c525b30abf3d99de7c9f6b987', '2026-10-31 15:49:00', '2026-10-31 17:55:00', 7560, 'cd4b0f467d14aa5c23bc17a49', p0),
    ('cd6f30102e81e20c36fbe896c', '2026-10-31 17:55:00', '2026-10-31 18:37:00', 2520, 'cc5b7f3f09569547fc424cffd', p0),
    ('ca42aa4594f057dd599a52115', '2026-10-31 19:03:00', '2026-10-31 21:33:00', 9000, 'cea1f858766c35f4574aad24e', p0),
    ('c36b3fc29a98688bbe71efe4e', '2026-10-31 14:52:00', '2026-10-31 15:55:00', 3780, 'c9dd2528a87131a376c4fcbb8', p1),
    ('c786bd7a99abbf161f5ddb55b', '2026-10-31 15:55:00', '2026-10-31 16:37:00', 2520, 'c970e6d6583c4fb64fff1f2bf', p1),
    ('ca5b24609e01cf8eb2fd24cdb', '2026-10-31 16:37:00', '2026-10-31 17:13:00', 2160, 'c1bd5516ec38d406b56d53938', p1),
    ('c125fe707690f17993d6145db', '2026-10-31 17:13:00', '2026-10-31 18:22:00', 4140, 'ced16be2006d85bbc756cc57a', p1),
    ('c762fe8e4836ac3eb5c5c4d52', '2026-10-31 18:22:00', '2026-10-31 18:37:00', 900, 'c86a208ad7932d5acd61efb1d', p1),
    ('c10b500b1b4de76768f4a7ad1', '2026-11-01 03:00:00', '2026-11-01 11:15:00', 29700, 'cd91a9ed6e24fcb8c2ecffb30', p0),
    ('c95d47e66426aff698d7784d9', '2026-11-02 03:00:00', '2026-11-02 09:00:00', 21600, 'cebd9c7cd81960bffcac2b217', p0),
    ('cc5a220d9d02d57fb7b441980', '2026-11-02 09:00:00', '2026-11-02 10:50:00', 6600, 'cebd9c7cd81960bffcac2b217', p0),
    ('c2112962f454d6f10e292eba4', '2026-11-02 13:44:41', '2026-11-02 19:52:41', 22080, 'c1af7adb9abb17a9706c49561', p1),
    ('c8e9020001d4bf257bf6d3ada', '2026-11-03 03:00:00', '2026-11-03 09:10:00', 22200, 'c429cd7bce0ea6140f71a2a41', p0),
    ('c696574f9c1f381542a4ad453', '2026-11-03 09:10:00', '2026-11-03 11:10:00', 7200, 'c429cd7bce0ea6140f71a2a41', p0),
    ('cfdabf8b04aedd0c50fcf63fa', '2026-11-02 19:52:41', '2026-11-03 01:46:41', 21240, 'c467c6ac6ae7a29de25a41edd', p1),
    ('cb68e85ed8a9733aec1d2b447', '2026-11-04 03:00:00', '2026-11-04 10:45:00', 27900, 'c27fce7b1690b0dde16b41e95', p0),
    ('c392e889f9f9721738c199c94', '2026-11-04 03:00:00', '2026-11-04 09:27:00', 23220, 'c44afb434c285e4d885e6856e', p1),
    ('c76d406f5d08f776930c3db8c', '2026-11-05 03:00:00', '2026-11-05 10:55:00', 28500, 'c76dceea67e1fcb159f209986', p0),
    ('c7c3b5766f6a0c46c52ce5922', '2026-11-05 03:00:00', '2026-11-05 08:40:00', 20400, 'c633c5a65f7fb6430593f83a7', p1),
    ('ca290b5c0d3bcb4818e8c1c38', '2026-11-06 03:00:00', '2026-11-06 11:20:00', 30000, 'cd29b94c9ad34c4f3639b847d', p0),
    ('c3641a0dac0346664531d4020', '2026-11-06 03:00:00', '2026-11-06 09:10:00', 22200, 'cfc2bfd73538f6f1f5e148812', p1),
    ('c615bae8cfa91f7e3cd2ec86f', '2026-11-07 03:00:00', '2026-11-07 11:17:00', 29820, 'c2ff748d67bd3622b0d3dff71', p0),
    ('c5f5c77b71d0bd8e73a70ae92', '2026-11-08 03:00:00', '2026-11-08 11:25:00', 30300, 'cb810b61e2e28dcd745627bc1', p0),
    ('cad06f3fd988aca218e08a61c', '2026-11-08 03:00:00', '2026-11-08 04:45:00', 6300, 'cfb30912f309e622337d9c129', p1),
    ('cf94e2bf9bed791d41635a288', '2026-11-09 03:00:00', '2026-11-09 12:25:00', 33900, 'c0e8f116778c0e264ee53b152', p0),
    ('ceaf9987020d7adce98338ff9', '2026-11-09 13:53:52', '2026-11-09 20:03:52', 22200, 'cb8a8185bfda46cd78a86bc7e', p1),
    ('ca8851f6a271488b18389c84a', '2026-11-10 03:00:00', '2026-11-10 10:50:00', 28200, 'c44159df28e5d08d3b3ad68ed', p0),
    ('cdb3b48ff85317492d473003b', '2026-11-10 03:00:00', '2026-11-10 09:00:00', 21600, 'ca50147abe581609bc4a13eac', p1),
    ('c6fa3555156684157383930a2', '2026-11-11 03:00:00', '2026-11-11 10:40:00', 27600, 'ccdbb460357e49e7a4eff2ca6', p0),
    ('c01009bcb98c158c2140916b2', '2026-11-11 03:00:00', '2026-11-11 09:45:00', 24300, 'ce83ea0015e20954b3d593099', p1),
    ('c3199e95cdec9aa2b54736bba', '2026-11-12 03:00:00', '2026-11-12 11:07:00', 29220, 'c33392f6210fb91b135be4bef', p0),
    ('c8b368de652d6305294a34dd7', '2026-11-12 03:00:00', '2026-11-12 09:25:00', 23100, 'c9d0423717807ec2320794561', p1),
    ('c91a81dd6cafc15a57e69f31f', '2026-11-13 03:00:00', '2026-11-13 12:15:00', 33300, 'c21f4cd6480f3776319d4471a', p0),
    ('c4566a23c53081a6eedfa03f7', '2026-11-13 03:00:00', '2026-11-13 09:05:00', 21900, 'c407414a8cbfbc9a1addc994f', p1),
    ('c57962a6af74170b4411bebd7', '2026-11-14 03:00:00', '2026-11-14 11:25:00', 30300, 'c0e7606316c2836dd6afba7af', p0),
    ('cbd0374588a329b06f60ae8db', '2026-11-15 13:36:56', '2026-11-15 21:33:56', 28620, 'c2da17194ffa3e4f7b234db32', p0),
    ('cb7ede03e55489344d6d47ee6', '2026-11-15 03:00:00', '2026-11-15 04:28:00', 5280, 'ced5b0981180698f163832184', p1),
    ('cc6091b2c77f3aad2123e17f5', '2026-11-15 04:28:00', '2026-11-15 05:48:00', 4800, 'ced5b0981180698f163832184', p1),
    ('c936058e15e5ff2a399f849cb', '2026-11-16 03:00:00', '2026-11-16 11:27:00', 30420, 'cca86b2a5d01e948efafcc4f2', p0),
    ('cd8babeb5a703f92132436cff', '2026-11-16 03:00:00', '2026-11-16 09:35:00', 23700, 'c9df40197b59b49116ce8949b', p1),
    ('c070466b3313a4add9cf8830e', '2026-11-16 09:35:00', '2026-11-16 10:35:00', 3600, 'c9df40197b59b49116ce8949b', p1),
    ('cc98da0e25fed465c9b2b9bd0', '2026-11-17 03:00:00', '2026-11-17 12:27:00', 34020, 'ce81aeee05dfd74f363ffdbae', p0),
    ('caa3186eee8cedf122e010a67', '2026-11-17 03:00:00', '2026-11-17 09:40:00', 24000, 'c297ad64b2b0fadf7556db7e4', p1),
    ('cf01657eb14612fede8a9e8d9', '2026-11-18 03:00:00', '2026-11-18 11:37:00', 31020, 'c2767b28ddf57c2247a76e45d', p0),
    ('c1c7467d8943051689e5c6a75', '2026-11-18 03:00:00', '2026-11-18 07:08:00', 14880, 'cd4979871b72542087365a1b6', p1),
    ('c84e5447c3e348df390af774f', '2026-11-19 03:00:00', '2026-11-19 10:47:00', 28020, 'c1d8a12d1f44be0ffdd3cdce7', p0),
    ('c8ac486eb7f7809abfbfe72d4', '2026-11-19 03:00:00', '2026-11-19 07:15:00', 15300, 'c7130aa6c535aadb16a631ae3', p1),
    ('cab07d40269d570160b4d137e', '2026-11-20 03:00:00', '2026-11-20 11:37:00', 31020, 'c593d9b71466994104ceb5790', p0),
    ('c504633f98a4a853540a8590d', '2026-11-20 03:00:00', '2026-11-20 09:19:00', 22740, 'c126d63c761de5c32165b0269', p1),
    ('c56ba8e4f6f96f7f2a0dc9fee', '2026-11-21 03:00:00', '2026-11-21 12:01:00', 32460, 'c510497fc01c16835fa69002c', p0),
    ('c7ef86ff42b1cec7ef89cb371', '2026-11-21 21:36:00', '2026-11-22 05:51:00', 29700, 'c72a80352fc3e2c605839a59f', p0),
    ('c3fe9560ef587cc53621ae586', '2026-11-23 03:00:00', '2026-11-23 08:10:00', 18600, 'c90ca9260ae0f869721ec084f', p0),
    ('c135b4830513e83202072ba8f', '2026-11-23 03:00:00', '2026-11-23 09:02:00', 21720, 'cd691ef92212ca505e17ba9d9', p1),
    ('cb1bf2924b769aee985d1a60c', '2026-11-23 09:02:00', '2026-11-23 09:12:00', 600, 'cd691ef92212ca505e17ba9d9', p1),
    ('c1f3c32be9079593d71899c9e', '2026-11-24 03:00:00', '2026-11-24 09:15:00', 22500, 'c0c45f99ad8a1c11054c22b8f', p0),
    ('ce5fc7d681113ecfbdeaed972', '2026-11-24 03:00:00', '2026-11-24 09:40:00', 24000, 'cd6ccf0b58f493e031c118559', p1),
    ('cd308e756b2a296499f214fdd', '2026-11-25 13:12:00', '2026-11-25 18:07:00', 17700, 'c02061e7fd17f1761bdaaf491', p1)
  ON CONFLICT (id) DO NOTHING;
  -- Newer FixFlow versions mark past work as manual entries and record who added them.
  IF EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name = 'TimeLog' AND column_name = 'manual') THEN
    log_ids := ARRAY['cd4af797702a0052f00877e60', 'c28498a2be367d6b09d74840a', 'cf391f0e3489d73192ab73c81', 'cfcdb8ba290d3682f2b455aa0', 'c3923b2f8082a30d940beff2e', 'c4577cc3e54c9d7055d8c5eeb', 'c8f9b7b9e28ecc47b035a23be', 'cc4bd91dd4afb69e1b3593ba0', 'c8cc3d6c5d711b7bf134e1150', 'cc105121356b55b33c72c230a', 'ca0970fffa57204dddf225fa1', 'ca3531e9237e16977b78b7a24', 'cbcce1adc9c411cb7ee4c3e5c', 'c4f8a1cc078115d595fa19f00', 'cc9d7fc0c7706d0fa977dd9c7', 'cecf56a7e5e91079c2b89c41c', 'cad82102b198ab9ab4c594c21', 'c8648c2346908c81c84154457', 'c0f70c4392459de9fae405c61', 'c8d9b9aa57838f4df5a71e78c', 'ce46a5976e60d8043ed4447de', 'c7d7102c33467d3c01a110653', 'c2f5b07fc99216c1ac9b8e721', 'cababb4798894cda259904e92', 'c2aa854643750e8ca3dfc6fc0', 'c8633ba79d8dcbce5da3782e2', 'c5bf9fd20e432c4b9e6808b09', 'ca730e4be824aa133e429804a', 'ce745972590651d7f6d4ddb05', 'c3a208f89cf582e2d5548d74e', 'c899d7d901ec84008cc3f6603', 'cc1f323ba287c27e243013f3d', 'ca0e6c015cd114e65e045c6ff', 'c566e32b10de3f403efe038d1', 'c8766ab2e4ac4f9bc39adb013', 'cd951af45b079246d8e384b21', 'cf78f9672fb37351d8f917f5e', 'cccdfcc000d7bf8dd8f171e75', 'cced6aa83b1db7122158972a9', 'c34baa4885326482746332d47', 'c422b94a3bbe6dfcb2bf0a5d4', 'cbcff86969ac8f3174c39aa6f', 'cdb0bf5962a7773146848b7d5', 'c74c9188024f9e30e7b0f7f3e', 'c42186b6b5927a28511a27e68', 'c49141dd28079b74735e2cb57', 'c303a4f2000fb94d6b908d748', 'c2f3f199c05864edc5b251608', 'cd37f2dc6f7a2381b651f7a85', 'cd86bdbdc37258e0bac74a911', 'c4d29dac0958923c2d8bf93a4', 'c436b729c9ef9b6127ec1c83e', 'c2ac01dd4ad4071180f376be7', 'c080848a246d733d24fcda834', 'ce94a7543cc5f32d7e2c115ab', 'cc864db0e5ae3005bda68d75d', 'c8865def5037b6026218a55ab', 'c5b3b81afeaa2c10c1fd6ae69', 'cfe693c4a86e728add395c32c', 'c3c422fc32b0f09bc948087ee', 'c638a169c5acb8912a18a5c4a', 'c2c4d5d250b51200e55c229c9', 'c6a4cae8dfddf2995d8499ca4', 'c22f8ec0168ad4142a4cefaef', 'c8cccda118ad1b72fe4a774e8', 'ce8212044936e791e25f3ac68', 'cf32070dd394c8a0ba27e3741', 'cdbb717fb96c0421c2194b765', 'c58e8169b604adb6e613cad65', 'c291704feeb03e25222088dc0', 'cc9cbc9eb64747401554a9319', 'c488498a49cfb4425e2593a24', 'c02fd3008cec2d828ba366c27', 'c26263c19482573512e2fa3fd', 'c1483c0b00a7a429521225428', 'cdeb04e2e91b5f1c330f3ff74', 'cf39fa2c733840d4dad6f04ce', 'c953fc5f86e6e204374de3871', 'c8d8e75d754ebc281f406e31c', 'c93ae20192741baa2ccc33e67', 'c35e86b5158af90147d2d4951', 'cca9659c88d3af1ed72c52fc7', 'c73fee227a347555b4acada12', 'c7503e4241b3b4a9b2bf48463', 'c560aaa5bb7b3ae332cf4e22d', 'cea7e82530fd848ad18567cba', 'c431f5038fbf8e5ae10d3b68b', 'c617f3ab2fba4483f63d5fdcd', 'c349c10bbca7e57f76096d413', 'c9e2e4f4c0763254a0d13e99a', 'c46b5dd48f392a583857f77c7', 'c80608b78060924cb02b53ce1', 'c935fad293cf93f692dd4c4f9', 'c20605bac5ab733b6e5db980d', 'c3da09e8da090ae5917682242', 'c85de3ecc6aa4e0f9426020db', 'c98dfe8796986790f81cc7e23', 'ce0c2e8855e758d7ec99947ce', 'cae89ad84e3e87dac522d2059', 'c4a37e681a9cb25ff07c1f56e', 'c76c6c99ed3eaa9910ab25713', 'c12329ca43121572aefddaace', 'c63ebf4b92211594da3d53d99', 'c72effbf0502df6b91fbc658c', 'c4567529dbf633e84385f167a', 'c8b3b7a55c32859c0840f5191', 'ca50da8841dab514a89db90a6', 'c2a9a1db42e0e8145c93722c5', 'cd09a1844376d6613295130e7', 'c06f8c097a881ce7f3c3ca6c3', 'c4ba6f89c3bac6076de817c17', 'cd0f485e9867efbc8d704d85f', 'c9c3881b847ccb9a4c02c185c', 'c153eb43a5df92c0df2f64ebd', 'cc0618ad05f47a1f68a82d43e', 'cd29cb5bfce8f85f018f575d9', 'ced0e009cad377ed72a95119b', 'c5f8637b16f06608213354fb5', 'c1b3230ae059d8a43fd6bf2a3', 'c9f0f03e0df33c7869b1dcc5d', 'c3eb833e6775935a62b0fc340', 'ce3a23bf70bfc91c7780dbdcb', 'c3416af2d70a717d1795adf82', 'caa6f235f75d6e73972f9f333', 'c06b88ee0fed3c47b35209ae9', 'ced4c53c9799e44c5419b8a05', 'c10d8018d4529e84300b28045', 'c36dd945e948b810d607970ad', 'c2a2e1d39f822df5a902e8a10', 'c5390d4b2080e3a9037840655', 'c74d59450d1174cb3d1c76501', 'cc60806197b2a10564fed00d7', 'c8fd380f2676e0d55b942b79c', 'c551375c63cb5af75d96e6c37', 'c58236cad3bcc3e7b31b93624', 'c43eb0d0ad9222bf1d0c2fb31', 'c16cde34da49e1a286badb515', 'ce269037cf8c579875dfe5f34', 'cd913c20b54f0676c8a70f4f9', 'c4128a9cd71851a749667b9f3', 'cdd4bf768abfcab29f5da566a', 'c0dc6f76c6b7bfd7149721018', 'c55c182c67827ed82d5ed71cd', 'ceee70178cfb322bb610bd41d', 'c91f5555273708484f2067099', 'c525b30abf3d99de7c9f6b987', 'cd6f30102e81e20c36fbe896c', 'ca42aa4594f057dd599a52115', 'c36b3fc29a98688bbe71efe4e', 'c786bd7a99abbf161f5ddb55b', 'ca5b24609e01cf8eb2fd24cdb', 'c125fe707690f17993d6145db', 'c762fe8e4836ac3eb5c5c4d52', 'c10b500b1b4de76768f4a7ad1', 'c95d47e66426aff698d7784d9', 'cc5a220d9d02d57fb7b441980', 'c2112962f454d6f10e292eba4', 'c8e9020001d4bf257bf6d3ada', 'c696574f9c1f381542a4ad453', 'cfdabf8b04aedd0c50fcf63fa', 'cb68e85ed8a9733aec1d2b447', 'c392e889f9f9721738c199c94', 'c76d406f5d08f776930c3db8c', 'c7c3b5766f6a0c46c52ce5922', 'ca290b5c0d3bcb4818e8c1c38', 'c3641a0dac0346664531d4020', 'c615bae8cfa91f7e3cd2ec86f', 'c5f5c77b71d0bd8e73a70ae92', 'cad06f3fd988aca218e08a61c', 'cf94e2bf9bed791d41635a288', 'ceaf9987020d7adce98338ff9', 'ca8851f6a271488b18389c84a', 'cdb3b48ff85317492d473003b', 'c6fa3555156684157383930a2', 'c01009bcb98c158c2140916b2', 'c3199e95cdec9aa2b54736bba', 'c8b368de652d6305294a34dd7', 'c91a81dd6cafc15a57e69f31f', 'c4566a23c53081a6eedfa03f7', 'c57962a6af74170b4411bebd7', 'cbd0374588a329b06f60ae8db', 'cb7ede03e55489344d6d47ee6', 'cc6091b2c77f3aad2123e17f5', 'c936058e15e5ff2a399f849cb', 'cd8babeb5a703f92132436cff', 'c070466b3313a4add9cf8830e', 'cc98da0e25fed465c9b2b9bd0', 'caa3186eee8cedf122e010a67', 'cf01657eb14612fede8a9e8d9', 'c1c7467d8943051689e5c6a75', 'c84e5447c3e348df390af774f', 'c8ac486eb7f7809abfbfe72d4', 'cab07d40269d570160b4d137e', 'c504633f98a4a853540a8590d', 'c56ba8e4f6f96f7f2a0dc9fee', 'c7ef86ff42b1cec7ef89cb371', 'c3fe9560ef587cc53621ae586', 'c135b4830513e83202072ba8f', 'cb1bf2924b769aee985d1a60c', 'c1f3c32be9079593d71899c9e', 'ce5fc7d681113ecfbdeaed972', 'cd308e756b2a296499f214fdd'];
    EXECUTE 'UPDATE "TimeLog" SET manual = true, "addedById" = $1, note = $2 WHERE id = ANY($3)'
      USING admin_id, 'Imported from ESP Time sheet – task-wise summary (Oct-26 & Nov-26)', log_ids;
  END IF;

  INSERT INTO "Activity" (id, action, message, "actorId", "taskId", "createdAt") VALUES
    ('c2d8a857f961e3cf8fa968c24', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p0_name || ' (assigned 1 Oct 2026, 19:26, 6h 21m in 1 time entry, completed 2 Oct 2026, 01:52)', admin_id, 'c24ce0cd254dc556444e8b391', '2026-10-01 20:52:00'),
    ('caceb9aef749324e32ae69634', 'task.recorded', admin_name || ' recorded past work "Bank statement conversion" for ' || p0_name || ' (assigned 2 Oct 2026, 01:59, 2h 54m in 1 time entry, completed 2 Oct 2026, 04:58)', admin_id, 'c4814d1993be66ae7548c23d5', '2026-10-01 23:58:00'),
    ('c877fa31b85bfe1ccdd78c86c', 'task.recorded', admin_name || ' recorded past work "Transactions categorisation / category merging" for ' || p1_name || ' (assigned 1 Oct 2026, 19:44, 4h 45m in 2 time entries, completed 2 Oct 2026, 00:48)', admin_id, 'cfa875a5bb1c79de596822c82', '2026-10-01 19:48:00'),
    ('ccb61848d314335e3e9e683ca', 'task.recorded', admin_name || ' recorded past work "Missing transaction identification" for ' || p0_name || ' (assigned 2 Oct 2026, 18:48, 8h 45m in 2 time entries, completed 3 Oct 2026, 03:59)', admin_id, 'c9b4a86fa7dce559e0d582cc6', '2026-10-02 22:59:00'),
    ('c9f4d993968bd56068c07bdb5', 'task.recorded', admin_name || ' recorded past work "Multiple rounds of revisions" for ' || p1_name || ' (assigned 2 Oct 2026, 19:46, 3h 39m in 1 time entry, completed 2 Oct 2026, 23:30)', admin_id, 'c4615f46fae49616e79afff72', '2026-10-02 18:30:00'),
    ('c85e5e76bc6d46f4ef688b99a', 'task.recorded', admin_name || ' recorded past work "Transactions categorisation / category merging" for ' || p1_name || ' (assigned 2 Oct 2026, 23:38, 1h 36m in 1 time entry, completed 3 Oct 2026, 01:19)', admin_id, 'cdaeb976ad19746c3a6ee481d', '2026-10-02 20:19:00'),
    ('cbac710ad3557a0ffac5c632a', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p0_name || ' (assigned 3 Oct 2026, 19:35, 2h 36m in 1 time entry, completed 3 Oct 2026, 22:16)', admin_id, 'cdb2ab26f2234f2ea717619e6', '2026-10-03 17:16:00'),
    ('c2683c880bd3f79087c22f767', 'task.recorded', admin_name || ' recorded past work "Financial statement preparation & balancing" for ' || p0_name || ' (assigned 3 Oct 2026, 22:35, 2h 54m in 1 time entry, completed 4 Oct 2026, 01:34)', admin_id, 'c78618860a551e12ea15d5aee', '2026-10-03 20:34:00'),
    ('c60ba86f24bf4e756aef43c7d', 'task.recorded', admin_name || ' recorded past work "Transactions categorisation / category merging" for ' || p1_name || ' (assigned 3 Oct 2026, 20:08, 1h 45m in 1 time entry, completed 3 Oct 2026, 21:58)', admin_id, 'ca7f0a0e5419e9475ab7f2a27', '2026-10-03 16:58:00'),
    ('caf27686190de4fe69c0c66ee', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p1_name || ' (assigned 3 Oct 2026, 22:07, 2h 30m in 1 time entry, completed 4 Oct 2026, 00:42)', admin_id, 'c4d8b8955299d6dd8aeb24e98', '2026-10-03 19:42:00'),
    ('c64cc5a029257761ae598d9ad', 'task.recorded', admin_name || ' recorded past work "Transactions categorisation / category merging" for ' || p2_name || ' (assigned 3 Oct 2026, 19:45, 4h 0m in 1 time entry, completed 3 Oct 2026, 23:50)', admin_id, 'c3db622ac1eda906e31d3a65f', '2026-10-03 18:50:00'),
    ('c53a8141cfdb9cb30a3069b0e', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p2_name || ' (assigned 4 Oct 2026, 00:13, 4h 15m in 1 time entry, completed 4 Oct 2026, 04:33)', admin_id, 'c5ac45f1968a695396b321517', '2026-10-03 23:33:00'),
    ('cdbfe795bb7054ead916a30e6', 'task.recorded', admin_name || ' recorded past work "Transactions categorisation / category merging" for ' || p0_name || ' (assigned 4 Oct 2026, 19:37, 3h 3m in 1 time entry, completed 4 Oct 2026, 22:45)', admin_id, 'c73b6c66d53c54c3025009dec', '2026-10-04 17:45:00'),
    ('c01d57ffa4437e400f49e6507', 'task.recorded', admin_name || ' recorded past work "Multiple rounds of revisions" for ' || p0_name || ' (assigned 4 Oct 2026, 22:58, 3h 12m in 1 time entry, completed 5 Oct 2026, 02:15)', admin_id, 'c0dca7622103d5fa03bff2d78', '2026-10-04 21:15:00'),
    ('c999c01c9d55e74a292c18cc4', 'task.recorded', admin_name || ' recorded past work "Opening / closing balance reconciliation" for ' || p1_name || ' (assigned 4 Oct 2026, 19:33, 3h 45m in 1 time entry, completed 4 Oct 2026, 23:23)', admin_id, 'c2d28abd5c22ee64b192df412', '2026-10-04 18:23:00'),
    ('cfdd378efb095b0d41bd2f781', 'task.recorded', admin_name || ' recorded past work "Opening / closing balance reconciliation" for ' || p0_name || ' (assigned 5 Oct 2026, 19:33, 5h 6m in 1 time entry, completed 6 Oct 2026, 00:44)', admin_id, 'cf1034b0fdad4380b9bd3255c', '2026-10-05 19:44:00'),
    ('c4de0e6895fd333d9cf188480', 'task.recorded', admin_name || ' recorded past work "Financial statement preparation & balancing" for ' || p0_name || ' (assigned 6 Oct 2026, 00:56, 3h 24m in 1 time entry, completed 6 Oct 2026, 04:25)', admin_id, 'cf16c61809fcf55dfd8375bbd', '2026-10-05 23:25:00'),
    ('cf716b12a3febc20e6cb91c84', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p1_name || ' (assigned 5 Oct 2026, 20:24, 2h 39m in 1 time entry, completed 5 Oct 2026, 23:08)', admin_id, 'cae1bc7cc85b7a77bad8e78b8', '2026-10-05 18:08:00'),
    ('cb2f3dbfa377f9ae65f5a2689', 'task.recorded', admin_name || ' recorded past work "Opening / closing balance reconciliation" for ' || p1_name || ' (assigned 5 Oct 2026, 23:15, 2h 36m in 1 time entry, completed 6 Oct 2026, 01:56)', admin_id, 'c316d7a41b3772dae631cf9b3', '2026-10-05 20:56:00'),
    ('c75fca2d8e6cf8a6cecf4c3c4', 'task.recorded', admin_name || ' recorded past work "Transactions categorisation / category merging" for ' || p2_name || ' (assigned 5 Oct 2026, 20:22, 4h 15m in 2 time entries, completed 6 Oct 2026, 01:03)', admin_id, 'c8b2ef7383afe8182d40c70ca', '2026-10-05 20:03:00'),
    ('cd3db12ff9e7fb586b00951bb', 'task.recorded', admin_name || ' recorded past work "Opening / closing balance reconciliation" for ' || p0_name || ' (assigned 6 Oct 2026, 19:23, 5h 57m in 1 time entry, completed 7 Oct 2026, 01:25)', admin_id, 'c1ccceee0931ae69a1e314a49', '2026-10-06 20:25:00'),
    ('c11ef03de4cf0e568cc2c4138', 'task.recorded', admin_name || ' recorded past work "Client-requested changes & discussions" for ' || p0_name || ' (assigned 7 Oct 2026, 01:35, 2h 18m in 1 time entry, completed 7 Oct 2026, 03:58)', admin_id, 'ce8c2e282338ba07ce30ce3ec', '2026-10-06 22:58:00'),
    ('c568bc816fa238a83ea3381ea', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p1_name || ' (assigned 6 Oct 2026, 19:35, 2h 51m in 1 time entry, completed 6 Oct 2026, 22:31)', admin_id, 'c52f01912546a2f3634ff787a', '2026-10-06 17:31:00'),
    ('ca0984fce7f75ac6d1df3fac8', 'task.recorded', admin_name || ' recorded past work "Client-requested changes & discussions" for ' || p1_name || ' (assigned 6 Oct 2026, 22:38, 1h 54m in 1 time entry, completed 7 Oct 2026, 00:37)', admin_id, 'c631afeb235c87e7a033aa690', '2026-10-06 19:37:00'),
    ('c09304516a3f32cba55215e4d', 'task.recorded', admin_name || ' recorded past work "Transactions categorisation / category merging" for ' || p0_name || ' (assigned 7 Oct 2026, 19:32, 7h 30m in 2 time entries, completed 8 Oct 2026, 03:28)', admin_id, 'c903c1d68abd6f229129c67e3', '2026-10-07 22:28:00'),
    ('ce5e120216cb3d2dec5838fa2', 'task.recorded', admin_name || ' recorded past work "Multiple rounds of revisions" for ' || p1_name || ' (assigned 7 Oct 2026, 20:18, 3h 39m in 1 time entry, completed 8 Oct 2026, 00:02)', admin_id, 'cd60a20dfd47ba9fef680720f', '2026-10-07 19:02:00'),
    ('c61d823faebd7a6d6f265abd8', 'task.recorded', admin_name || ' recorded past work "Transactions categorisation / category merging" for ' || p1_name || ' (assigned 8 Oct 2026, 00:24, 1h 36m in 1 time entry, completed 8 Oct 2026, 02:05)', admin_id, 'c3f13e7386c70f27bbbfb98a6', '2026-10-07 21:05:00'),
    ('c5ab67abb09f8821f42f9f996', 'task.recorded', admin_name || ' recorded past work "Bank statement conversion" for ' || p2_name || ' (assigned 7 Oct 2026, 19:51, 5h 15m in 2 time entries, completed 8 Oct 2026, 01:24)', admin_id, 'cb1736cb3e2e132ebfc826162', '2026-10-07 20:24:00'),
    ('cd9d9de2458c3730ea51ff926', 'task.recorded', admin_name || ' recorded past work "Multiple rounds of revisions" for ' || p0_name || ' (assigned 8 Oct 2026, 19:19, 5h 57m in 1 time entry, completed 9 Oct 2026, 01:21)', admin_id, 'cef13d6ff08978c3a0c00f35c', '2026-10-08 20:21:00'),
    ('c63adb3613e685d557c719fce', 'task.recorded', admin_name || ' recorded past work "Client-requested changes & discussions" for ' || p0_name || ' (assigned 9 Oct 2026, 01:37, 2h 48m in 1 time entry, completed 9 Oct 2026, 04:30)', admin_id, 'c160a201f457a437d94c683fe', '2026-10-08 23:30:00'),
    ('cb7fcfd0e67d2964a1bf740df', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p1_name || ' (assigned 8 Oct 2026, 20:14, 2h 6m in 1 time entry, completed 8 Oct 2026, 22:25)', admin_id, 'cbb66ef5d3cdc79caab80acf4', '2026-10-08 17:25:00'),
    ('ca9abbe05e4e19702920cbe43', 'task.recorded', admin_name || ' recorded past work "Transactions categorisation / category merging" for ' || p1_name || ' (assigned 8 Oct 2026, 22:40, 2h 39m in 1 time entry, completed 9 Oct 2026, 01:24)', admin_id, 'cf40a5753ae2c084c6afd451b', '2026-10-08 20:24:00'),
    ('c69bf06cd7f6eaab1eb30bdce', 'task.recorded', admin_name || ' recorded past work "Transactions categorisation / category merging" for ' || p2_name || ' (assigned 8 Oct 2026, 20:27, 2h 45m in 1 time entry, completed 8 Oct 2026, 23:17)', admin_id, 'cb29dd5ab3cc8006786e90de4', '2026-10-08 18:17:00'),
    ('cf29e6451cb4f4cd03ec4b44b', 'task.recorded', admin_name || ' recorded past work "Missing transaction identification" for ' || p2_name || ' (assigned 8 Oct 2026, 23:28, 1h 45m in 1 time entry, completed 9 Oct 2026, 01:18)', admin_id, 'c5a888c392d5ea81aa84763d0', '2026-10-08 20:18:00'),
    ('c022b1090d573eb7b65fd9828', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p0_name || ' (assigned 9 Oct 2026, 19:21, 9h 45m in 2 time entries, completed 10 Oct 2026, 05:28)', admin_id, 'c1423a3677d44ee789135a4b7', '2026-10-10 00:28:00'),
    ('cee670ba8efae627c2249c64b', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p1_name || ' (assigned 9 Oct 2026, 20:10, 3h 18m in 1 time entry, completed 9 Oct 2026, 23:33)', admin_id, 'c8a85e9449cf9b5e19f142f1b', '2026-10-09 18:33:00'),
    ('cba590c36ec4aa29d552e1f20', 'task.recorded', admin_name || ' recorded past work "Financial statement preparation & balancing" for ' || p1_name || ' (assigned 9 Oct 2026, 23:42, 1h 27m in 1 time entry, completed 10 Oct 2026, 01:14)', admin_id, 'c37fade3032324a2461912c42', '2026-10-09 20:14:00'),
    ('cc333fbaf85ec0089ed0a6696', 'task.recorded', admin_name || ' recorded past work "Transactions categorisation / category merging" for ' || p2_name || ' (assigned 9 Oct 2026, 19:41, 4h 30m in 2 time entries, completed 10 Oct 2026, 00:32)', admin_id, 'ced442943d33e5a136ee31f11', '2026-10-09 19:32:00'),
    ('ca9e188d5cbb6c60b7c0dfb59', 'task.recorded', admin_name || ' recorded past work "Transactions categorisation / category merging" for ' || p0_name || ' (assigned 10 Oct 2026, 19:43, 3h 3m in 1 time entry, completed 10 Oct 2026, 22:51)', admin_id, 'cb26f0e1b2e0668415dd571d1', '2026-10-10 17:51:00'),
    ('c16acdd7ed7acb78ce73d2024', 'task.recorded', admin_name || ' recorded past work "Client-requested changes & discussions" for ' || p0_name || ' (assigned 10 Oct 2026, 23:09, 2h 42m in 1 time entry, completed 11 Oct 2026, 01:56)', admin_id, 'c73cf111fbe08b18f9b849ddc', '2026-10-10 20:56:00'),
    ('c5bf5bdaf8d6b7aac003ad370', 'task.recorded', admin_name || ' recorded past work "Opening / closing balance reconciliation" for ' || p1_name || ' (assigned 10 Oct 2026, 19:33, 2h 54m in 1 time entry, completed 10 Oct 2026, 22:32)', admin_id, 'c727d05aeafb61207d855b064', '2026-10-10 17:32:00'),
    ('cfb35fe37fd9fad40d9b605b5', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p1_name || ' (assigned 10 Oct 2026, 22:38, 1h 21m in 1 time entry, completed 11 Oct 2026, 00:04)', admin_id, 'c017929ee32fb5586045ef40e', '2026-10-10 19:04:00'),
    ('cda2a1a82b3423aef0285d689', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p0_name || ' (assigned 11 Oct 2026, 19:28, 3h 3m in 1 time entry, completed 11 Oct 2026, 22:36)', admin_id, 'ce32a269b337dc3abad0a63b4', '2026-10-11 17:36:00'),
    ('c3d061fe482fe0c75cf835fcf', 'task.recorded', admin_name || ' recorded past work "Financial statement preparation & balancing" for ' || p0_name || ' (assigned 11 Oct 2026, 22:58, 2h 42m in 1 time entry, completed 12 Oct 2026, 01:45)', admin_id, 'c8ca403ffac0673ba2cb46d62', '2026-10-11 20:45:00'),
    ('c7c41bd4a398c7e857a8d6f48', 'task.recorded', admin_name || ' recorded past work "Bank statement conversion" for ' || p1_name || ' (assigned 11 Oct 2026, 20:24, 2h 6m in 1 time entry, completed 11 Oct 2026, 22:35)', admin_id, 'cf231fa470440ee17148584d4', '2026-10-11 17:35:00'),
    ('c990f7bf4a313f6c324f90b7e', 'task.recorded', admin_name || ' recorded past work "Financial statement preparation & balancing" for ' || p1_name || ' (assigned 11 Oct 2026, 22:54, 2h 9m in 1 time entry, completed 12 Oct 2026, 01:08)', admin_id, 'cd4a859c9cffa06c0a5dc560a', '2026-10-11 20:08:00'),
    ('c5118ba7b15d88394b3956a2b', 'task.recorded', admin_name || ' recorded past work "Opening / closing balance reconciliation" for ' || p0_name || ' (assigned 12 Oct 2026, 18:43, 4h 51m in 1 time entry, completed 12 Oct 2026, 23:39)', admin_id, 'ccd7acdceacb4b10d7e248499', '2026-10-12 18:39:00'),
    ('c9b511e9facb05271b95ca3d4', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p0_name || ' (assigned 12 Oct 2026, 23:51, 3h 39m in 1 time entry, completed 13 Oct 2026, 03:35)', admin_id, 'ceae16a763bce8e2c736b9ac2', '2026-10-12 22:35:00'),
    ('cc7e518f61e2ac74f21b0b372', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p1_name || ' (assigned 12 Oct 2026, 20:04, 2h 27m in 1 time entry, completed 12 Oct 2026, 22:36)', admin_id, 'cd46703a039ba0bf724cfe67a', '2026-10-12 17:36:00'),
    ('c7c4b2f4de1e05ea6912a684a', 'task.recorded', admin_name || ' recorded past work "Transactions categorisation / category merging" for ' || p1_name || ' (assigned 12 Oct 2026, 22:59, 2h 48m in 1 time entry, completed 13 Oct 2026, 01:52)', admin_id, 'c1ff67543306e6a0fdb4d1c76', '2026-10-12 20:52:00'),
    ('c1c20c9ea79438bfabf691ac2', 'task.recorded', admin_name || ' recorded past work "Bank statement conversion" for ' || p2_name || ' (assigned 12 Oct 2026, 19:39, 2h 15m in 1 time entry, completed 12 Oct 2026, 21:59)', admin_id, 'cf0408a97fe4a9ca75e4ab4f7', '2026-10-12 16:59:00'),
    ('cfb4dfd7d71935fa2a773f5ea', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p0_name || ' (assigned 13 Oct 2026, 18:49, 5h 27m in 1 time entry, completed 14 Oct 2026, 00:21)', admin_id, 'c7f1ecbc1dc86cd53590efaf8', '2026-10-13 19:21:00'),
    ('cb15bbce30ec032ec4f837c50', 'task.recorded', admin_name || ' recorded past work "Multiple rounds of revisions" for ' || p0_name || ' (assigned 14 Oct 2026, 00:40, 4h 18m in 1 time entry, completed 14 Oct 2026, 05:03)', admin_id, 'c74a9099711c054d7df693b90', '2026-10-14 00:03:00'),
    ('c8b2857dda264323200caae81', 'task.recorded', admin_name || ' recorded past work "Client-requested changes & discussions" for ' || p1_name || ' (assigned 13 Oct 2026, 19:58, 2h 6m in 1 time entry, completed 13 Oct 2026, 22:09)', admin_id, 'cc375eb8ec5528e11a01f7aa7', '2026-10-13 17:09:00'),
    ('c662e302463efbae78b7ac423', 'task.recorded', admin_name || ' recorded past work "Opening / closing balance reconciliation" for ' || p1_name || ' (assigned 13 Oct 2026, 22:27, 2h 39m in 1 time entry, completed 14 Oct 2026, 01:11)', admin_id, 'cf33b9db219ff84fcacb3b2de', '2026-10-13 20:11:00'),
    ('c05b5308296859d17b1496cc7', 'task.recorded', admin_name || ' recorded past work "Transactions categorisation / category merging" for ' || p2_name || ' (assigned 13 Oct 2026, 19:49, 1h 30m in 1 time entry, completed 13 Oct 2026, 21:24)', admin_id, 'c421ed9e03efb42b77d741693', '2026-10-13 16:24:00'),
    ('cc03542b118aa6b480a88ced5', 'task.recorded', admin_name || ' recorded past work "Opening / closing balance reconciliation" for ' || p0_name || ' (assigned 14 Oct 2026, 19:11, 4h 51m in 1 time entry, completed 15 Oct 2026, 00:07)', admin_id, 'c951bab7a7c125417cdb78857', '2026-10-14 19:07:00'),
    ('c145e24ae75976a23e062f572', 'task.recorded', admin_name || ' recorded past work "Transactions categorisation / category merging" for ' || p0_name || ' (assigned 15 Oct 2026, 00:27, 3h 39m in 1 time entry, completed 15 Oct 2026, 04:11)', admin_id, 'c7161d2ae8a68e73ca7db7d21', '2026-10-14 23:11:00'),
    ('cbdb5471bbabcb901a38f407d', 'task.recorded', admin_name || ' recorded past work "Missing transaction identification" for ' || p1_name || ' (assigned 14 Oct 2026, 19:52, 3h 36m in 1 time entry, completed 14 Oct 2026, 23:33)', admin_id, 'cd7282552549c0058536b2581', '2026-10-14 18:33:00'),
    ('c712c26476b2cae4ed6197643', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p1_name || ' (assigned 14 Oct 2026, 23:56, 2h 39m in 1 time entry, completed 15 Oct 2026, 02:40)', admin_id, 'cc996db92a150f21bf2504865', '2026-10-14 21:40:00'),
    ('c172b97fe73bdab51df5a7d32', 'task.recorded', admin_name || ' recorded past work "Missing transaction identification" for ' || p2_name || ' (assigned 14 Oct 2026, 20:08, 6h 6m in 1 time entry, completed 15 Oct 2026, 02:19)', admin_id, 'cc73be9f68f8b8e811da822a7', '2026-10-14 21:19:00'),
    ('c250f7a2f75004175b43a93ee', 'task.recorded', admin_name || ' recorded past work "Transactions categorisation / category merging" for ' || p2_name || ' (assigned 15 Oct 2026, 02:31, 2h 9m in 1 time entry, completed 15 Oct 2026, 04:45)', admin_id, 'c17fed23bfa346accc30123ee', '2026-10-14 23:45:00'),
    ('ce314c06253c97bdcdbb8586a', 'task.recorded', admin_name || ' recorded past work "Transactions categorisation / category merging" for ' || p0_name || ' (assigned 15 Oct 2026, 19:15, 9h 45m in 2 time entries, completed 16 Oct 2026, 05:19)', admin_id, 'ce0af38631e2d7ae1cbcc1da0', '2026-10-16 00:19:00'),
    ('cd3a5dd870287408b1e6cc2d2', 'task.recorded', admin_name || ' recorded past work "Opening / closing balance reconciliation" for ' || p1_name || ' (assigned 15 Oct 2026, 19:28, 3h 33m in 1 time entry, completed 15 Oct 2026, 23:06)', admin_id, 'c9ad35990de7526e6a67c8a07', '2026-10-15 18:06:00'),
    ('c9b544905e46a047eed248411', 'task.recorded', admin_name || ' recorded past work "Missing transaction identification" for ' || p1_name || ' (assigned 15 Oct 2026, 23:27, 2h 42m in 1 time entry, completed 16 Oct 2026, 02:14)', admin_id, 'c3c994550d7f5e107ad7a0631', '2026-10-15 21:14:00'),
    ('c6adbb0e9e708621b8148f94e', 'task.recorded', admin_name || ' recorded past work "Client-requested changes & discussions" for ' || p0_name || ' (assigned 16 Oct 2026, 19:09, 6h 48m in 1 time entry, completed 17 Oct 2026, 02:02)', admin_id, 'cd0246fc0e576b265f85e06aa', '2026-10-16 21:02:00'),
    ('c288795186d3c4d2150dca22e', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p0_name || ' (assigned 17 Oct 2026, 02:13, 2h 27m in 1 time entry, completed 17 Oct 2026, 04:45)', admin_id, 'cd2a87210a276f7dcaf01d82b', '2026-10-16 23:45:00'),
    ('cbf77ac0c50fdaf7e8f3e60ff', 'task.recorded', admin_name || ' recorded past work "Multiple rounds of revisions" for ' || p1_name || ' (assigned 16 Oct 2026, 19:34, 3h 30m in 1 time entry, completed 16 Oct 2026, 23:09)', admin_id, 'c3c309a029a728b24180c014a', '2026-10-16 18:09:00'),
    ('cd80815bab356b2d854e753b7', 'task.recorded', admin_name || ' recorded past work "Financial statement preparation & balancing" for ' || p1_name || ' (assigned 16 Oct 2026, 23:21, 2h 15m in 1 time entry, completed 17 Oct 2026, 01:41)', admin_id, 'cc7c4a2bcd6cdcba41e91f2bc', '2026-10-16 20:41:00'),
    ('c0353142d3f621efabb252abf', 'task.recorded', admin_name || ' recorded past work "Opening / closing balance reconciliation" for ' || p0_name || ' (assigned 17 Oct 2026, 19:17, 3h 21m in 1 time entry, completed 17 Oct 2026, 22:43)', admin_id, 'cd2b056a3c874d0058ca898e4', '2026-10-17 17:43:00'),
    ('c3b5def84e5fa2cbfe22e1fd5', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p0_name || ' (assigned 17 Oct 2026, 22:57, 2h 54m in 1 time entry, completed 18 Oct 2026, 01:56)', admin_id, 'cd05a25b83b3bcb14e71078ce', '2026-10-17 20:56:00'),
    ('cba6d80fa49b5a3bcc1bb3dc5', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p1_name || ' (assigned 17 Oct 2026, 19:41, 2h 12m in 1 time entry, completed 17 Oct 2026, 21:58)', admin_id, 'c0b89d88109ae94b653a9fc28', '2026-10-17 16:58:00'),
    ('cf158d2d4725e79363726ab34', 'task.recorded', admin_name || ' recorded past work "Financial statement preparation & balancing" for ' || p1_name || ' (assigned 17 Oct 2026, 22:15, 1h 33m in 1 time entry, completed 17 Oct 2026, 23:53)', admin_id, 'c0ae5366797e12948a096f2d6', '2026-10-17 18:53:00'),
    ('ce24d6dd4c652c2a73add6261', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p0_name || ' (assigned 18 Oct 2026, 18:47, 3h 12m in 1 time entry, completed 18 Oct 2026, 22:04)', admin_id, 'c8f5dd31c557d29d55f0c5ec7', '2026-10-18 17:04:00'),
    ('cca6b0e8c849c6467a55859e8', 'task.recorded', admin_name || ' recorded past work "Client-requested changes & discussions" for ' || p0_name || ' (assigned 18 Oct 2026, 22:22, 2h 33m in 1 time entry, completed 19 Oct 2026, 01:00)', admin_id, 'c95e7efa70512a41d5757f03a', '2026-10-18 20:00:00'),
    ('ce5796055e59773ccb0be13e1', 'task.recorded', admin_name || ' recorded past work "Client-requested changes & discussions" for ' || p1_name || ' (assigned 18 Oct 2026, 20:19, 2h 6m in 1 time entry, completed 18 Oct 2026, 22:30)', admin_id, 'ccf49d06dda3d1cebfa241b39', '2026-10-18 17:30:00'),
    ('c7a50b60da4d57a6c04cc1523', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p1_name || ' (assigned 18 Oct 2026, 22:45, 2h 9m in 1 time entry, completed 19 Oct 2026, 00:59)', admin_id, 'c42f1674be5515fd1b705f14c', '2026-10-18 19:59:00'),
    ('c5727f248fc5589f377e7b465', 'task.recorded', admin_name || ' recorded past work "Missing transaction identification" for ' || p0_name || ' (assigned 19 Oct 2026, 19:48, 6h 27m in 1 time entry, completed 20 Oct 2026, 02:20)', admin_id, 'c15c8cec43916eec73becba2d', '2026-10-19 21:20:00'),
    ('c9e3b12ed204860c96508514c', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p0_name || ' (assigned 20 Oct 2026, 02:31, 2h 48m in 1 time entry, completed 20 Oct 2026, 05:24)', admin_id, 'c311f7f6b55d28fe42adc6de2', '2026-10-20 00:24:00'),
    ('cc1a350b592cc9634263dcd68', 'task.recorded', admin_name || ' recorded past work "Client-requested changes & discussions" for ' || p1_name || ' (assigned 19 Oct 2026, 19:20, 5h 45m in 2 time entries, completed 20 Oct 2026, 01:31)', admin_id, 'c4385cbea5aaf3a05a97ad9e9', '2026-10-19 20:31:00'),
    ('c796badf91ca7b07930038813', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p0_name || ' (assigned 20 Oct 2026, 19:08, 4h 30m in 1 time entry, completed 20 Oct 2026, 23:43)', admin_id, 'cba97b9c9786b1deb228da583', '2026-10-20 18:43:00'),
    ('c86409f6bb9a515da440357fa', 'task.recorded', admin_name || ' recorded past work "Multiple rounds of revisions" for ' || p0_name || ' (assigned 20 Oct 2026, 23:50, 4h 45m in 1 time entry, completed 21 Oct 2026, 04:40)', admin_id, 'c56c93e3ff5174d6cb4b2a679', '2026-10-20 23:40:00'),
    ('ca50762f36dd220d48710f85d', 'task.recorded', admin_name || ' recorded past work "Client-requested changes & discussions" for ' || p1_name || ' (assigned 20 Oct 2026, 20:06, 2h 15m in 1 time entry, completed 20 Oct 2026, 22:26)', admin_id, 'c9ba6a4c588cc317612fb9e08', '2026-10-20 17:26:00'),
    ('cbf76446b16c37d320e397bbb', 'task.recorded', admin_name || ' recorded past work "Transactions categorisation / category merging" for ' || p1_name || ' (assigned 20 Oct 2026, 22:45, 2h 30m in 1 time entry, completed 21 Oct 2026, 01:20)', admin_id, 'cc08eb9459cb5c29bc3552471', '2026-10-20 20:20:00'),
    ('c15271654dc61ad61586a87e0', 'task.recorded', admin_name || ' recorded past work "Financial statement preparation & balancing" for ' || p0_name || ' (assigned 21 Oct 2026, 18:52, 4h 30m in 1 time entry, completed 21 Oct 2026, 23:27)', admin_id, 'ce2027ab3aa1ad45a2950c39b', '2026-10-21 18:27:00'),
    ('cc44391c4398b4608c94cb4b2', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p0_name || ' (assigned 21 Oct 2026, 23:36, 4h 45m in 1 time entry, completed 22 Oct 2026, 04:26)', admin_id, 'c4b289a7137ef3444fe3151b0', '2026-10-21 23:26:00'),
    ('cdbaf78f2c93b63e077ce99a4', 'task.recorded', admin_name || ' recorded past work "Financial statement preparation & balancing" for ' || p1_name || ' (assigned 21 Oct 2026, 19:52, 2h 36m in 1 time entry, completed 21 Oct 2026, 22:33)', admin_id, 'c31dfbeb88bbdd5380a873920', '2026-10-21 17:33:00'),
    ('c963a32a9b3740efa34fba434', 'task.recorded', admin_name || ' recorded past work "Missing transaction identification" for ' || p1_name || ' (assigned 21 Oct 2026, 22:43, 3h 9m in 1 time entry, completed 22 Oct 2026, 01:57)', admin_id, 'ceeb8647863bf5ab6b5bb616f', '2026-10-21 20:57:00'),
    ('cdfbc862bef566a5a37152ce3', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p0_name || ' (assigned 22 Oct 2026, 19:24, 5h 45m in 1 time entry, completed 23 Oct 2026, 01:14)', admin_id, 'c9bd1072011401bcb3e4bc26c', '2026-10-22 20:14:00'),
    ('c35a94cebd22eedaf7624e1f8', 'task.recorded', admin_name || ' recorded past work "Multiple rounds of revisions" for ' || p0_name || ' (assigned 23 Oct 2026, 01:26, 3h 0m in 1 time entry, completed 23 Oct 2026, 04:31)', admin_id, 'cade47d6e4a5243e881a0f77d', '2026-10-22 23:31:00'),
    ('c2f94a3e50e444644250828e0', 'task.recorded', admin_name || ' recorded past work "Transactions categorisation / category merging" for ' || p1_name || ' (assigned 22 Oct 2026, 20:16, 3h 9m in 1 time entry, completed 22 Oct 2026, 23:30)', admin_id, 'c842b5e3229c6e4de406304a5', '2026-10-22 18:30:00'),
    ('cebc02f889ce2a7c598ec5f4f', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p1_name || ' (assigned 22 Oct 2026, 23:51, 3h 6m in 1 time entry, completed 23 Oct 2026, 03:02)', admin_id, 'cf66493411afb87af74c15b61', '2026-10-22 22:02:00'),
    ('cd24d68d4961b54e06aeccde4', 'task.recorded', admin_name || ' recorded past work "Missing transaction identification" for ' || p0_name || ' (assigned 23 Oct 2026, 19:53, 4h 15m in 1 time entry, completed 24 Oct 2026, 00:13)', admin_id, 'c894e354fa891443d6f5c705f', '2026-10-23 19:13:00'),
    ('ca470008afc7fbd3420094f4f', 'task.recorded', admin_name || ' recorded past work "Financial statement preparation & balancing" for ' || p0_name || ' (assigned 24 Oct 2026, 00:25, 4h 15m in 1 time entry, completed 24 Oct 2026, 04:45)', admin_id, 'ccce5205e06e88942ef5954ba', '2026-10-23 23:45:00'),
    ('c7d5270895b97e6768bd762ad', 'task.recorded', admin_name || ' recorded past work "Financial statement preparation & balancing" for ' || p1_name || ' (assigned 23 Oct 2026, 19:23, 2h 54m in 1 time entry, completed 23 Oct 2026, 22:22)', admin_id, 'cb5df1cd36177b96aff7d9594', '2026-10-23 17:22:00'),
    ('c8cbc185f5484b87a556d455a', 'task.recorded', admin_name || ' recorded past work "Transactions categorisation / category merging" for ' || p1_name || ' (assigned 23 Oct 2026, 22:45, 3h 21m in 1 time entry, completed 24 Oct 2026, 02:11)', admin_id, 'c2f8157fc7e7c8929470d5dc6', '2026-10-23 21:11:00'),
    ('c3809d429dbcdc08e459e7b68', 'task.recorded', admin_name || ' recorded past work "Missing transaction identification" for ' || p2_name || ' (assigned 23 Oct 2026, 20:40, 2h 24m in 1 time entry, completed 23 Oct 2026, 23:09)', admin_id, 'cd3b751c87d47ba6339e8b19e', '2026-10-23 18:09:00'),
    ('c7e75e9c7fb70603b516cd70e', 'task.recorded', admin_name || ' recorded past work "Bank statement conversion" for ' || p2_name || ' (assigned 23 Oct 2026, 23:04, 4h 15m in 2 time entries, completed 24 Oct 2026, 04:15)', admin_id, 'c77934f42a2edcb7dd30c2112', '2026-10-23 23:15:00'),
    ('cf01c3aa3225e93effcda7de7', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p2_name || ' (assigned 24 Oct 2026, 02:55, 0h 30m in 1 time entry, completed 24 Oct 2026, 03:30)', admin_id, 'c139e073a7be91425ff97272e', '2026-10-23 22:30:00'),
    ('c1e64da9cdd683ef79d9f6bfb', 'task.recorded', admin_name || ' recorded past work "Transactions categorisation / category merging" for ' || p2_name || ' (assigned 24 Oct 2026, 04:10, 1h 6m in 1 time entry, completed 24 Oct 2026, 05:21)', admin_id, 'c120b05c4cc2ac6d6b8ed1678', '2026-10-24 00:21:00'),
    ('c44043b370d14f4f9321966bd', 'task.recorded', admin_name || ' recorded past work "Transactions categorisation / category merging" for ' || p0_name || ' (assigned 24 Oct 2026, 18:59, 6h 15m in 2 time entries, completed 25 Oct 2026, 01:38)', admin_id, 'ca13304f68b5e8af99c74e51d', '2026-10-24 20:38:00'),
    ('cdefc33e41b364fd2d3cc43c2', 'task.recorded', admin_name || ' recorded past work "Missing transaction identification" for ' || p1_name || ' (assigned 24 Oct 2026, 19:56, 1h 45m in 1 time entry, completed 24 Oct 2026, 21:46)', admin_id, 'ce20839a3d0da057b42fb8650', '2026-10-24 16:46:00'),
    ('c6f19887887cdfd7fc4bf6d61', 'task.recorded', admin_name || ' recorded past work "Financial statement preparation & balancing" for ' || p1_name || ' (assigned 24 Oct 2026, 22:03, 2h 0m in 1 time entry, completed 25 Oct 2026, 00:08)', admin_id, 'cc784461a3b4d8107a35b20ae', '2026-10-24 19:08:00'),
    ('c099b825922e069c17f362222', 'task.recorded', admin_name || ' recorded past work "Client-requested changes & discussions" for ' || p0_name || ' (assigned 25 Oct 2026, 19:08, 3h 51m in 1 time entry, completed 25 Oct 2026, 23:04)', admin_id, 'c90a6c1b13e9300cbe7b630ea', '2026-10-25 18:04:00'),
    ('c62f1791d1b3adfda2256322e', 'task.recorded', admin_name || ' recorded past work "Bank statement conversion" for ' || p0_name || ' (assigned 25 Oct 2026, 23:10, 1h 54m in 1 time entry, completed 26 Oct 2026, 01:09)', admin_id, 'c88ac6e26304b800a14fd9e6e', '2026-10-25 20:09:00'),
    ('c4f557db11d6c898bdcb67ad3', 'task.recorded', admin_name || ' recorded past work "Multiple rounds of revisions" for ' || p1_name || ' (assigned 25 Oct 2026, 19:31, 1h 45m in 1 time entry, completed 25 Oct 2026, 21:21)', admin_id, 'ca17082f7d7274036eab2566a', '2026-10-25 16:21:00'),
    ('cc472ccf65116403004aa2490', 'task.recorded', admin_name || ' recorded past work "Bank statement conversion" for ' || p1_name || ' (assigned 25 Oct 2026, 21:28, 2h 30m in 1 time entry, completed 26 Oct 2026, 00:03)', admin_id, 'cb20545ca4a820bbd670de6c5', '2026-10-25 19:03:00'),
    ('cc5fe8d3d9ebe8034cd0e1dcc', 'task.recorded', admin_name || ' recorded past work "Client-requested changes & discussions" for ' || p0_name || ' (assigned 26 Oct 2026, 18:44, 9h 15m in 2 time entries, completed 27 Oct 2026, 04:16)', admin_id, 'c20234e86eea5c5b0435f9cec', '2026-10-26 23:16:00'),
    ('cddf90118bf61b92dfebe0c7a', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p1_name || ' (assigned 26 Oct 2026, 20:15, 2h 33m in 1 time entry, completed 26 Oct 2026, 22:53)', admin_id, 'cafdbb437f0d41dd6cec2cef2', '2026-10-26 17:53:00'),
    ('c5b5eeb84012685ddad1c919b', 'task.recorded', admin_name || ' recorded past work "Missing transaction identification" for ' || p1_name || ' (assigned 26 Oct 2026, 23:15, 2h 12m in 1 time entry, completed 27 Oct 2026, 01:32)', admin_id, 'cdc9c30deefcecd09345cc7eb', '2026-10-26 20:32:00'),
    ('cb02bf89a4fbdc38b6d58b3dc', 'task.recorded', admin_name || ' recorded past work "Transactions categorisation / category merging" for ' || p0_name || ' (assigned 27 Oct 2026, 19:52, 5h 39m in 1 time entry, completed 28 Oct 2026, 01:36)', admin_id, 'c4f08e1421bf0d2e288941ee4', '2026-10-27 20:36:00'),
    ('ce55a6fc6f5ad54a28b31ed8e', 'task.recorded', admin_name || ' recorded past work "Opening / closing balance reconciliation" for ' || p0_name || ' (assigned 28 Oct 2026, 01:47, 3h 51m in 1 time entry, completed 28 Oct 2026, 05:43)', admin_id, 'c187619d76520ac038c50fce2', '2026-10-28 00:43:00'),
    ('c37cf636cd4ceab0148349fb9', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p1_name || ' (assigned 27 Oct 2026, 19:42, 4h 30m in 2 time entries, completed 28 Oct 2026, 00:33)', admin_id, 'c1767e22433e65ea842d79792', '2026-10-27 19:33:00'),
    ('ce8eeb674232429a8ac47e01c', 'task.recorded', admin_name || ' recorded past work "Financial statement preparation & balancing" for ' || p0_name || ' (assigned 28 Oct 2026, 19:33, 4h 6m in 1 time entry, completed 28 Oct 2026, 23:44)', admin_id, 'c45758740e705fa615fc37b3a', '2026-10-28 18:44:00'),
    ('c1eb4705ed6c2f51d2d309c3b', 'task.recorded', admin_name || ' recorded past work "Bank statement conversion" for ' || p0_name || ' (assigned 28 Oct 2026, 23:56, 4h 39m in 1 time entry, completed 29 Oct 2026, 04:40)', admin_id, 'cebfa60ee85b4893df07fcab4', '2026-10-28 23:40:00'),
    ('ca9d263c094fe4e813b1596ea', 'task.recorded', admin_name || ' recorded past work "Client-requested changes & discussions" for ' || p1_name || ' (assigned 28 Oct 2026, 19:45, 3h 6m in 1 time entry, completed 28 Oct 2026, 22:56)', admin_id, 'cc01a9b188e15101549fb91c7', '2026-10-28 17:56:00'),
    ('c411d19e6c692fc06ff5e8a96', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p1_name || ' (assigned 28 Oct 2026, 23:12, 2h 9m in 1 time entry, completed 29 Oct 2026, 01:26)', admin_id, 'cbb7c32bbedd4b3fad788f175', '2026-10-28 20:26:00'),
    ('ca0a6cdde0eec3f5d88089f58', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p0_name || ' (assigned 29 Oct 2026, 19:24, 3h 18m in 1 time entry, completed 29 Oct 2026, 22:47)', admin_id, 'c624610da4a9186a4295c3c1e', '2026-10-29 17:47:00'),
    ('cf1e529c08551eae679e79199', 'task.recorded', admin_name || ' recorded past work "Missing transaction identification" for ' || p0_name || ' (assigned 29 Oct 2026, 22:42, 2h 57m in 1 time entry, completed 30 Oct 2026, 01:44)', admin_id, 'ca1bd923f081b721ac05e4911', '2026-10-29 20:44:00'),
    ('cb63733f6faf2eebff37a2812', 'task.recorded', admin_name || ' recorded past work "Financial statement preparation & balancing" for ' || p0_name || ' (assigned 30 Oct 2026, 01:58, 2h 30m in 1 time entry, completed 30 Oct 2026, 04:33)', admin_id, 'cb7c62161b72e501bb37eae5f', '2026-10-29 23:33:00'),
    ('c4e82322e0622b12bd9e6b0e1', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p1_name || ' (assigned 29 Oct 2026, 20:00, 2h 12m in 1 time entry, completed 29 Oct 2026, 22:17)', admin_id, 'c6834769b24a3676ac70b33c1', '2026-10-29 17:17:00'),
    ('c919e8833d7aa5442fc3943d3', 'task.recorded', admin_name || ' recorded past work "Client-requested changes & discussions" for ' || p1_name || ' (assigned 29 Oct 2026, 22:25, 3h 3m in 1 time entry, completed 30 Oct 2026, 01:33)', admin_id, 'ccb6dcbbe638731e3572db163', '2026-10-29 20:33:00'),
    ('c21deb8f5ed214f4b9cfcc623', 'task.recorded', admin_name || ' recorded past work "Transactions categorisation / category merging" for ' || p0_name || ' (assigned 30 Oct 2026, 19:49, 0h 36m in 1 time entry, completed 30 Oct 2026, 20:30)', admin_id, 'c7e8cde634a372ebc6691ccf0', '2026-10-30 15:30:00'),
    ('c54bdf2024f849e18a469f7af', 'task.recorded', admin_name || ' recorded past work "Financial statement preparation & balancing" for ' || p0_name || ' (assigned 30 Oct 2026, 20:25, 1h 9m in 1 time entry, completed 30 Oct 2026, 21:39)', admin_id, 'c190d9a8d29d1e40af03ccff1', '2026-10-30 16:39:00'),
    ('caf47ada25b2a177d627ba0bf', 'task.recorded', admin_name || ' recorded past work "Multiple rounds of revisions" for ' || p0_name || ' (assigned 30 Oct 2026, 21:34, 3h 18m in 1 time entry, completed 31 Oct 2026, 00:57)', admin_id, 'cb51e3386ff4b7e8f3490ea8b', '2026-10-30 19:57:00'),
    ('c41e0d7475759ea7c2bde4dc7', 'task.recorded', admin_name || ' recorded past work "Opening / closing balance reconciliation" for ' || p0_name || ' (assigned 31 Oct 2026, 00:52, 1h 21m in 1 time entry, completed 31 Oct 2026, 02:18)', admin_id, 'c170f9cea599cb4e32698746a', '2026-10-30 21:18:00'),
    ('c1cc10378670aa3711140d8d1', 'task.recorded', admin_name || ' recorded past work "Bank statement conversion" for ' || p0_name || ' (assigned 31 Oct 2026, 02:41, 2h 21m in 1 time entry, completed 31 Oct 2026, 05:07)', admin_id, 'ca81da9850a050ffb8fc58425', '2026-10-31 00:07:00'),
    ('c2e650f662bd466796ac1713d', 'task.recorded', admin_name || ' recorded past work "Transactions categorisation / category merging" for ' || p1_name || ' (assigned 30 Oct 2026, 19:51, 1h 6m in 1 time entry, completed 30 Oct 2026, 21:02)', admin_id, 'c8f1c9933f39198100ed652ff', '2026-10-30 16:02:00'),
    ('c231092e08b726eebc5c60e11', 'task.recorded', admin_name || ' recorded past work "Opening / closing balance reconciliation" for ' || p1_name || ' (assigned 30 Oct 2026, 20:57, 2h 3m in 1 time entry, completed 30 Oct 2026, 23:05)', admin_id, 'c93f9ae23dd3dfceb9e8615e9', '2026-10-30 18:05:00'),
    ('c64e5dc38d341f6ba65c39db0', 'task.recorded', admin_name || ' recorded past work "Multiple rounds of revisions" for ' || p1_name || ' (assigned 30 Oct 2026, 23:23, 0h 57m in 1 time entry, completed 31 Oct 2026, 00:25)', admin_id, 'c24854474f0f204c8715e6fd3', '2026-10-30 19:25:00'),
    ('cf951d6017178789acc937aef', 'task.recorded', admin_name || ' recorded past work "Missing transaction identification" for ' || p1_name || ' (assigned 31 Oct 2026, 00:20, 1h 9m in 1 time entry, completed 31 Oct 2026, 01:34)', admin_id, 'c8b3db930835ff3905dbc3cc9', '2026-10-30 20:34:00'),
    ('c835de8dd1abd8d2bf39426ec', 'task.recorded', admin_name || ' recorded past work "Opening / closing balance reconciliation" for ' || p0_name || ' (assigned 31 Oct 2026, 19:47, 0h 57m in 1 time entry, completed 31 Oct 2026, 20:49)', admin_id, 'c4bfcd8e05760172984ac546b', '2026-10-31 15:49:00'),
    ('c67eb62456706516cc517ff77', 'task.recorded', admin_name || ' recorded past work "Missing transaction identification" for ' || p0_name || ' (assigned 31 Oct 2026, 20:44, 2h 6m in 1 time entry, completed 31 Oct 2026, 22:55)', admin_id, 'cd4b0f467d14aa5c23bc17a49', '2026-10-31 17:55:00'),
    ('c5b8933606459cb43c79e28ee', 'task.recorded', admin_name || ' recorded past work "Bank statement conversion" for ' || p0_name || ' (assigned 31 Oct 2026, 22:50, 0h 42m in 1 time entry, completed 31 Oct 2026, 23:37)', admin_id, 'cc5b7f3f09569547fc424cffd', '2026-10-31 18:37:00'),
    ('c7b6c8bfd7b69200a506849c7', 'task.recorded', admin_name || ' recorded past work "Client-requested changes & discussions" for ' || p0_name || ' (assigned 31 Oct 2026, 23:58, 2h 30m in 1 time entry, completed 1 Nov 2026, 02:33)', admin_id, 'cea1f858766c35f4574aad24e', '2026-10-31 21:33:00'),
    ('cae3be5029893740856c3fffd', 'task.recorded', admin_name || ' recorded past work "Intercompany transaction reconciliation" for ' || p1_name || ' (assigned 31 Oct 2026, 19:47, 1h 3m in 1 time entry, completed 31 Oct 2026, 20:55)', admin_id, 'c9dd2528a87131a376c4fcbb8', '2026-10-31 15:55:00'),
    ('cc0934c912c2a4cbd4b4d3541', 'task.recorded', admin_name || ' recorded past work "Missing transaction identification" for ' || p1_name || ' (assigned 31 Oct 2026, 20:50, 0h 42m in 1 time entry, completed 31 Oct 2026, 21:37)', admin_id, 'c970e6d6583c4fb64fff1f2bf', '2026-10-31 16:37:00'),
    ('ca528cba7dcf2149612ff3533', 'task.recorded', admin_name || ' recorded past work "Financial statement preparation & balancing" for ' || p1_name || ' (assigned 31 Oct 2026, 21:32, 0h 36m in 1 time entry, completed 31 Oct 2026, 22:13)', admin_id, 'c1bd5516ec38d406b56d53938', '2026-10-31 17:13:00'),
    ('cdbc7c6b1e9681374f67c1917', 'task.recorded', admin_name || ' recorded past work "Bank statement conversion" for ' || p1_name || ' (assigned 31 Oct 2026, 22:08, 1h 9m in 1 time entry, completed 31 Oct 2026, 23:22)', admin_id, 'ced16be2006d85bbc756cc57a', '2026-10-31 18:22:00'),
    ('cf96a4591c0f41deb88e1e333', 'task.recorded', admin_name || ' recorded past work "Opening / closing balance reconciliation" for ' || p1_name || ' (assigned 31 Oct 2026, 23:17, 0h 15m in 1 time entry, completed 31 Oct 2026, 23:37)', admin_id, 'c86a208ad7932d5acd61efb1d', '2026-10-31 18:37:00'),
    ('cf90a925dfdb10af7d4bf7f53', 'task.recorded', admin_name || ' recorded past work "Draft financials finalisation – Gobblin Sales (GS)" for ' || p0_name || ' (assigned 1 Nov 2026, 07:55, 8h 15m in 1 time entry, completed 1 Nov 2026, 16:15)', admin_id, 'cd91a9ed6e24fcb8c2ecffb30', '2026-11-01 11:15:00'),
    ('ce39396e9900a4b2f9ca623cb', 'task.recorded', admin_name || ' recorded past work "PBDC – bank & card balances, expense categorisation and intercompany reconciliation" for ' || p0_name || ' (assigned 2 Nov 2026, 07:55, 7h 50m in 2 time entries, completed 2 Nov 2026, 15:50)', admin_id, 'cebd9c7cd81960bffcac2b217', '2026-11-02 10:50:00'),
    ('c25060b749e9b599ad74479e4', 'task.recorded', admin_name || ' recorded past work "PBDC – bank & card balances, expense categorisation and intercompany reconciliation" for ' || p1_name || ' (assigned 2 Nov 2026, 18:39, 6h 8m in 1 time entry, completed 3 Nov 2026, 00:52)', admin_id, 'c1af7adb9abb17a9706c49561', '2026-11-02 19:52:41'),
    ('c0356c533650269fece8fb9b0', 'task.recorded', admin_name || ' recorded past work "PBDC – bank & card transactions and intercompany review" for ' || p0_name || ' (assigned 3 Nov 2026, 07:55, 8h 10m in 2 time entries, completed 3 Nov 2026, 16:10)', admin_id, 'c429cd7bce0ea6140f71a2a41', '2026-11-03 11:10:00'),
    ('c9c21fe14316250a4e14927bb', 'task.recorded', admin_name || ' recorded past work "PBDC – bank & card transactions and intercompany review" for ' || p1_name || ' (assigned 3 Nov 2026, 00:47, 5h 54m in 1 time entry, completed 3 Nov 2026, 06:46)', admin_id, 'c467c6ac6ae7a29de25a41edd', '2026-11-03 01:46:41'),
    ('cd68e807f084c3fe505b00607', 'task.recorded', admin_name || ' recorded past work "PBDC – bank clearing, LOC & loan schedules and financial statement preparation" for ' || p0_name || ' (assigned 4 Nov 2026, 07:55, 7h 45m in 1 time entry, completed 4 Nov 2026, 15:45)', admin_id, 'c27fce7b1690b0dde16b41e95', '2026-11-04 10:45:00'),
    ('c4de6c2f83cd35ea08b874998', 'task.recorded', admin_name || ' recorded past work "PBDC – bank clearing, LOC & loan schedules and financial statement preparation" for ' || p1_name || ' (assigned 4 Nov 2026, 07:55, 6h 27m in 1 time entry, completed 4 Nov 2026, 14:27)', admin_id, 'c44afb434c285e4d885e6856e', '2026-11-04 09:27:00'),
    ('c83234c794c8da80bbebc6c02', 'task.recorded', admin_name || ' recorded past work "PBDC LOC schedules & intercompany review; ESP Med and RSS categorisation" for ' || p0_name || ' (assigned 5 Nov 2026, 07:55, 7h 55m in 1 time entry, completed 5 Nov 2026, 15:55)', admin_id, 'c76dceea67e1fcb159f209986', '2026-11-05 10:55:00'),
    ('c9bb1fd1f37dc22708159a348', 'task.recorded', admin_name || ' recorded past work "PBDC LOC schedules & intercompany review; ESP Med and RSS categorisation" for ' || p1_name || ' (assigned 5 Nov 2026, 07:55, 5h 40m in 1 time entry, completed 5 Nov 2026, 13:40)', admin_id, 'c633c5a65f7fb6430593f83a7', '2026-11-05 08:40:00'),
    ('cbae7d9c14df1f39a0b29ab15', 'task.recorded', admin_name || ' recorded past work "RSS transaction review and PBDC finalisation" for ' || p0_name || ' (assigned 6 Nov 2026, 07:55, 8h 20m in 1 time entry, completed 6 Nov 2026, 16:20)', admin_id, 'cd29b94c9ad34c4f3639b847d', '2026-11-06 11:20:00'),
    ('cd1811325fc4a8bb25123ea43', 'task.recorded', admin_name || ' recorded past work "RSS transaction review and PBDC finalisation" for ' || p1_name || ' (assigned 6 Nov 2026, 07:55, 6h 10m in 1 time entry, completed 6 Nov 2026, 14:10)', admin_id, 'cfc2bfd73538f6f1f5e148812', '2026-11-06 09:10:00'),
    ('c236583c96e2edb37502ab335', 'task.recorded', admin_name || ' recorded past work "Draft financials finalisation – PBDC" for ' || p0_name || ' (assigned 7 Nov 2026, 07:55, 8h 17m in 1 time entry, completed 7 Nov 2026, 16:17)', admin_id, 'c2ff748d67bd3622b0d3dff71', '2026-11-07 11:17:00'),
    ('cdef9d63964cb858c3c449042', 'task.recorded', admin_name || ' recorded past work "Draft financials finalisation – PBDC" for ' || p0_name || ' (assigned 8 Nov 2026, 07:55, 8h 25m in 1 time entry, completed 8 Nov 2026, 16:25)', admin_id, 'cb810b61e2e28dcd745627bc1', '2026-11-08 11:25:00'),
    ('c0d03b9606508e35ddf038534', 'task.recorded', admin_name || ' recorded past work "Draft financials finalisation – PBDC" for ' || p1_name || ' (assigned 8 Nov 2026, 07:55, 1h 45m in 1 time entry, completed 8 Nov 2026, 09:45)', admin_id, 'cfb30912f309e622337d9c129', '2026-11-08 04:45:00'),
    ('c15649814e12e5e65e9941685', 'task.recorded', admin_name || ' recorded past work "RSS & ESP Med bank categorisation; draft financials for PBDC, GS, Negrin and Devonish" for ' || p0_name || ' (assigned 9 Nov 2026, 07:55, 9h 25m in 1 time entry, completed 9 Nov 2026, 17:25)', admin_id, 'c0e8f116778c0e264ee53b152', '2026-11-09 12:25:00'),
    ('c315795b17a6e41e5fabf7271', 'task.recorded', admin_name || ' recorded past work "RSS & ESP Med bank categorisation; draft financials for PBDC, GS, Negrin and Devonish" for ' || p1_name || ' (assigned 9 Nov 2026, 18:48, 6h 10m in 1 time entry, completed 10 Nov 2026, 01:03)', admin_id, 'cb8a8185bfda46cd78a86bc7e', '2026-11-09 20:03:52'),
    ('c24d187c58ec04f4a7cc4a555', 'task.recorded', admin_name || ' recorded past work "ESP Medicinal transaction categorisation and ESP Worldwide financials" for ' || p0_name || ' (assigned 10 Nov 2026, 07:55, 7h 50m in 1 time entry, completed 10 Nov 2026, 15:50)', admin_id, 'c44159df28e5d08d3b3ad68ed', '2026-11-10 10:50:00'),
    ('c668200aa062c07f2c3091b87', 'task.recorded', admin_name || ' recorded past work "ESP Medicinal transaction categorisation and ESP Worldwide financials" for ' || p1_name || ' (assigned 10 Nov 2026, 07:55, 6h 0m in 1 time entry, completed 10 Nov 2026, 14:00)', admin_id, 'ca50147abe581609bc4a13eac', '2026-11-10 09:00:00'),
    ('cd9fd78fb719900e091c9d036', 'task.recorded', admin_name || ' recorded past work "ESP Med transactions & draft financials; RSS transaction categorisation" for ' || p0_name || ' (assigned 11 Nov 2026, 07:55, 7h 40m in 1 time entry, completed 11 Nov 2026, 15:40)', admin_id, 'ccdbb460357e49e7a4eff2ca6', '2026-11-11 10:40:00'),
    ('cf9de1dc924aee2f334c14a67', 'task.recorded', admin_name || ' recorded past work "ESP Med transactions & draft financials; RSS transaction categorisation" for ' || p1_name || ' (assigned 11 Nov 2026, 07:55, 6h 45m in 1 time entry, completed 11 Nov 2026, 14:45)', admin_id, 'ce83ea0015e20954b3d593099', '2026-11-11 09:45:00'),
    ('cd3eda204835a9920e9420e69', 'task.recorded', admin_name || ' recorded past work "ESP Medicinal financials, group financial & bank review and RSS reclassifications" for ' || p0_name || ' (assigned 12 Nov 2026, 07:55, 8h 7m in 1 time entry, completed 12 Nov 2026, 16:07)', admin_id, 'c33392f6210fb91b135be4bef', '2026-11-12 11:07:00'),
    ('ceefd5c1614c1e7e124191a76', 'task.recorded', admin_name || ' recorded past work "ESP Medicinal financials, group financial & bank review and RSS reclassifications" for ' || p1_name || ' (assigned 12 Nov 2026, 07:55, 6h 25m in 1 time entry, completed 12 Nov 2026, 14:25)', admin_id, 'c9d0423717807ec2320794561', '2026-11-12 09:25:00'),
    ('c869b44e392253bc3bbe3041a', 'task.recorded', admin_name || ' recorded past work "RSS, EyeSpot & 2 Spot – transaction finalisation" for ' || p0_name || ' (assigned 13 Nov 2026, 07:55, 9h 15m in 1 time entry, completed 13 Nov 2026, 17:15)', admin_id, 'c21f4cd6480f3776319d4471a', '2026-11-13 12:15:00'),
    ('c7c3c57b9858b803610928ec6', 'task.recorded', admin_name || ' recorded past work "RSS, EyeSpot & 2 Spot – transaction finalisation" for ' || p1_name || ' (assigned 13 Nov 2026, 07:55, 6h 5m in 1 time entry, completed 13 Nov 2026, 14:05)', admin_id, 'c407414a8cbfbc9a1addc994f', '2026-11-13 09:05:00'),
    ('c745ac2736c34fa92435dbb33', 'task.recorded', admin_name || ' recorded past work "Financial statement preparation – RSS" for ' || p0_name || ' (assigned 14 Nov 2026, 07:55, 8h 25m in 1 time entry, completed 14 Nov 2026, 16:25)', admin_id, 'c0e7606316c2836dd6afba7af', '2026-11-14 11:25:00'),
    ('ce8b92caec4f9a2cd05074dc4', 'task.recorded', admin_name || ' recorded past work "Financial statement preparation – RSS" for ' || p0_name || ' (assigned 15 Nov 2026, 18:31, 7h 57m in 1 time entry, completed 16 Nov 2026, 02:33)', admin_id, 'c2da17194ffa3e4f7b234db32', '2026-11-15 21:33:56'),
    ('c03dd674da9f7fa314a2005f8', 'task.recorded', admin_name || ' recorded past work "Financial statement preparation – RSS" for ' || p1_name || ' (assigned 15 Nov 2026, 07:55, 2h 48m in 2 time entries, completed 15 Nov 2026, 10:48)', admin_id, 'ced5b0981180698f163832184', '2026-11-15 05:48:00'),
    ('cee4334b35e7787c71b697c34', 'task.recorded', admin_name || ' recorded past work "RSS – transactions and financial records" for ' || p0_name || ' (assigned 16 Nov 2026, 07:55, 8h 27m in 1 time entry, completed 16 Nov 2026, 16:27)', admin_id, 'cca86b2a5d01e948efafcc4f2', '2026-11-16 11:27:00'),
    ('c2e7b27b3aa621d7a8a17358a', 'task.recorded', admin_name || ' recorded past work "RSS – transactions and financial records" for ' || p1_name || ' (assigned 16 Nov 2026, 07:55, 7h 35m in 2 time entries, completed 16 Nov 2026, 15:35)', admin_id, 'c9df40197b59b49116ce8949b', '2026-11-16 10:35:00'),
    ('c51e044b3ae4c108f12615802', 'task.recorded', admin_name || ' recorded past work "RSS – transactions and financial records" for ' || p0_name || ' (assigned 17 Nov 2026, 07:55, 9h 27m in 1 time entry, completed 17 Nov 2026, 17:27)', admin_id, 'ce81aeee05dfd74f363ffdbae', '2026-11-17 12:27:00'),
    ('ca92194b743b227598b5f4af6', 'task.recorded', admin_name || ' recorded past work "RSS – transactions and financial records" for ' || p1_name || ' (assigned 17 Nov 2026, 07:55, 6h 40m in 1 time entry, completed 17 Nov 2026, 14:40)', admin_id, 'c297ad64b2b0fadf7556db7e4', '2026-11-17 09:40:00'),
    ('ccf5f42dd435cf9bbfbebc33e', 'task.recorded', admin_name || ' recorded past work "RSS, EyeSpot & 2 Spot – financial statements" for ' || p0_name || ' (assigned 18 Nov 2026, 07:55, 8h 37m in 1 time entry, completed 18 Nov 2026, 16:37)', admin_id, 'c2767b28ddf57c2247a76e45d', '2026-11-18 11:37:00'),
    ('ce7fd8a2979adf52a73f5ace4', 'task.recorded', admin_name || ' recorded past work "RSS, EyeSpot & 2 Spot – financial statements" for ' || p1_name || ' (assigned 18 Nov 2026, 07:55, 4h 8m in 1 time entry, completed 18 Nov 2026, 12:08)', admin_id, 'cd4979871b72542087365a1b6', '2026-11-18 07:08:00'),
    ('cd0802c6f917d38fd7cce8455', 'task.recorded', admin_name || ' recorded past work "Financial statement finalisation – all entities" for ' || p0_name || ' (assigned 19 Nov 2026, 07:55, 7h 47m in 1 time entry, completed 19 Nov 2026, 15:47)', admin_id, 'c1d8a12d1f44be0ffdd3cdce7', '2026-11-19 10:47:00'),
    ('c64e7811a60790f51359b33d5', 'task.recorded', admin_name || ' recorded past work "Financial statement finalisation – all entities" for ' || p1_name || ' (assigned 19 Nov 2026, 07:55, 4h 15m in 1 time entry, completed 19 Nov 2026, 12:15)', admin_id, 'c7130aa6c535aadb16a631ae3', '2026-11-19 07:15:00'),
    ('c969b584e804708a7f96a23bf', 'task.recorded', admin_name || ' recorded past work "Financial statement adjustments per client comments" for ' || p0_name || ' (assigned 20 Nov 2026, 07:55, 8h 37m in 1 time entry, completed 20 Nov 2026, 16:37)', admin_id, 'c593d9b71466994104ceb5790', '2026-11-20 11:37:00'),
    ('c99014296affe69f17efb1ba3', 'task.recorded', admin_name || ' recorded past work "QuickBooks Online (QBO) journal entry posting" for ' || p1_name || ' (assigned 20 Nov 2026, 07:55, 6h 19m in 1 time entry, completed 20 Nov 2026, 14:19)', admin_id, 'c126d63c761de5c32165b0269', '2026-11-20 09:19:00'),
    ('c78f8c300185d7e4ed56a5c4c', 'task.recorded', admin_name || ' recorded past work "Excel reporting template build" for ' || p0_name || ' (assigned 21 Nov 2026, 07:55, 9h 1m in 1 time entry, completed 21 Nov 2026, 17:01)', admin_id, 'c510497fc01c16835fa69002c', '2026-11-21 12:01:00'),
    ('ccd9ad62198aace8c240cefe3', 'task.recorded', admin_name || ' recorded past work "Excel reporting template build" for ' || p0_name || ' (assigned 22 Nov 2026, 02:31, 8h 15m in 1 time entry, completed 22 Nov 2026, 10:51)', admin_id, 'c72a80352fc3e2c605839a59f', '2026-11-22 05:51:00'),
    ('ca226208e1cdaad0229b2618b', 'task.recorded', admin_name || ' recorded past work "QuickBooks Online (QBO) finalisation" for ' || p0_name || ' (assigned 23 Nov 2026, 07:55, 5h 10m in 1 time entry, completed 23 Nov 2026, 13:10)', admin_id, 'c90ca9260ae0f869721ec084f', '2026-11-23 08:10:00'),
    ('c1e0af478bb4f616471b0a3d4', 'task.recorded', admin_name || ' recorded past work "QuickBooks Online (QBO) finalisation" for ' || p1_name || ' (assigned 23 Nov 2026, 07:55, 6h 12m in 2 time entries, completed 23 Nov 2026, 14:12)', admin_id, 'cd691ef92212ca505e17ba9d9', '2026-11-23 09:12:00'),
    ('c7ffd80a8cf5546bfa5ab18f5', 'task.recorded', admin_name || ' recorded past work "Excel reporting template build" for ' || p0_name || ' (assigned 24 Nov 2026, 07:55, 6h 15m in 1 time entry, completed 24 Nov 2026, 14:15)', admin_id, 'c0c45f99ad8a1c11054c22b8f', '2026-11-24 09:15:00'),
    ('cb825f694e23c82ebaa6d3f20', 'task.recorded', admin_name || ' recorded past work "QuickBooks Online (QBO) finalisation" for ' || p1_name || ' (assigned 24 Nov 2026, 07:55, 6h 40m in 1 time entry, completed 24 Nov 2026, 14:40)', admin_id, 'cd6ccf0b58f493e031c118559', '2026-11-24 09:40:00'),
    ('cf195b4d57fd6da9e32458ba2', 'task.recorded', admin_name || ' recorded past work "QBO & QBD journal entry posting" for ' || p1_name || ' (assigned 25 Nov 2026, 18:07, 4h 55m in 1 time entry, completed 25 Nov 2026, 23:07)', admin_id, 'c02061e7fd17f1761bdaaf491', '2026-11-25 18:07:00')
  ON CONFLICT (id) DO NOTHING;
  INSERT INTO "Activity" (id, action, message, "actorId", "createdAt") VALUES
    ('c13bb6c5df5f874dceec4ebc4', 'timesheet.imported', admin_name || ' imported 184 completed tasks (758h 13m) from "ESP Time sheet – task-wise summary (Oct-26 & Nov-26)"', admin_id, now());
  RAISE NOTICE 'ESP Time sheet – task-wise summary (Oct-26 & Nov-26): imported 184 tasks and 202 time entries (758h 13m).';
END
$import$;

-- Time entries from an earlier import become manual past-work entries too (newer FixFlow versions only).
DO $fix$
BEGIN
  IF EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name = 'TimeLog' AND column_name = 'manual') THEN
    EXECUTE $q$UPDATE "TimeLog" l SET manual = true, "addedById" = t."creatorId", note = 'Imported from ESP time sheet'
      FROM "Task" t WHERE t.id = l."taskId" AND t.notes LIKE 'Timesheet ref: ESP-TS-%' AND NOT l.manual$q$;
  END IF;
END
$fix$;

-- Check: imported tasks and hours per month
SELECT to_char("dueDate" + interval '5 hours', 'YYYY-MM') AS month, count(*) AS tasks, round(sum("totalSeconds") / 3600.0, 2) AS hours
FROM "Task" WHERE notes LIKE 'Timesheet ref: ESP-TS-%' GROUP BY 1 ORDER BY 1;
