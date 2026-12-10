// Imports the ESP time sheet (October and November 2026) as completed FixFlow tasks with their time logs.
//
//   npm run import:timesheet -w server              import (safe to run again: it never adds a task twice)
//   npm run import:timesheet -w server -- --dry-run  show what would be imported, change nothing
//   npm run import:timesheet -w server -- --remove   delete the imported tasks again (time logs and history go with them)
//
// Each task is one person's work on one topic on one work day; each time-sheet row is a time-log session.
// The data comes from prisma/data/esp-timesheet-oct-nov-2026.json (built from the Excel time sheet).
// Who "assigned" the tasks: IMPORT_CREATOR_EMAIL if set, otherwise the first admin account.
// People from the time sheet who have no account yet are created as Accounts Executives with a random
// password: set their email and password under Users before they sign in.
import { randomBytes, randomUUID } from 'node:crypto';
import { readFileSync } from 'node:fs';
import bcrypt from 'bcryptjs';
import { PrismaClient, type Prisma } from '@prisma/client';

try {
    process.loadEnvFile();
} catch {
    // ignore
}

interface Session {
    start: string;
    end: string;
    seconds: number;
}
interface SheetTask {
    ref: string;
    month: string;
    project: string;
    workDate: string;
    assignee: string;
    title: string;
    description: string;
    notes: string;
    finalNotes: string;
    sessions: Session[];
}
interface Sheet {
    source: string;
    client: { name: string; description: string };
    projects: { key: string; name: string; description: string }[];
    people: { name: string; firstName: string }[];
    tasks: SheetTask[];
}

const IMPORT_ACTION = 'timesheet.imported';
const REF_PREFIX = 'Timesheet ref: ESP-TS-';

const db = new PrismaClient();
const sheet: Sheet = JSON.parse(readFileSync(new URL('./data/esp-timesheet-oct-nov-2026.json', import.meta.url), 'utf8'));
const args = new Set(process.argv.slice(2));
const dryRun = args.has('--dry-run');

const norm = (s: string) => s.normalize('NFKC').toLowerCase().replace(/\s+/g, ' ').trim();
const newId = () => `c${randomUUID().replace(/-/g, '')}`.slice(0, 25);
const duration = (seconds: number) => `${Math.floor(seconds / 3600)}h ${String(Math.floor((seconds % 3600) / 60)).padStart(2, '0')}m`;
const refOf = (notes: string) => notes.split('\n')[0].replace('Timesheet ref: ', '');

async function importedRefs() {
    const tasks = await db.task.findMany({ where: { notes: { startsWith: REF_PREFIX } }, select: { id: true, notes: true } });
    return new Map(tasks.map((t) => [refOf(t.notes), t.id]));
}

async function remove() {
    const refs = await importedRefs();
    const ours = new Set(sheet.tasks.map((t) => t.ref));
    const ids = [...refs].filter(([ref]) => ours.has(ref)).map(([, id]) => id);
    if (dryRun) return console.log(`Would delete ${ids.length} imported tasks.`);
    const { count } = await db.task.deleteMany({ where: { id: { in: ids } } });
    await db.activity.deleteMany({ where: { action: IMPORT_ACTION, message: { contains: sheet.source } } });
    console.log(`Deleted ${count} imported time-sheet tasks with their time logs and history.`);
}

async function main() {
    if (args.has('--remove')) return remove();

    // Once imported, later deploys leave the data alone, even tasks someone deleted on purpose.
    const marker = await db.activity.findFirst({ where: { action: IMPORT_ACTION, message: { contains: sheet.source } } });
    if (marker && !args.has('--force')) {
        console.log('ESP time sheet (Oct–Nov 2026) was already imported — skipping.');
        return;
    }

    const creator = process.env.IMPORT_CREATOR_EMAIL
        ? await db.user.findUnique({ where: { email: process.env.IMPORT_CREATOR_EMAIL.trim().toLowerCase() } })
        : await db.user.findFirst({ where: { role: 'ADMIN', active: true }, orderBy: { createdAt: 'asc' } });
    if (!creator) {
        console.log('Time-sheet import: no admin account yet (or IMPORT_CREATOR_EMAIL not found) — skipping.');
        return;
    }

    const existing = await importedRefs();
    const pending = sheet.tasks.filter((t) => !existing.has(t.ref));
    if (pending.length === 0) {
        console.log('All time-sheet tasks are already in FixFlow.');
        return;
    }

    // ---- People: match by full name, create the ones that are missing ----
    const users = await db.user.findMany({ select: { id: true, name: true, email: true, teamId: true } });
    const people = new Map<string, { id: string; name: string; teamId: string | null }>();
    const domain = creator.email.split('@')[1] ?? 'fixflow.local';
    const toCreate: { name: string; email: string }[] = [];
    for (const p of sheet.people) {
        const found = users.find((u) => norm(u.name) === norm(p.name));
        if (found) {
            people.set(p.name, found);
            continue;
        }
        const email = `${norm(p.name).replace(/[^a-z0-9]+/g, '.')}@${domain}`;
        if (users.some((u) => u.email === email)) throw new Error(`${email} belongs to someone not named ${p.name}`);
        toCreate.push({ name: p.name, email });
    }

    // ---- Client and projects ----
    const clients = await db.client.findMany({ select: { id: true, name: true, managerId: true } });
    const client = clients.find((c) => norm(c.name) === norm(sheet.client.name)) ?? clients.find((c) => /^esp\b/.test(norm(c.name)));

    console.log(`Importing ${pending.length} of ${sheet.tasks.length} tasks from "${sheet.source}"`);
    console.log(`  Assigned by: ${creator.name} <${creator.email}>`);
    console.log(`  Client: ${client ? `${client.name} (existing)` : `${sheet.client.name} (new)`}`);
    for (const p of sheet.people) console.log(`  ${p.name}: ${people.has(p.name) ? 'existing account' : `new account ${toCreate.find((c) => c.name === p.name)?.email}`}`);
    if (dryRun) {
        const secs = pending.reduce((n, t) => n + t.sessions.reduce((m, s) => m + s.seconds, 0), 0);
        console.log(`Dry run: would add ${pending.length} completed tasks, ${pending.reduce((n, t) => n + t.sessions.length, 0)} time logs, ${duration(secs)} in total.`);
        return;
    }

    for (const p of toCreate) {
        const user = await db.user.create({
            data: { name: p.name, email: p.email, role: 'ACCOUNTS_EXECUTIVE', passwordHash: await bcrypt.hash(randomBytes(24).toString('hex'), 10) },
            select: { id: true, name: true, teamId: true },
        });
        people.set(p.name, user);
        const general = await db.channel.findFirst({ where: { name: 'general', kind: 'PUBLIC' } });
        if (general) await db.channelMember.create({ data: { channelId: general.id, userId: user.id } });
        await db.activity.create({ data: { actorId: creator.id, action: 'user.created', message: `${creator.name} created accounts executive ${p.name} (time-sheet import)` } });
    }

    const clientId =
        client?.id ??
        (await db.client.create({ data: { name: sheet.client.name, description: sheet.client.description }, select: { id: true } })).id;
    const managerId = client?.managerId ?? null;
    const projectIds = new Map<string, string>();
    for (const p of sheet.projects) {
        const found = await db.project.findFirst({ where: { clientId, name: p.name }, select: { id: true } });
        const id = found?.id ?? (await db.project.create({ data: { name: p.name, description: p.description, clientId, managerId }, select: { id: true } })).id;
        projectIds.set(p.name, id);
    }

    // ---- Tasks, time logs and their work history, dated when the work happened ----
    const tasks: Prisma.TaskCreateManyInput[] = [];
    const logs: Prisma.TimeLogCreateManyInput[] = [];
    const history: Prisma.ActivityCreateManyInput[] = [];
    let total = 0;
    for (const t of pending) {
        const person = people.get(t.assignee)!;
        const id = newId();
        const first = new Date(t.sessions[0].start);
        const last = new Date(t.sessions[t.sessions.length - 1].end);
        const seconds = t.sessions.reduce((n, s) => n + s.seconds, 0);
        total += seconds;
        const assignedAt = new Date(first.getTime() - 5 * 60_000);
        tasks.push({
            id,
            title: t.title,
            description: t.description,
            notes: t.notes,
            status: 'COMPLETED',
            priority: 'MEDIUM',
            dueDate: last,
            startedAt: first,
            completedAt: last,
            totalSeconds: seconds,
            finalNotes: t.finalNotes,
            dueReminderSent: true,
            createdAt: assignedAt,
            updatedAt: last,
            creatorId: creator.id,
            assigneeId: person.id,
            teamId: person.teamId,
            clientId,
            projectId: projectIds.get(t.project)!,
        });
        history.push({
            id: newId(),
            actorId: creator.id,
            action: 'task.assigned',
            message: `${creator.name} assigned "${t.title}" to ${person.name}`,
            taskId: id,
            createdAt: assignedAt,
        });
        t.sessions.forEach((s, i) => {
            const start = new Date(s.start);
            const end = new Date(s.end);
            logs.push({ id: newId(), taskId: id, userId: person.id, startedAt: start, endedAt: end, seconds: s.seconds });
            history.push({
                id: newId(),
                actorId: person.id,
                action: 'task.started',
                message: `${person.name} ${i === 0 ? 'started' : 'resumed'} "${t.title}"`,
                taskId: id,
                createdAt: start,
            });
            if (i < t.sessions.length - 1) {
                history.push({ id: newId(), actorId: person.id, action: 'task.paused', message: `${person.name} paused the timer on "${t.title}"`, taskId: id, createdAt: end });
            }
        });
        history.push({
            id: newId(),
            actorId: person.id,
            action: 'task.completed',
            message: `${person.name} completed "${t.title}" in ${Math.floor(seconds / 3600)}h ${Math.floor((seconds % 3600) / 60)}m`,
            taskId: id,
            createdAt: last,
        });
    }
    history.push({
        id: newId(),
        actorId: creator.id,
        action: IMPORT_ACTION,
        message: `${creator.name} imported ${pending.length} completed tasks (${duration(total)}) from "${sheet.source}"`,
        taskId: null,
        createdAt: new Date(),
    });

    // All or nothing. No notifications: this is past work.
    await db.$transaction([db.task.createMany({ data: tasks }), db.timeLog.createMany({ data: logs }), db.activity.createMany({ data: history })]);
    console.log(`Imported ${tasks.length} completed tasks with ${logs.length} time logs (${duration(total)}).`);
    if (toCreate.length) console.log(`New accounts (set their real email and a password under Users): ${toCreate.map((p) => p.email).join(', ')}`);
}

main()
    .catch((err) => {
        console.error('Time-sheet import failed:', err);
        process.exitCode = 1;
    })
    .finally(() => db.$disconnect());
