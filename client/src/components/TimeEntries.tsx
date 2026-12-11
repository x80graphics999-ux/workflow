import { useState, type FormEvent } from 'react';
import { api } from '../lib/api';
import { formatDuration } from '../lib/format';
import { Button, ErrorText, errorMessage, Field, Icon, Modal } from './ui';

/**
 * A time entry as typed in a form: a calendar day plus start and stop times.
 * `nextDay` marks work that ran past midnight; it is only set by typing the hours worked, never guessed.
 */
export interface EntryDraft {
    date: string; // yyyy-mm-dd
    from: string; // hh:mm
    to: string; // hh:mm
    note: string;
    nextDay?: boolean;
}

export const emptyEntry = (): EntryDraft => ({ date: '', from: '09:00', to: '17:00', note: '' });

/** Today as yyyy-mm-dd in the browser's time zone, for the `max` of date inputs. */
export function todayInput() {
    const d = new Date();
    return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`;
}

const isBlank = (e: EntryDraft) => !e.date && !e.note;
const pad = (n: number) => String(n).padStart(2, '0');
const toMinutes = (hhmm: string) => {
    const [h, m] = hhmm.split(':').map(Number);
    return h * 60 + m;
};

/** Start and stop as dates, or null while the row is incomplete. */
function range(e: EntryDraft) {
    if (!e.date || !e.from || !e.to) return null;
    const start = new Date(`${e.date}T${e.from}`);
    const end = new Date(`${e.date}T${e.to}`);
    if (e.nextDay) end.setDate(end.getDate() + 1);
    return { start, end };
}

/** Seconds covered by the entry, or 0 while it is incomplete or stops before it starts. */
export function entrySeconds(e: EntryDraft) {
    const r = range(e);
    if (!r) return 0;
    const ms = r.end.getTime() - r.start.getTime();
    return ms > 0 ? Math.round(ms / 1000) : 0;
}

/** What is wrong with a filled-in row, shown under it while typing; undefined when it is fine or still empty. */
export function entryProblem(e: EntryDraft): string | undefined {
    const r = range(e);
    if (!r) return undefined;
    if (r.end <= r.start) {
        return `Stop (${e.to}) is not after start (${e.from}). For afternoon times use 24-hour or PM, e.g. 17:00 or 5:00 PM, or type the hours worked in Hours.`;
    }
    if (r.end.getTime() > Date.now()) return 'This stops in the future.';
    return undefined;
}

/** Reads hours worked: "2:30", "2.5", "2h30", "2h", "45m" or "150m". Returns minutes, or null. */
export function parseHours(text: string): number | null {
    const s = text.trim().toLowerCase().replace(/\s+/g, '');
    if (!s) return null;
    let m = s.match(/^(\d{1,2}):(\d{2})$/) ?? s.match(/^(\d{1,2})h(?:(\d{1,2})m?)?$/);
    if (m) return +m[1] * 60 + +(m[2] ?? 0);
    if ((m = s.match(/^(\d{1,4})m(in)?$/))) return +m[1];
    if (/^\d{1,2}([.,]\d+)?$/.test(s)) return Math.round(parseFloat(s.replace(',', '.')) * 60);
    return null;
}

const describe = (e: EntryDraft, i: number) => `Time entry ${i + 1}${e.date ? ` (${e.date})` : ''}`;

/**
 * Turns drafts into what the API expects, skipping untouched rows.
 * Throws a readable message for the first row that is incomplete or inconsistent.
 */
export function entriesForApi(drafts: EntryDraft[]) {
    return drafts
        .map((e, i) => ({ e, i }))
        .filter(({ e }) => !isBlank(e))
        .map(({ e, i }) => {
            if (!e.date || !e.from || !e.to) throw new Error(`${describe(e, i)}: enter the date, start and stop time`);
            const problem = entryProblem(e);
            if (problem) throw new Error(`${describe(e, i)}: ${problem}`);
            const r = range(e)!;
            return { startedAt: r.start.toISOString(), endedAt: r.end.toISOString(), note: e.note.trim() };
        });
}

/** One editable row: date, start, stop, hours (fills in stop), optional note. */
export function EntryRow({
    entry,
    onChange,
    onRemove,
}: {
    entry: EntryDraft;
    onChange: (entry: EntryDraft) => void;
    onRemove?: () => void;
}) {
    const seconds = entrySeconds(entry);
    const problem = entryProblem(entry);
    // The hours box shows the row's length, and while being typed in keeps exactly what was typed.
    const [hoursText, setHoursText] = useState<string | null>(null);
    const shownHours = hoursText ?? (seconds ? `${Math.floor(seconds / 3600)}:${pad(Math.floor((seconds % 3600) / 60))}` : '');
    const hoursInvalid = hoursText !== null && hoursText.trim() !== '' && (parseHours(hoursText) ?? 0) <= 0;

    const typeHours = (text: string) => {
        setHoursText(text);
        const mins = parseHours(text);
        if (!mins || mins <= 0 || mins > 24 * 60 || !entry.from) return;
        const end = toMinutes(entry.from) + mins;
        onChange({ ...entry, to: `${pad(Math.floor(end / 60) % 24)}:${pad(end % 60)}`, nextDay: end >= 24 * 60 });
    };

    return (
        <div className={`rounded-lg p-2 ${problem ? 'bg-rose-50 ring-1 ring-rose-200' : 'bg-white ring-1 ring-slate-200'}`}>
            <div className="grid grid-cols-2 items-end gap-2 sm:grid-cols-[minmax(0,1.5fr)_minmax(0,1fr)_minmax(0,1fr)_minmax(0,0.8fr)_auto]">
                <Field label="Date">
                    <input type="date" className="input" max={todayInput()} value={entry.date} onChange={(e) => onChange({ ...entry, date: e.target.value })} />
                </Field>
                <Field label="Start">
                    <input type="time" className="input" value={entry.from} onChange={(e) => onChange({ ...entry, from: e.target.value })} />
                </Field>
                <Field label={entry.nextDay ? 'Stop (+1 day)' : 'Stop'}>
                    <input
                        type="time"
                        className="input"
                        value={entry.to}
                        // Typing a stop time means the same day again; only Hours can carry work past midnight.
                        onChange={(e) => onChange({ ...entry, to: e.target.value, nextDay: false })}
                    />
                </Field>
                <Field label="Hours">
                    <input
                        className={`input ${hoursInvalid ? 'border-rose-400' : ''}`}
                        inputMode="decimal"
                        placeholder="2:30"
                        title="Hours worked, e.g. 2:30 or 2.5. Fills in the stop time."
                        value={shownHours}
                        onChange={(e) => typeHours(e.target.value)}
                        onBlur={() => setHoursText(null)}
                    />
                </Field>
                <div className="flex h-10 items-center justify-end">
                    {onRemove && (
                        <button type="button" className="p-1 text-slate-400 hover:text-rose-600" aria-label="Remove this day" onClick={onRemove}>
                            <Icon name="trash" />
                        </button>
                    )}
                </div>
            </div>
            <input
                className="input mt-2"
                placeholder="Note (optional): what was done"
                aria-label="Note"
                value={entry.note}
                onChange={(e) => onChange({ ...entry, note: e.target.value })}
            />
            {problem && <p className="mt-1.5 text-xs text-rose-700">{problem}</p>}
        </div>
    );
}

/** A list of entry rows with an "Add another day" button and a running total. */
export function EntryList({ entries, onChange }: { entries: EntryDraft[]; onChange: (entries: EntryDraft[]) => void }) {
    const total = entries.reduce((n, e) => n + entrySeconds(e), 0);
    return (
        <div className="space-y-3">
            {entries.map((entry, i) => (
                <EntryRow
                    key={i}
                    entry={entry}
                    onChange={(next) => onChange(entries.map((e, j) => (j === i ? next : e)))}
                    onRemove={entries.length > 1 ? () => onChange(entries.filter((_, j) => j !== i)) : undefined}
                />
            ))}
            <div className="flex items-center justify-between">
                <Button
                    variant="secondary"
                    size="sm"
                    // A new row starts on the day after the previous one, which suits filling in a run of working days.
                    onClick={() => {
                        const last = entries.at(-1);
                        const next = emptyEntry();
                        if (last?.date) {
                            const d = new Date(`${last.date}T12:00`);
                            d.setDate(d.getDate() + 1);
                            const iso = `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`;
                            if (iso <= todayInput()) next.date = iso;
                            next.from = last.from;
                            next.to = last.to;
                            next.nextDay = last.nextDay;
                        }
                        onChange([...entries, next]);
                    }}
                >
                    <Icon name="plus" /> Add another day
                </Button>
                <span className="text-sm text-slate-500">
                    Total <b className="font-semibold text-slate-800 tabular-nums">{formatDuration(total)}</b>
                </span>
            </div>
        </div>
    );
}

/** Lets the assignee, or a manager, lead or the task creator, add time worked on earlier days to a task. */
export function AddTimeDialog({ taskId, assigneeName, onClose, onSaved }: { taskId: string; assigneeName: string; onClose: () => void; onSaved: () => void }) {
    const [entries, setEntries] = useState<EntryDraft[]>([emptyEntry()]);
    const [error, setError] = useState<string>();
    const [saving, setSaving] = useState(false);
    const [saved, setSaved] = useState(0);

    const submit = async (e: FormEvent) => {
        e.preventDefault();
        setError(undefined);
        let body: ReturnType<typeof entriesForApi>;
        try {
            body = entriesForApi(entries);
            if (body.length === 0) throw new Error('Enter at least one time entry');
        } catch (err) {
            setError(errorMessage(err));
            return;
        }
        setSaving(true);
        // Entries are saved one by one; ones that succeed are removed from the form, so a retry never adds them twice.
        let done = 0;
        try {
            for (const entry of body) {
                await api(`/tasks/${taskId}/time-entries`, { body: entry });
                done++;
            }
            onSaved();
        } catch (err) {
            const kept = entries.filter((x) => !isBlank(x)).slice(done);
            setEntries(kept.length ? kept : [emptyEntry()]);
            setSaved((n) => n + done);
            setError(errorMessage(err));
            setSaving(false);
        }
    };

    return (
        <Modal title="Add time worked" onClose={saved ? onSaved : onClose} wide>
            <form onSubmit={submit} className="space-y-4">
                <p className="text-sm text-slate-500">
                    Record time {assigneeName} worked on this task, for example work done when the timer wasn't running. It is recorded in the task's work history. Entries can't overlap time
                    already logged and can't be in the future.
                </p>
                <EntryList entries={entries} onChange={setEntries} />
                {saved > 0 && (
                    <p className="rounded-lg bg-emerald-50 px-3 py-2 text-sm text-emerald-800">
                        {saved} {saved === 1 ? 'entry was' : 'entries were'} saved. Fix the one below and try again.
                    </p>
                )}
                <ErrorText>{error}</ErrorText>
                <div className="flex justify-end gap-2">
                    <Button variant="secondary" onClick={saved ? onSaved : onClose}>
                        {saved ? 'Close' : 'Cancel'}
                    </Button>
                    <Button type="submit" disabled={saving}>
                        {saving ? 'Saving…' : 'Add time'}
                    </Button>
                </div>
            </form>
        </Modal>
    );
}
