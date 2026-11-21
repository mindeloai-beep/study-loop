import { test } from 'node:test';
import assert from 'node:assert';
import { spawnSync } from 'node:child_process';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { SESSION_NAME, checkNotes } from './check-notes.mjs';

const here = path.dirname(fileURLToPath(import.meta.url));
const valid = path.join(here, 'fixtures', 'notes', "My Vault (Test's)", 'Learning');
const ideas = (root) => path.join(root, 'postgres-grants', 'ideas');
const TAUGHT = 'Column privileges are checked per named column.md';
const KNOWN = 'Privilege checks run before row-level security.md';
const AUTH = 'What does auth.uid() return-.md';

// Copies the valid fixture to a temp folder, applies one change, returns the problems.
function mutate(change) {
  const root = fs.mkdtempSync(path.join(os.tmpdir(), 'study-loop-notes-'));
  try {
    fs.cpSync(valid, root, { recursive: true });
    change(root);
    return checkNotes(root);
  } finally {
    fs.rmSync(root, { recursive: true, force: true });
  }
}
const edit = (file, fn) => fs.writeFileSync(file, fn(fs.readFileSync(file, 'utf8')));
const write = (file, text) => {
  fs.mkdirSync(path.dirname(file), { recursive: true });
  fs.writeFileSync(file, text);
};
// Asserts exactly one problem, that it names the file, and that it matches the pattern.
function one(problems, file, pattern) {
  assert.strictEqual(problems.length, 1, problems.join('\n'));
  assert.ok(problems[0].includes(file), problems[0]);
  assert.match(problems[0], pattern);
}

test('valid folder has no problems', () => {
  assert.deepStrictEqual(checkNotes(valid), []);
});

test('rule 1 wrong topic', () => {
  one(mutate((r) => edit(path.join(ideas(r), TAUGHT), (t) => t.replace('topic: postgres-grants', 'topic: other'))), TAUGHT, /topic/);
});

test('rule 2 known and scheduled', () => {
  one(mutate((r) => edit(path.join(ideas(r), KNOWN), (t) => t.replace('known: true', 'known: true\nnext_practice: 2026-10-26'))), KNOWN, /known/);
});

test('rule 2 bad date', () => {
  one(mutate((r) => edit(path.join(ideas(r), TAUGHT), (t) => t.replace('2026-10-26', '2026-13-40'))), TAUGHT, /next_practice/);
});

test('rule 3 broken link', () => {
  one(mutate((r) => fs.appendFileSync(path.join(ideas(r), TAUGHT), '\n[[Nothing here]]\n')), TAUGHT, /Nothing here/);
});

test('rule 3 ignores links inside code', () => {
  const out = mutate((r) => fs.appendFileSync(path.join(ideas(r), TAUGHT), '\nUse `[[1,2]]` here.\n```\n[[wiki]]\n```\n'));
  assert.deepStrictEqual(out, []);
});

test('rule 4 duplicate title', () => {
  const out = mutate((r) => {
    const copy = path.join(r, 'other-topic', 'ideas', KNOWN);
    write(copy, fs.readFileSync(path.join(ideas(r), KNOWN), 'utf8').replace('topic: postgres-grants', 'topic: other-topic'));
  });
  one(out, KNOWN, /duplicate/);
});

test('rule 5 illegal character', () => {
  // Windows cannot create a file name with "?", so the test uses "#", which is also illegal.
  const name = 'Another claim #1.md';
  one(mutate((r) => fs.copyFileSync(path.join(ideas(r), KNOWN), path.join(ideas(r), name))), name, /illegal/);
});

test('rule 5 caps the name at 100 characters before the extension', () => {
  const diagrams = (r) => path.join(r, 'postgres-grants', 'diagrams');
  assert.deepStrictEqual(mutate((r) => write(path.join(diagrams(r), `${'a'.repeat(100)}.svg`), '<svg/>')), []);
  one(mutate((r) => write(path.join(diagrams(r), `${'a'.repeat(101)}.svg`), '<svg/>')), 'aaaa', /illegal/);
});

test('rule 6 session link outside sessions', () => {
  const out = mutate((r) => edit(path.join(ideas(r), TAUGHT), (t) => t.replace('[[2026-10-25 postgres-grants]]', '[[Privilege checks run before row-level security]]')));
  one(out, TAUGHT, /sessions/);
});

test('rule 6 block-list sessions form', () => {
  const block = (link) => (t) => t.replace(/sessions: .*/, `sessions:\n  - "[[${link}]]"`);
  assert.deepStrictEqual(mutate((r) => edit(path.join(ideas(r), TAUGHT), block('2026-10-25 postgres-grants'))), []);
  one(mutate((r) => edit(path.join(ideas(r), TAUGHT), block('Privilege checks run before row-level security'))), TAUGHT, /sessions/);
  one(mutate((r) => edit(path.join(ideas(r), TAUGHT), block('Missing session'))), TAUGHT, /Missing session/);
});

test('frontmatter accepts quoted values and a BOM', () => {
  const out = mutate((r) => {
    edit(path.join(ideas(r), TAUGHT), (t) => `\uFEFF${t.replace('topic: postgres-grants', 'topic: "postgres-grants"').replace('type: idea', "type: 'idea'")}`);
    edit(path.join(ideas(r), KNOWN), (t) => t.replace('known: true', 'known: "true"'));
  });
  assert.deepStrictEqual(out, []);
});

test('rule 7 missing next to learn', () => {
  one(mutate((r) => fs.rmSync(path.join(r, 'Next to learn.md'))), 'Next to learn', /Next to learn/);
});

test('rule 8 empty claim', () => {
  one(mutate((r) => edit(path.join(ideas(r), KNOWN), (t) => t.replace(/\n---\n[\s\S]*$/, '\n---\n'))), KNOWN, /claim/);
});

test('format: type must be idea', () => {
  one(mutate((r) => edit(path.join(ideas(r), TAUGHT), (t) => t.replace('type: idea', 'type: note'))), TAUGHT, /type/);
});

test('format: sessions key is required', () => {
  one(mutate((r) => edit(path.join(ideas(r), KNOWN), (t) => t.replace(/sessions: .*\n/, ''))), KNOWN, /sessions/);
});

test('format: idea note needs frontmatter', () => {
  one(mutate((r) => write(path.join(ideas(r), KNOWN), 'A claim with no frontmatter.\n')), KNOWN, /no frontmatter/);
});

test('format: topic folder is lowercase with hyphens', () => {
  const out = mutate((r) => {
    for (const n of [TAUGHT, KNOWN, AUTH]) edit(path.join(ideas(r), n), (t) => t.replace('topic: postgres-grants', 'topic: Postgres-Grants'));
    fs.renameSync(path.join(r, 'postgres-grants'), path.join(r, 'Postgres-Grants'));
  });
  one(out, 'Postgres-Grants', /lowercase/);
});

test('format: idea note outside ideas is misplaced', () => {
  const name = 'Stray idea.md';
  one(mutate((r) => fs.copyFileSync(path.join(ideas(r), KNOWN), path.join(r, 'postgres-grants', 'sessions', name))), name, /misplaced/);
});

test('scope: unrelated vault content is not checked', () => {
  const out = mutate((r) => {
    write(path.join(r, 'Unrelated.md'), 'See [[Dangling]].\n');
    write(path.join(r, '.obsidian', 'odd  name #1.json'), '{}');
    write(path.join(r, 'Journal', 'Bad  Name #1.md'), '---\ntype: idea\n---\nSee [[Dangling]].\n');
  });
  assert.deepStrictEqual(out, []);
});

test('scope: study-loop notes may link to vault notes but not into dot-directories', () => {
  const link = (r) => fs.appendFileSync(path.join(ideas(r), TAUGHT), '\n[[Vault note]]\n');
  assert.deepStrictEqual(mutate((r) => { write(path.join(r, 'Journal', 'Vault note.md'), 'x'); link(r); }), []);
  one(mutate((r) => { write(path.join(r, '.obsidian', 'Vault note.md'), 'x'); link(r); }), TAUGHT, /Vault note/);
});

test('command form: missing folder and missing argument', () => {
  const run = (...args) => spawnSync(process.execPath, [path.join(here, 'check-notes.mjs'), ...args], { encoding: 'utf8' });
  const missing = run(path.join(os.tmpdir(), 'study-loop-no-such-folder'));
  assert.strictEqual(missing.status, 1);
  assert.match(missing.stdout, /^notes folder not found: /);
  const none = run();
  assert.strictEqual(none.status, 2);
  assert.match(none.stderr, /usage/);
  assert.strictEqual(run(valid).status, 0);
});

test('scope: a folder with ideas/ but no idea notes is not a topic', () => {
  const out = mutate((r) => write(path.join(r, 'Projects', 'ideas', 'Some note.md'), 'See [[Dangling]].\n'));
  assert.deepStrictEqual(out, []);
});

test('frontmatter: list items attach only to a key with an empty value', () => {
  const out = mutate((r) => edit(path.join(ideas(r), TAUGHT), (t) => t.replace(/(sessions: .*)/, '$1\n  - "[[Missing session]]"')));
  assert.deepStrictEqual(out, []);
});

test('frontmatter: trailing whitespace on the --- lines is accepted', () => {
  const out = mutate((r) => edit(path.join(ideas(r), TAUGHT), (t) => t.replace(/---\n/g, '--- \t\n')));
  assert.deepStrictEqual(out, []);
});

test('session filename pattern', () => {
  for (const ok of ['2026-10-25 postgres-grants.md', '2026-10-25 postgres-grants practice.md', '2026-10-25 postgres-grants 2.md',
    '2026-10-25 postgres-grants final test.md', '2026-10-25 postgres-grants final test 2.md'])
    assert.ok(SESSION_NAME.test(ok), ok);
  for (const bad of ['notes.md', '2026-10-25 postgres-grants.txt', '2026-10-25postgres-grants.md'])
    assert.ok(!SESSION_NAME.test(bad), bad);
});

test('scope: a session note makes a folder a topic even when its idea notes are damaged', () => {
  const out = mutate((r) => {
    fs.rmSync(path.join(ideas(r), KNOWN));
    fs.rmSync(path.join(ideas(r), AUTH));
    edit(path.join(ideas(r), TAUGHT), (t) => t.replace('type: idea', 'type: Idea').replace(/Rests on:.*\n?/, ''));
    edit(path.join(r, 'postgres-grants', 'sessions', '2026-10-25 postgres-grants.md'), (t) => t.replace(/- \[\[(Privilege|What).*\n/g, ''));
  });
  one(out, TAUGHT, /type/);
});

const ROADMAP = (r) => path.join(r, 'roadmaps', 'Read a migration and spot a missing grant.md');
const RM = 'Read a migration';
// Fails the test when the change leaves the fixture as it was, so a pass always tests a real edit.
const roadmap = (name, change, pattern) => test(`roadmap: ${name}`, () => {
  const problems = mutate((r) => edit(ROADMAP(r), (t) => {
    const out = change(t);
    assert.notStrictEqual(out, t, 'the change did not apply to the fixture');
    return out;
  }));
  if (pattern) one(problems, RM, pattern);
  else assert.deepStrictEqual(problems, []);
});
const swap = (a, b) => (t) => t.replace(a, b);
const resource = (n) => `- [Extra ${n}](https://example.com/${n}), page, about 5 min
  - Summary: Extra.
  - Focus: Extra.
  - Why: Extra.
  - Read from: page
  - Date: unknown
  - Link: opened 2026-10-30
`;

roadmap('type must be roadmap', swap('type: roadmap', 'type: note'), /type/);
roadmap('goal is required', swap(/goal: .*\n/, ''), /goal/);
roadmap('exact table header', swap('| Status |', '| State |'), /header/);
roadmap('status values', swap('in progress', 'started'), /status/);
roadmap('at most 8 topics', swap('| do | |\n', '| do | |\n' + Array.from({ length: 6 }, (_, i) => `| Row ${i} | | todo | |\n`).join('')), /8 topics/);
roadmap('Later rows are not counted', (t) => `${t}\n## Later\n\n${Array.from({ length: 9 }, (_, i) => `- Later ${i}\n`).join('')}`);
roadmap('change log needs a real date', swap('2026-10-30: Built', '2026-13-40: Built'), /change log/);
roadmap('at most 3 resources per topic', swap('\n### Read row-level', `${resource(1)}${resource(2)}${resource(3)}\n### Read row-level`), /3 resources/);
roadmap('resource needs a summary', swap(/  - Summary: .*\n/, ''), /Summary/);
roadmap('resource needs a focus note', swap(/  - Focus: .*\n/, ''), /Focus/);
roadmap('resource time form', swap('about 10 min', 'a while'), /time/);
roadmap('resource date form', swap('Date: 2026-03-02', 'Date: recent'), /Date/);
roadmap('link line form', swap('Link: opened 2026-10-30', 'Link: fine'), /Link/);
roadmap('time and date may be unknown', (t) => t.replace('about 10 min', 'time unknown').replace('Date: 2026-03-02', 'Date: unknown').replace('opened 2026-10-30', 'not opened, found 2026-10-30'));
roadmap('unverified resource has no timestamps', (t) => t.replace('Read from: page', 'Read from: unverified').replace(/Focus: .*/, 'Focus: 03:10-09:20.'), /timestamp/);
roadmap('hour-long timestamp is caught', (t) => t.replace('Read from: page', 'Read from: unverified').replace(/Focus: .*/, 'Focus: 1:03:10.'), /timestamp/);
roadmap('chapters may have timestamps', (t) => t.replace('Read from: page', 'Read from: chapters').replace(/Focus: .*/, 'Focus: 03:10-09:20.'));
roadmap('escaped pipe stays in its cell', swap('Assumes a grant', 'Mixes a \\| b'));
roadmap('an unescaped pipe in a cell is caught', swap('Assumes a grant', 'Mixes a | b'), /cells/);
roadmap('Windows line endings', (t) => t.replace(/\n/g, '\r\n'));
roadmap('URL with parentheses', swap('https://www.postgresql.org/docs/17/ddl-priv.html', 'https://example.com/Foo_(bar)'));
roadmap('broken wiki link', (t) => `${t}\n[[Nothing here]]\n`, /Nothing here/);
roadmap('separator row is required', swap('|---|---|---|---|\n', ''), /separator/);
roadmap('missing Topics section', swap('## Topics\n', '## Topic list\n'), /## Topics/);
roadmap('missing Resources section', swap('## Resources\n', '## Links\n'), /## Resources/);
roadmap('missing Change log section', swap('## Change log\n', '## History\n'), /## Change log/);
roadmap('Read from value outside the list', swap('Read from: page', 'Read from: blog'), /Read from must be/);
roadmap('resource needs a why line', swap(/  - Why: .*\n/, ''), /Why/);
roadmap('resource needs a read-from line', swap(/  - Read from: .*\n/, ''), /Read from line/);
roadmap('resource needs a date line', swap(/  - Date: .*\n/, ''), /Date line/);
roadmap('resource needs a link line', swap(/  - Link: .*\n/, ''), /Link line/);
roadmap('link date must be real', swap('Link: opened 2026-10-30', 'Link: opened 2026-02-30'), /Link must be/);
roadmap('resource line without a link', swap('- [PostgreSQL privileges](https://www.postgresql.org/docs/17/ddl-priv.html), page', '- PostgreSQL privileges, page'), /resource line must be/);

test('roadmap: without a separator row, the first topic row is still checked', () => {
  const problems = mutate((r) => edit(ROADMAP(r), (t) => t.replace('|---|---|---|---|\n', '').replace('| in progress |', '| started |')));
  assert.strictEqual(problems.length, 2, problems.join('\n'));
  assert.ok(problems.some((p) => /separator/.test(p)), problems.join('\n'));
  assert.ok(problems.some((p) => /status "started"/.test(p)), problems.join('\n'));
});

test('roadmap: illegal file name', () => {
  const out = mutate((r) => fs.copyFileSync(ROADMAP(r), path.join(r, 'roadmaps', "C++ what's #1.md")));
  one(out, 'C++', /illegal/);
});
