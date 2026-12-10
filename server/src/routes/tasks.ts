import type { Prisma } from '@prisma/client';
import { Router } from 'express';
import { z } from 'zod';
import { isManagerRole, type AuthUser } from '../auth.js';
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
            timeLogs: { include: { user: { select: { id: true, name: true } } }, orderBy: { startedAt: 'desc' } },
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

tasksRouter.post('/', async (req, res) => {
    const data = parse(taskInput, req.body);
    await assertCanAssign(req.user, data.assigneeId);
    const assignee = await db.user.findUniqueOrThrow({ where: { id: data.assigneeId } });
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
        },
    });
    await logActivity(req.user.id, 'task.assigned', `${req.user.name} assigned "${task.title}" to ${assignee.name}`, task.id, {
        notified: [assignee.id],
    });
    await notify([assignee.id], `New task: ${task.title}`, `Assigned by ${req.user.name}`, link(task.id));
    res.status(201).json(task);
});

// ---- Past work: a task that was already done, recorded later by an admin or manager ----

const MAX_SESSION_SECONDS = 24 * 3600;

const pastTaskInput = taskInput.omit({ dueDate: true }).extend({
    finalNotes: z.string().default(''),
    sessions: z
        .array(z.object({ start: z.string().min(1), end: z.string().min(1) }))
        .min(1, 'Add at least one work session')
        .max(100, 'At most 100 work sessions per task'),
});

const formatHours = (seconds: number) => `${Math.floor(seconds / 3600)}h ${String(Math.floor((seconds % 3600) / 60)).padStart(2, '0')}m`;

tasksRouter.post('/past', async (req, res) => {
    if (req.user.role !== 'ADMIN' && !isManagerRole(req.user.role)) {
        throw forbidden('Only an admin or a manager can record past work');
    }
    const data = parse(pastTaskInput, req.body);
    await assertCanAssign(req.user, data.assigneeId);
    const assignee = await db.user.findUniqueOrThrow({ where: { id: data.assigneeId } });

    const now = Date.now();
    const sessions = data.sessions
        .map((s, i) => {
            const start = new Date(s.start);
            const end = new Date(s.end);
            const n = `Session ${i + 1}`;
            if (Number.isNaN(start.getTime()) || Number.isNaN(end.getTime())) throw badRequest(`${n}: enter a valid date and time`);
            if (end <= start) throw badRequest(`${n}: the end time must be after the start time`);
            if (end.getTime() > now) throw badRequest(`${n}: past work cannot end in the future`);
            const seconds = Math.round((end.getTime() - start.getTime()) / 1000);
            if (seconds > MAX_SESSION_SECONDS) throw badRequest(`${n}: a session cannot be longer than 24 hours`);
            return { start, end, seconds };
        })
        .sort((a, b) => a.start.getTime() - b.start.getTime());
    for (let i = 1; i < sessions.length; i++) {
        if (sessions[i].start < sessions[i - 1].end) throw badRequest('Work sessions overlap: one person works one session at a time');
    }

    const first = sessions[0].start;
    const last = sessions[sessions.length - 1].end;
    const totalSeconds = sessions.reduce((sum, s) => sum + s.seconds, 0);

    // Dated when the work happened, so reports and filters put it in the right month.
    const task = await db.task.create({
        data: {
            title: data.title,
            description: data.description,
            notes: data.notes,
            finalNotes: data.finalNotes,
            priority: data.priority,
            status: 'COMPLETED',
            createdAt: first,
            startedAt: first,
            completedAt: last,
            totalSeconds,
            assigneeId: assignee.id,
            teamId: assignee.teamId,
            creatorId: req.user.id,
            clientId: data.clientId || null,
            projectId: data.projectId || null,
            timeLogs: {
                create: sessions.map((s) => ({ userId: assignee.id, startedAt: s.start, endedAt: s.end, seconds: s.seconds })),
            },
        },
    });

    // The history entry is dated now: it records who entered the work, and when.
    const day = (d: Date) => d.toLocaleDateString('en-CA'); // YYYY-MM-DD in the server's time zone
    const when = day(first) === day(last) ? day(first) : `${day(first)} – ${day(last)}`;
    const message = `${req.user.name} recorded past work "${task.title}" for ${assignee.name}: ${formatHours(totalSeconds)} on ${when}`;
    const told = assignee.id === req.user.id ? [] : [assignee.id];
    await logActivity(req.user.id, 'task.recorded', message, task.id, { notified: told });
    await notify(told, `Past work recorded: ${task.title}`, `${formatHours(totalSeconds)}, recorded by ${req.user.name}`, link(task.id), {
        email: false,
    });
    res.status(201).json(task);
});

tasksRouter.patch('/:id', async (req, res) => {
    const task = await getVisibleTask(req.user, req.params.id);
    if (!(await canManageTask(req.user, task))) throw forbidden('Only the person who assigned this task can edit it');
    const data = parse(taskInput.partial(), req.body);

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
        },
    });
    await logActivity(req.user.id, 'task.updated', `${req.user.name} updated "${task.title}"`, task.id);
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

tasksRouter.post('/:id/complete', async (req, res) => {
    const task = await getVisibleTask(req.user, req.params.id);
    assertAssignee(req.user, task);
    if (task.status === 'COMPLETED') throw badRequest('This task is already completed');
    if (task.status === 'BLOCKED') throw badRequest('Resolve the open issue before completing this task');
    const { finalNotes } = parse(z.object({ finalNotes: z.string().default('') }), req.body);

    await stopTimers(req.user.id, task.id);
    const done = await db.task.update({
        where: { id: task.id },
        data: { status: 'COMPLETED', completedAt: new Date(), finalNotes, startedAt: task.startedAt ?? new Date() },
    });
    const h = Math.floor(done.totalSeconds / 3600);
    const m = Math.floor((done.totalSeconds % 3600) / 60);
    const told = await overseers(task, req.user.id);
    await notify(told, `Completed: ${task.title}`, `${req.user.name} finished in ${h}h ${m}m`, link(task.id));
    await logActivity(req.user.id, 'task.completed', `${req.user.name} completed "${task.title}" in ${h}h ${m}m`, task.id, { notified: told });
    res.json(done);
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
