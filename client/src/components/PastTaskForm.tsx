import { useState, type FormEvent } from 'react';
import { api, MAX_UPLOAD_MB, uploadFiles, useApi } from '../lib/api';
import { formatDuration, PRIORITY_LABEL, ROLE_LABEL } from '../lib/format';
import type { AssignableUser, Client, Priority, Project } from '../lib/types';
import { Button, ErrorText, errorMessage, Field, Icon, Modal } from './ui';

interface SessionRow {
    date: string; // YYYY-MM-DD
    start: string; // HH:MM
    end: string; // HH:MM
}

const today = () => new Date().toLocaleDateString('en-CA');
const toDate = (date: string, time: string) => new Date(`${date}T${time}`);

/** Seconds a session row covers, or null while it is incomplete or invalid. */
function rowSeconds(row: SessionRow) {
    if (!row.date || !row.start || !row.end) return null;
    const seconds = (toDate(row.date, row.end).getTime() - toDate(row.date, row.start).getTime()) / 1000;
    return seconds > 0 ? seconds : null;
}

/** Record work that was already done in an earlier day or month, as a completed task with its time. */
export function PastTaskForm({ onClose, onSaved }: { onClose: () => void; onSaved: (id: string) => void }) {
    const { data: people } = useApi<AssignableUser[]>('/users/assignable');
    const { data: clients } = useApi<Client[]>('/clients');
    const { data: projects } = useApi<Project[]>('/projects');

    const [form, setForm] = useState({
        title: '',
        description: '',
        finalNotes: '',
        assigneeId: '',
        priority: 'MEDIUM' as Priority,
        clientId: '',
        projectId: '',
    });
    const [sessions, setSessions] = useState<SessionRow[]>([{ date: '', start: '09:00', end: '17:00' }]);
    const [files, setFiles] = useState<File[]>([]);
    const [error, setError] = useState<string>();
    const [saving, setSaving] = useState(false);

    const set = <K extends keyof typeof form>(key: K, value: (typeof form)[K]) => setForm((f) => ({ ...f, [key]: value }));
    const setRow = (i: number, patch: Partial<SessionRow>) => setSessions((rows) => rows.map((r, j) => (j === i ? { ...r, ...patch } : r)));
    const addRow = () => setSessions((rows) => [...rows, { ...(rows[rows.length - 1] ?? { date: '', start: '09:00', end: '17:00' }) }]);
    const removeRow = (i: number) => setSessions((rows) => rows.filter((_, j) => j !== i));

    const visibleProjects = (projects ?? []).filter((p) => !form.clientId || p.clientId === form.clientId);
    const total = sessions.reduce((sum, r) => sum + (rowSeconds(r) ?? 0), 0);

    const submit = async (e: FormEvent) => {
        e.preventDefault();
        setError(undefined);
        const bad = sessions.findIndex((r) => rowSeconds(r) === null);
        if (bad >= 0) {
            setError(`Session ${bad + 1}: choose a date, and an end time after the start time.`);
            return;
        }
        setSaving(true);
        try {
            const saved = await api<{ id: string }>('/tasks/past', {
                body: {
                    ...form,
                    clientId: form.clientId || null,
                    projectId: form.projectId || null,
                    sessions: sessions.map((r) => ({
                        start: toDate(r.date, r.start).toISOString(),
                        end: toDate(r.date, r.end).toISOString(),
                    })),
                },
            });
            await uploadFiles(files, { taskId: saved.id });
            onSaved(saved.id);
        } catch (err) {
            setError(errorMessage(err));
            setSaving(false);
        }
    };

    return (
        <Modal title="Add past completed work" onClose={onClose} wide>
            <form onSubmit={submit} className="space-y-4">
                <p className="text-sm text-slate-500">
                    For work already done in an earlier day or month. It is saved as a completed task on the dates you enter, so it
                    appears in that month's reports.
                </p>
                <Field label="Title">
                    <input className="input" required autoFocus value={form.title} onChange={(e) => set('title', e.target.value)} />
                </Field>
                <div className="grid gap-4 sm:grid-cols-2">
                    <Field label="Done by">
                        <select className="input" required value={form.assigneeId} onChange={(e) => set('assigneeId', e.target.value)}>
                            <option value="">Choose a person…</option>
                            {people?.map((p) => (
                                <option key={p.id} value={p.id}>
                                    {p.name} · {ROLE_LABEL[p.role]}
                                </option>
                            ))}
                        </select>
                    </Field>
                    <Field label="Priority">
                        <select className="input" value={form.priority} onChange={(e) => set('priority', e.target.value as Priority)}>
                            {Object.entries(PRIORITY_LABEL).map(([v, l]) => (
                                <option key={v} value={v}>
                                    {l}
                                </option>
                            ))}
                        </select>
                    </Field>
                    <Field label="Client">
                        <select
                            className="input"
                            value={form.clientId}
                            onChange={(e) => setForm((f) => ({ ...f, clientId: e.target.value, projectId: '' }))}
                        >
                            <option value="">No client</option>
                            {clients?.map((c) => (
                                <option key={c.id} value={c.id}>
                                    {c.name}
                                </option>
                            ))}
                        </select>
                    </Field>
                    <Field label="Project">
                        <select className="input" value={form.projectId} onChange={(e) => set('projectId', e.target.value)}>
                            <option value="">No project</option>
                            {visibleProjects.map((p) => (
                                <option key={p.id} value={p.id}>
                                    {p.name}
                                </option>
                            ))}
                        </select>
                    </Field>
                </div>

                <div>
                    <div className="mb-1.5 flex items-center justify-between">
                        <span className="text-sm font-medium text-slate-700">Time worked</span>
                        <span className="text-sm text-slate-500">
                            Total: <strong className="text-slate-800">{formatDuration(total)}</strong>
                        </span>
                    </div>
                    <div className="space-y-2">
                        {sessions.map((row, i) => (
                            <div key={i} className="flex flex-wrap items-center gap-2">
                                <input
                                    type="date"
                                    className="input w-auto"
                                    required
                                    max={today()}
                                    aria-label={`Session ${i + 1} date`}
                                    value={row.date}
                                    onChange={(e) => setRow(i, { date: e.target.value })}
                                />
                                <input
                                    type="time"
                                    className="input w-auto"
                                    required
                                    aria-label={`Session ${i + 1} start`}
                                    value={row.start}
                                    onChange={(e) => setRow(i, { start: e.target.value })}
                                />
                                <span className="text-slate-400">to</span>
                                <input
                                    type="time"
                                    className="input w-auto"
                                    required
                                    aria-label={`Session ${i + 1} end`}
                                    value={row.end}
                                    onChange={(e) => setRow(i, { end: e.target.value })}
                                />
                                <span className="w-16 text-sm text-slate-500">{formatDuration(rowSeconds(row) ?? 0)}</span>
                                {sessions.length > 1 && (
                                    <Button variant="ghost" size="sm" aria-label={`Remove session ${i + 1}`} onClick={() => removeRow(i)}>
                                        <Icon name="trash" />
                                    </Button>
                                )}
                            </div>
                        ))}
                    </div>
                    <Button variant="secondary" size="sm" className="mt-2" onClick={addRow}>
                        <Icon name="plus" /> Add another session
                    </Button>
                </div>

                <Field label="Description">
                    <textarea className="input min-h-20" value={form.description} onChange={(e) => set('description', e.target.value)} />
                </Field>
                <Field label="Completion notes" hint="What was done, as the final notes of the task">
                    <textarea className="input min-h-16" value={form.finalNotes} onChange={(e) => set('finalNotes', e.target.value)} />
                </Field>
                <Field label="Attachments" hint={`Up to 10 files, ${MAX_UPLOAD_MB} MB each`}>
                    <input
                        type="file"
                        multiple
                        className="block w-full text-sm text-slate-500 file:mr-3 file:rounded-lg file:border-0 file:bg-slate-100 file:px-3 file:py-2 file:text-sm file:font-medium file:text-slate-700 hover:file:bg-slate-200"
                        onChange={(e) => setFiles([...(e.target.files ?? [])])}
                    />
                </Field>
                <ErrorText>{error}</ErrorText>
                <div className="flex justify-end gap-2 pt-2">
                    <Button variant="secondary" onClick={onClose}>
                        Cancel
                    </Button>
                    <Button type="submit" disabled={saving}>
                        {saving ? 'Saving…' : 'Save completed task'}
                    </Button>
                </div>
            </form>
        </Modal>
    );
}
