import type { Prisma } from '@prisma/client';
import { Router } from 'express';
import { z } from 'zod';
import type { AuthUser } from '../auth.js';
import { db } from '../db.js';
import { env } from '../env.js';
import { badRequest, forbidden, notFound, parse } from '../http.js';
import { logActivity } from '../lib/activity.js';
import { notify } from '../lib/notify.js';
import { assertCanAssign, canManageTask, getVisibleTask, taskScope } from '../lib/scope.js';

export const tasksRouter = Router();

export const STATUSES = ['NEW', 'IN_PROGRESS', 'BLOCKED', 'COMPLETED'] as const;
const PRIORITIES = ['LOW', 'MEDIUM', 'HIGH', 'URGENT'] as const;

export const taskListInclude = {
    assignee: { select: { id: true, name: true } },
    creator: { select: { id: true, name: true } },
    client: { select: { id: true, name: true } },
    project: { select: { id: true, name: true } },
    timeLogs: { where: { endedAt: null }, select: { id: true, startedAt: true, userId: true } },
    _count: { select: { issues: { where: { status: 'OPEN' } }, attachments: true } },
} satisfies Prisma.TaskInclude;

/** Ends every running timer of the user (optionally only on one task) and books the time on the task. */
export async function stopTimers(userId: string, taskId?: string) {
    const running = await db.timeLog.findMany({ where: { userId, endedAt: null, ...(taskId ? { taskId } : {}) } });
    const now = new Date();
    for (const log of running) {
        const seconds = Math.max(0, Math.round((now.getTime() - log.startedAt.getTime()) / 1000));
        await db.$transaction([
            db.timeLog.update({ where: { id: log.id }, data: { endedAt: now, seconds } }),
            db.task.update({ where: { id: log.taskId }, data: { totalSeconds: { increment: seconds } } }),
        ]);
    }
    return running.length;
}

/** People who oversee the task: its creator plus the Team Leads and manager of the assignee's team. */
async function overseers(task: { creatorId: string; assigneeId: string }, exclude: string) {
    const assignee = await db.user.findUnique({
        where: { id: task.assigneeId },
        select: { team: { select: { managerId: true, members: { where: { role: 'TEAM_LEAD', active: true }, select: { id: true } } } } },
    });
    const ids = [task.creatorId, assignee?.team?.managerId, ...(assignee?.team?.members.map((m) => m.id) ?? [])];
    return ids.filter((id): id is string => !!id && id !== exclude && id !== task.assigneeId);
}

function assertAssignee(user: AuthUser, task: { assigneeId: string }) {
    if (task.assigneeId !== user.id) throw forbidden('Only the assignee can do this');
}

const link = (id: string) => `/tasks/${id}`;

// ---- Past work: manual time entries and backdated dates ----

/** Browsers' clocks drift a little from the server's; a date this close to "now" is not treated as future. */
const CLOCK_SKEW_MS = 2 * 60 * 1000;
const MAX_ENTRY_SECONDS = 24 * 3600;

const dateInput = (what: string) =>
    z
        .string({ required_error: `Enter ${what}` })
        .min(1, `Enter ${what}`)
        .transform((value, ctx) => {
            const date = new Date(value);
            if (Number.isNaN(date.getTime())) {
                ctx.addIssue({ code: z.ZodIssueCode.custom, message: `${what} is not a valid date` });
                return z.NEVER;
            }
            return date;
        });

const timeEntryInput = z.object({
    startedAt: dateInput('the start time'),
    endedAt: dateInput('the end time'),
    note: z.string().trim().max(500).default(''),
});
type TimeEntryInput = z.output<typeof timeEntryInput>;

/** Dates in messages use the server's time zone (APP_TIMEZONE), like reminders do. */
const fmtDate = (d: Date) =>
    d.toLocaleString('en-GB', { day: 'numeric', month: 'short', year: 'numeric', hour: '2-digit', minute: '2-digit' });
const fmtSpan = (seconds: number) => `${Math.floor(seconds / 3600)}h ${Math.floor((seconds % 3600) / 60)}m`;

function assertNotFuture(date: Date, what: string) {
    if (date.getTime() > Date.now() + CLOCK_SKEW_MS) throw badRequest(`${what} cannot be in the future`);
}

/** Validates entries on their own and against each other. Returns them sorted by start, with their length. */
function checkEntries(entries: TimeEntryInput[]) {
    const sorted = [...entries]
        .sort((a, b) => a.startedAt.getTime() - b.startedAt.getTime())
        .map((e) => {
            const seconds = Math.round((e.endedAt.getTime() - e.startedAt.getTime()) / 1000);
            if (seconds < 60) throw badRequest(`The entry starting ${fmtDate(e.startedAt)} must end at least a minute after it starts`);
            if (seconds > MAX_ENTRY_SECONDS) {
                throw badRequest(`The entry starting ${fmtDate(e.startedAt)} is longer than 24 hours. Add one entry per working day.`);
            }
            assertNotFuture(e.endedAt, 'Time entries');
            return { ...e, seconds };
        });
    for (let i = 1; i < sorted.length; i++) {
        if (sorted[i].startedAt < sorted[i - 1].endedAt) {
            throw badRequest(`Two entries overlap: ${fmtDate(sorted[i - 1].startedAt)} and ${fmtDate(sorted[i].startedAt)}`);
        }
    }
    return sorted;
}

/** Rejects entries that overlap time the person already has logged on any task, so nobody is booked twice. */
async function assertNoOverlap(userId: string, entries: { startedAt: Date; endedAt: Date }[]) {
    for (const e of entries) {
        const clash = await db.timeLog.findFirst({
            where: { userId, startedAt: { lt: e.endedAt }, OR: [{ endedAt: { gt: e.startedAt } }, { endedAt: null }] },
            include: { task: { select: { title: true } } },
        });
        if (clash) {
            const until = clash.endedAt ? fmtDate(clash.endedAt) : 'now (timer running)';
            throw badRequest(
                `${fmtDate(e.startedAt)} – ${fmtDate(e.endedAt)} overlaps time already logged on "${clash.task.title}" (${fmtDate(clash.startedAt)} – ${until})`,
            );
        }
    }
}

/** First start and last end of the time logged on a task (running timers count as ending now). */
async function loggedSpan(taskId: string) {
    const [span, running] = await Promise.all([
        db.timeLog.aggregate({ where: { taskId }, _min: { startedAt: true }, _max: { endedAt: true } }),
        db.timeLog.count({ where: { taskId, endedAt: null } }),
    ]);
    return { first: span._min.startedAt, last: running ? new Date() : span._max.endedAt };
}

/** SQLite's LIKE ignores case already; Postgres needs `mode: 'insensitive'`, which the SQLite client types don't know. */
const textSearch = (q: string) => ({ contains: q, ...(env.postgres ? { mode: 'insensitive' } : {}) }) as Prisma.StringFilter;

// ---- Queries ----

const listQuery = z.object({
    status: z.enum(STATUSES).optional(),
    assigneeId: z.string().optional(),
    clientId: z.string().optional(),
    projectId: z.string().optional(),
    q: z.string().optional(),
    mine: z.string().optional(),
    from: z.string().optional(),
    to: z.string().optional(),
});

tasksRouter.get('/', async (req, res) => {
    const f = parse(listQuery, req.query);
    const where: Prisma.TaskWhereInput = {
        AND: [
            await taskScope(req.user),
            f.status ? { status: f.status } : {},
            f.assigneeId ? { assigneeId: f.assigneeId } : {},
            f.mine ? { assigneeId: req.user.id } : {},
            f.clientId ? { clientId: f.clientId } : {},
            f.projectId ? { projectId: f.projectId } : {},
            f.q ? { OR: [{ title: textSearch(f.q) }, { description: textSearch(f.q) }] } : {},
            f.from ? { createdAt: { gte: new Date(f.from) } } : {},
            f.to ? { createdAt: { lte: new Date(`${f.to}T23:59:59`) } } : {},
        ],
    };
    const tasks = await db.task.findMany({
        where,
        include: taskListInclude,
        orderBy: [{ updatedAt: 'desc' }],
        take: 500,
    });
    res.json(tasks);
});

tasksRouter.get('/:id', async (req, res) => {
    await getVisibleTask(req.user, req.params.id);
    const task = await db.task.findUniqueOrThrow({
        where: { id: req.params.id },
        include: {
            ...taskListInclude,
            team: { select: { id: true, name: true } },
            timeLogs: {
                include: { user: { select: { id: true, name: true } }, addedBy: { select: { id: true, name: true } } },
                orderBy: { startedAt: 'desc' },
            },
            issues: {
                include: { reporter: { select: { id: true, name: true } }, resolver: { select: { id: true, name: true } } },
                orderBy: { createdAt: 'desc' },
            },
            attachments: {
                include: { uploader: { select: { id: true, name: true } } },
                orderBy: { createdAt: 'desc' },
            },
            activities: { include: { actor: { select: { id: true, name: true } } }, orderBy: { createdAt: 'desc' } },
        },
    });
    res.json({
        ...task,
        canManage: await canManageTask(req.user, task),
        isAssignee: task.assigneeId === req.user.id,
    });
});

// ---- Create / edit ----

const taskInput = z.object({
    title: z.string().trim().min(1),
    description: z.string().default(''),
    notes: z.string().default(''),
    priority: z.enum(PRIORITIES).default('MEDIUM'),
    dueDate: z.string().nullable().optional(),
    assigneeId: z.string().min(1, 'Choose who the task is for'),
    clientId: z.string().nullable().optional(),
    projectId: z.string().nullable().optional(),
});

/**
 * Optional on create, for recording work done earlier (e.g. last month): when it was assigned, the time spent
 * (exact entries, so totals stay checkable) and, if it is already finished, when it was completed.
 */
const pastWorkInput = z.object({
    assignedAt: dateInput('the assigned date').nullable().optional(),
    timeEntries: z.array(timeEntryInput).max(200).default([]),
    completedAt: dateInput('the completion date').nullable().optional(),
    finalNotes: z.string().default(''),
});

tasksRouter.post('/', async (req, res) => {
    const data = parse(taskInput, req.body);
    const past = parse(pastWorkInput, req.body);
    await assertCanAssign(req.user, data.assigneeId);
    const assignee = await db.user.findUniqueOrThrow({ where: { id: data.assigneeId } });

    const entries = checkEntries(past.timeEntries);
    const firstStart = entries[0]?.startedAt;
    const lastEnd = entries.reduce<Date | undefined>((max, e) => (!max || e.endedAt > max ? e.endedAt : max), undefined);
    // Without an explicit date, a task recorded with past time counts as assigned when the work began,
    // so it lands in that month's reports.
    const assignedAt = past.assignedAt ?? firstStart ?? new Date();
    if (past.assignedAt) assertNotFuture(past.assignedAt, 'The assigned date');
    if (firstStart && firstStart < assignedAt) {
        throw badRequest(`Time entries cannot start before the task was assigned (${fmtDate(assignedAt)})`);
    }
    const completedAt = past.completedAt ?? null;
    if (completedAt) {
        assertNotFuture(completedAt, 'The completion date');
        if (completedAt < assignedAt) throw badRequest('The completion date must be after the assigned date');
        if (lastEnd && completedAt < lastEnd) throw badRequest(`The completion date must be after the last time entry (${fmtDate(lastEnd)})`);
    }
    await assertNoOverlap(assignee.id, entries);

    const totalSeconds = entries.reduce((n, e) => n + e.seconds, 0);
    const isPastWork = !!past.assignedAt || entries.length > 0 || !!completedAt;
    const task = await db.task.create({
        data: {
            title: data.title,
            description: data.description,
            notes: data.notes,
            priority: data.priority,
            dueDate: data.dueDate ? new Date(data.dueDate) : null,
            assigneeId: assignee.id,
            teamId: assignee.teamId,
            creatorId: req.user.id,
            clientId: data.clientId || null,
            projectId: data.projectId || null,
            createdAt: assignedAt,
            status: completedAt ? 'COMPLETED' : entries.length ? 'IN_PROGRESS' : 'NEW',
            startedAt: firstStart ?? completedAt,
            completedAt,
            finalNotes: completedAt ? past.finalNotes : '',
            totalSeconds,
            dueReminderSent: !!completedAt,
            timeLogs: {
                create: entries.map((e) => ({
                    startedAt: e.startedAt,
                    endedAt: e.endedAt,
                    seconds: e.seconds,
                    note: e.note,
                    manual: true,
                    userId: assignee.id,
                    addedById: req.user.id,
                })),
            },
        },
    });

    if (isPastWork) {
        const details = [
            `assigned ${fmtDate(assignedAt)}`,
            entries.length ? `${fmtSpan(totalSeconds)} in ${entries.length} time ${entries.length === 1 ? 'entry' : 'entries'}` : 'no time logged',
            completedAt ? `completed ${fmtDate(completedAt)}` : 'still open',
        ].join(', ');
        await logActivity(req.user.id, 'task.recorded', `${req.user.name} recorded past work "${task.title}" for ${assignee.name} (${details})`, task.id, {
            notified: [assignee.id],
        });
        await notify([assignee.id], `Past work recorded: ${task.title}`, `Recorded by ${req.user.name}: ${details}`, link(task.id));
    } else {
        await logActivity(req.user.id, 'task.assigned', `${req.user.name} assigned "${task.title}" to ${assignee.name}`, task.id, {
            notified: [assignee.id],
        });
        await notify([assignee.id], `New task: ${task.title}`, `Assigned by ${req.user.name}`, link(task.id));
    }
    res.status(201).json(task);
});


tasksRouter.patch('/:id', async (req, res) => {
    const task = await getVisibleTask(req.user, req.params.id);
    if (!(await canManageTask(req.user, task))) throw forbidden('Only the person who assigned this task can edit it');
    const data = parse(taskInput.partial(), req.body);
    const dates = parse(
        z.object({ assignedAt: dateInput('the assigned date').optional(), completedAt: dateInput('the completion date').optional() }),
        req.body,
    );

    // Correcting the dates of past work: they must stay consistent with the time logged on the task.
    const assignedAt = dates.assignedAt && dates.assignedAt.getTime() !== task.createdAt.getTime() ? dates.assignedAt : undefined;
    const completedAt =
        dates.completedAt && dates.completedAt.getTime() !== task.completedAt?.getTime() ? dates.completedAt : undefined;
    if (assignedAt || completedAt) {
        const span = await loggedSpan(task.id);
        const newAssigned = assignedAt ?? task.createdAt;
        if (assignedAt) {
            assertNotFuture(assignedAt, 'The assigned date');
            if (span.first && assignedAt > span.first) {
                throw badRequest(`The assigned date must be on or before the first time entry (${fmtDate(span.first)})`);
            }
        }
        if (completedAt) {
            if (task.status !== 'COMPLETED') throw badRequest('Only a completed task has a completion date to change');
            assertNotFuture(completedAt, 'The completion date');
            if (span.last && completedAt < span.last) throw badRequest(`The completion date must be after the last time entry (${fmtDate(span.last)})`);
        }
        const newCompleted = completedAt ?? task.completedAt;
        if (newCompleted && newCompleted < newAssigned) throw badRequest('The completion date must be after the assigned date');
    }

    let teamId: string | null | undefined;
    if (data.assigneeId && data.assigneeId !== task.assigneeId) {
        await assertCanAssign(req.user, data.assigneeId);
        await stopTimers(task.assigneeId, task.id);
        const assignee = await db.user.findUniqueOrThrow({ where: { id: data.assigneeId } });
        teamId = assignee.teamId;
        await logActivity(req.user.id, 'task.reassigned', `${req.user.name} reassigned "${task.title}" to ${assignee.name}`, task.id, {
            notified: [assignee.id],
        });
        await notify([assignee.id], `Task assigned to you: ${task.title}`, `Assigned by ${req.user.name}`, link(task.id));
    }

    const updated = await db.task.update({
        where: { id: task.id },
        data: {
            ...data,
            teamId,
            dueDate: data.dueDate === undefined ? undefined : data.dueDate ? new Date(data.dueDate) : null,
            clientId: data.clientId === undefined ? undefined : data.clientId || null,
            projectId: data.projectId === undefined ? undefined : data.projectId || null,
            dueReminderSent: data.dueDate !== undefined ? false : undefined,
            createdAt: assignedAt,
            completedAt,
        },
    });
    const changes = [
        assignedAt && `assigned date ${fmtDate(task.createdAt)} → ${fmtDate(assignedAt)}`,
        completedAt && `completion date ${task.completedAt ? fmtDate(task.completedAt) : '—'} → ${fmtDate(completedAt)}`,
    ].filter(Boolean);
    await logActivity(
        req.user.id,
        'task.updated',
        `${req.user.name} updated "${task.title}"${changes.length ? ` (${changes.join('; ')})` : ''}`,
        task.id,
    );
    res.json(updated);
});

tasksRouter.delete('/:id', async (req, res) => {
    const task = await getVisibleTask(req.user, req.params.id);
    if (!(await canManageTask(req.user, task))) throw forbidden('Only the person who assigned this task can delete it');
    await db.task.delete({ where: { id: task.id } });
    await logActivity(req.user.id, 'task.deleted', `${req.user.name} deleted "${task.title}"`, null, { subjectId: task.assigneeId });
    res.json({ ok: true });
});

// ---- Lifecycle ----

tasksRouter.post('/:id/start', async (req, res) => {
    const task = await getVisibleTask(req.user, req.params.id);
    assertAssignee(req.user, task);
    if (task.status === 'COMPLETED') throw badRequest('This task is already completed');
    if (task.status === 'BLOCKED') throw badRequest('This task is blocked until its issue is resolved');

    await stopTimers(req.user.id); // one running timer per person
    await db.timeLog.create({ data: { taskId: task.id, userId: req.user.id } });
    await db.task.update({
        where: { id: task.id },
        data: { status: 'IN_PROGRESS', startedAt: task.startedAt ?? new Date() },
    });
    const told = task.status === 'NEW' ? await overseers(task, req.user.id) : [];
    await notify(told, `Started: ${task.title}`, `${req.user.name} started working`, link(task.id));
    await logActivity(
        req.user.id,
        'task.started',
        `${req.user.name} ${task.status === 'NEW' ? 'started' : 'resumed'} "${task.title}"`,
        task.id,
        { notified: told },
    );
    res.json({ ok: true });
});

tasksRouter.post('/:id/stop', async (req, res) => {
    const task = await getVisibleTask(req.user, req.params.id);
    assertAssignee(req.user, task);
    if ((await stopTimers(req.user.id, task.id)) > 0) {
        await logActivity(req.user.id, 'task.paused', `${req.user.name} paused the timer on "${task.title}"`, task.id);
    }
    res.json({ ok: true });
});

tasksRouter.post('/:id/issues', async (req, res) => {
    const task = await getVisibleTask(req.user, req.params.id);
    assertAssignee(req.user, task);
    if (task.status === 'COMPLETED') throw badRequest('This task is already completed');
    const { description } = parse(z.object({ description: z.string().trim().min(1, 'Describe the issue') }), req.body);

    await stopTimers(req.user.id, task.id);
    const issue = await db.issue.create({ data: { taskId: task.id, reporterId: req.user.id, description } });
    await db.task.update({ where: { id: task.id }, data: { status: 'BLOCKED' } });
    const told = await overseers(task, req.user.id);
    await notify(told, `Blocked: ${task.title}`, `${req.user.name}: ${description}`, link(task.id));
    await logActivity(req.user.id, 'issue.reported', `${req.user.name} reported an issue on "${task.title}": ${description}`, task.id, {
        notified: told,
    });
    res.status(201).json(issue);
});

tasksRouter.post('/:id/issues/:issueId/resolve', async (req, res) => {
    const task = await getVisibleTask(req.user, req.params.id);
    if (!(await canManageTask(req.user, task))) throw forbidden('Only a manager, lead or the task creator can resolve issues');
    const { resolution } = parse(z.object({ resolution: z.string().default('') }), req.body);

    const issue = await db.issue.findFirst({ where: { id: req.params.issueId, taskId: task.id } });
    if (!issue) throw notFound('Issue not found');
    if (issue.status === 'RESOLVED') throw badRequest('This issue is already resolved');

    await db.issue.update({
        where: { id: issue.id },
        data: { status: 'RESOLVED', resolution, resolverId: req.user.id, resolvedAt: new Date() },
    });
    const stillOpen = await db.issue.count({ where: { taskId: task.id, status: 'OPEN' } });
    if (stillOpen === 0 && task.status === 'BLOCKED') {
        await db.task.update({ where: { id: task.id }, data: { status: 'IN_PROGRESS' } });
    }
    await logActivity(req.user.id, 'issue.resolved', `${req.user.name} resolved an issue on "${task.title}"`, task.id, {
        notified: [task.assigneeId],
    });
    await notify([task.assigneeId], `Issue resolved: ${task.title}`, resolution || 'You can continue working.', link(task.id));
    res.json({ ok: true });
});

/**
 * The assignee completes their task now. A manager, lead or the creator can also complete it on the assignee's
 * behalf, on an earlier date if the work was finished in the past.
 */
tasksRouter.post('/:id/complete', async (req, res) => {
    const task = await getVisibleTask(req.user, req.params.id);
    const byAssignee = task.assigneeId === req.user.id;
    if (!byAssignee && !(await canManageTask(req.user, task))) throw forbidden('Only the assignee or the people who oversee them can complete this task');
    if (task.status === 'COMPLETED') throw badRequest('This task is already completed');
    if (task.status === 'BLOCKED') throw badRequest('Resolve the open issue before completing this task');
    const body = parse(z.object({ finalNotes: z.string().default(''), completedAt: dateInput('the completion date').optional() }), req.body);

    let completedAt = new Date();
    if (byAssignee) {
        await stopTimers(req.user.id, task.id);
    } else {
        // Don't cut someone's live timer short behind their back, or book a completion before time still running.
        if (await db.timeLog.count({ where: { taskId: task.id, endedAt: null } })) {
            throw badRequest('The assignee\'s timer is running on this task. Ask them to pause it first.');
        }
        if (body.completedAt) {
            assertNotFuture(body.completedAt, 'The completion date');
            if (body.completedAt < task.createdAt) throw badRequest(`The completion date must be after the task was assigned (${fmtDate(task.createdAt)})`);
            const { last } = await loggedSpan(task.id);
            if (last && body.completedAt < last) throw badRequest(`The completion date must be after the last time entry (${fmtDate(last)})`);
            completedAt = body.completedAt;
        }
    }

    const done = await db.task.update({
        where: { id: task.id },
        data: { status: 'COMPLETED', completedAt, finalNotes: body.finalNotes, startedAt: task.startedAt ?? completedAt },
    });
    const spent = fmtSpan(done.totalSeconds);
    if (byAssignee) {
        const told = await overseers(task, req.user.id);
        await notify(told, `Completed: ${task.title}`, `${req.user.name} finished in ${spent}`, link(task.id));
        await logActivity(req.user.id, 'task.completed', `${req.user.name} completed "${task.title}" in ${spent}`, task.id, { notified: told });
    } else {
        const assignee = await db.user.findUnique({ where: { id: task.assigneeId }, select: { name: true } });
        const on = body.completedAt ? ` on ${fmtDate(completedAt)}` : '';
        const told = [task.assigneeId, ...(await overseers(task, req.user.id))];
        await notify(told, `Completed: ${task.title}`, `${req.user.name} marked it completed${on} (${spent})`, link(task.id));
        await logActivity(
            req.user.id,
            'task.completed',
            `${req.user.name} marked "${task.title}" completed${on} for ${assignee?.name ?? 'the assignee'} (${spent})`,
            task.id,
            { notified: told },
        );
    }
    res.json(done);
});

// ---- Manual time entries ----

tasksRouter.post('/:id/time-entries', async (req, res) => {
    const task = await getVisibleTask(req.user, req.params.id);
    // The assignee can add time they forgot to track; managers, leads and the task creator can add it for them.
    const byAssignee = task.assigneeId === req.user.id;
    if (!byAssignee && !(await canManageTask(req.user, task))) throw forbidden('Only the assignee or the people who oversee them can add time');
    const [entry] = checkEntries([parse(timeEntryInput, req.body)]);
    if (entry.startedAt < task.createdAt) {
        throw badRequest(
            `This entry starts before the task was assigned (${fmtDate(task.createdAt)}). ${
                byAssignee ? 'Ask your manager to set an earlier "Assigned on" date first.' : 'Edit the task and set an earlier "Assigned on" date first.'
            }`,
        );
    }
    if (task.completedAt && entry.endedAt > task.completedAt) {
        throw badRequest(
            `This entry ends after the task was completed (${fmtDate(task.completedAt)}). ${byAssignee ? 'Ask your manager to change the completion date first.' : 'Edit the completion date first.'}`,
        );
    }
    await assertNoOverlap(task.assigneeId, [entry]);

    const [log] = await db.$transaction([
        db.timeLog.create({
            data: {
                taskId: task.id,
                userId: task.assigneeId,
                addedById: req.user.id,
                manual: true,
                startedAt: entry.startedAt,
                endedAt: entry.endedAt,
                seconds: entry.seconds,
                note: entry.note,
            },
        }),
        db.task.update({
            where: { id: task.id },
            data: {
                totalSeconds: { increment: entry.seconds },
                startedAt: !task.startedAt || entry.startedAt < task.startedAt ? entry.startedAt : undefined,
                status: task.status === 'NEW' ? 'IN_PROGRESS' : undefined,
            },
        }),
    ]);
    const message = `${req.user.name} added ${fmtSpan(entry.seconds)} to "${task.title}" (${fmtDate(entry.startedAt)} – ${fmtDate(entry.endedAt)})${entry.note ? `: ${entry.note}` : ''}`;
    // Manual time is always visible to the other side: the assignee hears about time added for them,
    // and their creator, lead and manager hear about time the assignee added themselves.
    const told = byAssignee ? await overseers(task, req.user.id) : [task.assigneeId];
    await logActivity(req.user.id, 'task.time_added', message, task.id, { notified: told });
    await notify(told, `Time added: ${task.title}`, message, link(task.id));
    res.status(201).json(log);
});

tasksRouter.delete('/:id/time-entries/:logId', async (req, res) => {
    const task = await getVisibleTask(req.user, req.params.id);
    const byAssignee = task.assigneeId === req.user.id;
    const manager = !byAssignee && (await canManageTask(req.user, task));
    if (!byAssignee && !manager) throw forbidden('Only the assignee or the people who oversee them can remove time');
    const log = await db.timeLog.findFirst({ where: { id: req.params.logId, taskId: task.id } });
    if (!log) throw notFound('Time entry not found');
    if (!log.manual) throw badRequest('Only manually added time can be removed. Time tracked with the timer is kept as recorded.');
    // Assignees can take back their own entries, but not time a manager recorded for them.
    if (byAssignee && log.addedById !== req.user.id) throw forbidden('This time was added by someone else. Ask them or your manager to remove it.');

    await db.$transaction(async (tx) => {
        await tx.timeLog.delete({ where: { id: log.id } });
        const rest = await tx.timeLog.aggregate({ where: { taskId: task.id }, _min: { startedAt: true }, _count: true });
        // A task that only ever had this manual entry goes back to New, as if the time had never been added.
        const backToNew = rest._count === 0 && task.status === 'IN_PROGRESS';
        const updated = await tx.task.update({
            where: { id: task.id },
            data: {
                totalSeconds: { decrement: log.seconds },
                startedAt: backToNew ? null : (rest._min.startedAt ?? task.startedAt),
                status: backToNew ? 'NEW' : undefined,
            },
        });
        if (updated.totalSeconds < 0) await tx.task.update({ where: { id: task.id }, data: { totalSeconds: 0 } });
    });
    const message = `${req.user.name} removed ${fmtSpan(log.seconds)} from "${task.title}" (${fmtDate(log.startedAt)} – ${fmtDate(log.endedAt ?? log.startedAt)})`;
    const told = byAssignee ? await overseers(task, req.user.id) : [task.assigneeId];
    await logActivity(req.user.id, 'task.time_removed', message, task.id, { notified: told });
    await notify(told, `Time removed: ${task.title}`, message, link(task.id));
    res.json({ ok: true });
});

tasksRouter.post('/:id/reopen', async (req, res) => {
    const task = await getVisibleTask(req.user, req.params.id);
    if (!(await canManageTask(req.user, task))) throw forbidden();
    if (task.status !== 'COMPLETED') throw badRequest('Only completed tasks can be reopened');
    await db.task.update({ where: { id: task.id }, data: { status: 'IN_PROGRESS', completedAt: null } });
    await logActivity(req.user.id, 'task.reopened', `${req.user.name} reopened "${task.title}"`, task.id, { notified: [task.assigneeId] });
    await notify([task.assigneeId], `Reopened: ${task.title}`, `Reopened by ${req.user.name}`, link(task.id));
    res.json({ ok: true });
});
