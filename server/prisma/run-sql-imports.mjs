// Vercel build: runs every scripts/*.sql file (data imports) against the Postgres database.
// Each import skips the parts it has already loaded, so running them on every deploy is safe.
// Does nothing on a local SQLite install.
import fs from 'node:fs';
import path from 'node:path';
import { spawnSync } from 'node:child_process';
import { createRequire } from 'node:module';
import { fileURLToPath } from 'node:url';

const url = process.env.DATABASE_URL_UNPOOLED || process.env.DATABASE_URL || '';
if (!/^postgres(ql)?:\/\//.test(url)) {
    console.log('SQL imports: no Postgres database configured, skipped.');
    process.exit(0);
}

const scriptsDir = fileURLToPath(new URL('../../scripts/', import.meta.url));
const files = fs.existsSync(scriptsDir) ? fs.readdirSync(scriptsDir).filter((f) => f.endsWith('.sql')).sort() : [];
const prismaCli = createRequire(import.meta.url).resolve('prisma/build/index.js');

for (const file of files) {
    console.log(`SQL imports: running ${file}`);
    const result = spawnSync(process.execPath, [prismaCli, 'db', 'execute', '--url', url, '--file', path.join(scriptsDir, file)], {
        stdio: 'inherit',
    });
    if (result.status !== 0) {
        console.error(`SQL imports: ${file} failed.`);
        process.exit(result.status ?? 1);
    }
}
console.log(`SQL imports: ${files.length} file(s) done.`);
