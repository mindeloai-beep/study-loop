// Checks a study-loop notes folder against the notes-format contract.
// Usage: node tests/check-notes.mjs "NOTES_DIR"
// Only study-loop content is checked: "Next to learn.md" at the root, every file inside a
// topic folder (a top-level folder with an idea note or a session note), and every road map
// note in roadmaps/. Dot-directories are skipped, so a notes folder can be a whole Obsidian vault.
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const ILLEGAL = /[\\/:*?"<>|#^[\]]/;
const HEADER = '| Question | Serves | Times raised | Added | Verdict |';
// YYYY-MM-DD TOPIC.md, YYYY-MM-DD TOPIC practice.md, YYYY-MM-DD TOPIC final test.md,
// and the same-day " 2" forms.
export const SESSION_NAME = /^\d{4}-\d{2}-\d{2} .+\.md$/;
const TOPIC_NAME = /^[a-z0-9]+(-[a-z0-9]+)*$/;
const ROADMAP_HEADER = '| Topic | Folder | Status | Gaps from the probe |';
export const ROADMAP_STATUSES = ['todo', 'in progress', 'done', 'do', 'dropped'];
const READ_FROM = ['page', 'transcript', 'chapters', 'unverified'];
// One level of balanced parentheses stays inside the URL.
const ENTRY = /^- \[(.+?)\]\(((?:[^()\s]|\([^()\s]*\))+)\), ([^,]+), (.+)$/;

function walk(dir) {
  return fs.readdirSync(dir, { withFileTypes: true })
    .filter((e) => !e.name.startsWith('.'))
    .flatMap((e) => (e.isDirectory() ? walk(path.join(dir, e.name)) : [path.join(dir, e.name)]));
}

const unquote = (v) => v.replace(/^(["'])(.*)\1$/, '$2');

// Flat frontmatter only: "key: value" scalars and "key:" followed by "- item" lines.
// Returns { fm, body }; fm is null when the note has no frontmatter.
function parse(text) {
  const lines = text.replace(/^\uFEFF/, '').replace(/\r\n/g, '\n').split('\n');
  const end = /^---[ \t]*$/.test(lines[0]) ? lines.findIndex((l, i) => i > 0 && /^---[ \t]*$/.test(l)) : -1;
  if (end < 0) return { fm: null, body: lines.join('\n') };
  const fm = {};
  let key = null; // key whose value is empty on its own line, so "- item" lines belong to it
  for (const line of lines.slice(1, end)) {
    const item = /^\s*-\s+(.*)$/.exec(line);
    const kv = /^([^\s:][^:]*):\s*(.*)$/.exec(line);
    if (item && key !== null) fm[key] = [...(Array.isArray(fm[key]) ? fm[key] : []), unquote(item[1].trim())];
    else if (kv) { fm[kv[1].trim()] = unquote(kv[2].trim()); key = kv[2].trim() ? null : kv[1].trim(); }
  }
  return { fm, body: lines.slice(end + 1).join('\n') };
}

function realDate(s) {
  const m = /^(\d{4})-(\d{2})-(\d{2})$/.exec(s ?? '');
  if (!m) return false;
  const d = new Date(Date.UTC(+m[1], +m[2] - 1, +m[3]));
  return d.getUTCMonth() === +m[2] - 1 && d.getUTCDate() === +m[3];
}

const target = (raw) => raw.split('|')[0].split('#')[0].trim(); // strip |alias and #heading
const links = (text) => [...text.matchAll(/(!?)\[\[([^\]]+)\]\]/g)];
const withoutCode = (text) => text.replace(/```[\s\S]*?```|~~~[\s\S]*?~~~/g, '').replace(/`[^`\n]*`/g, '');

// Slices "## NAME" up to the next "## " heading; null when absent.
const section = (body, name) => new RegExp(`^## ${name}[ \\t]*\\n([\\s\\S]*?)(?=^## |(?![\\s\\S]))`, 'm').exec(body)?.[1] ?? null;

// Road map note: frontmatter, the topics table, resources per topic, and the change log.
function checkRoadmap(name, fm, body) {
  const out = [];
  const bad = (msg) => out.push(`${name}: ${msg}`);
  if (fm.type !== 'roadmap') bad('type must be roadmap');
  if (!fm.goal) bad('goal is required');

  const topics = section(body, 'Topics');
  if (topics === null) bad('missing ## Topics section');
  else {
    const lines = topics.split('\n').filter((l) => l.startsWith('|'));
    if (lines[0]?.trim() !== ROADMAP_HEADER) bad(`table header must be exactly: ${ROADMAP_HEADER}`);
    else {
      // Without a separator row, the first topic row sits at lines[1] and is still checked.
      const separator = /^\|(\s*:?-{3,}:?\s*\|)+\s*$/.test(lines[1] ?? '');
      if (!separator) bad('table needs a separator row, such as |---|---|---|---|, under the header');
      const rows = lines.slice(separator ? 2 : 1);
      if (rows.length > 8) bad(`at most 8 topics, found ${rows.length}`);
      for (const row of rows) {
        const cells = row.trim().replace(/^\||\|$/g, '').split(/(?<!\\)\|/).map((c) => c.trim()); // split on unescaped pipes
        if (cells.length !== 4) bad(`topic row must have 4 cells, found ${cells.length}: ${row.trim()}`);
        else if (!ROADMAP_STATUSES.includes(cells[2])) bad(`status "${cells[2]}" must be one of: ${ROADMAP_STATUSES.join(', ')}`);
      }
    }
  }

  const resources = section(body, 'Resources');
  if (resources === null) bad('missing ## Resources section');
  else for (const part of resources.split(/^### /m).slice(1)) {
    const [topic, ...rest] = part.split('\n');
    const entries = rest.join('\n').split(/^(?=- )/m).filter((e) => e.startsWith('- '));
    if (entries.length > 3) bad(`"${topic}" has ${entries.length} resources, but only 3 resources are allowed`);
    for (const entry of entries) {
      const [first, ...sub] = entry.split('\n');
      const m = ENTRY.exec(first);
      if (!m) { bad(`resource line must be "- [TITLE](URL), TYPE, TIME": ${first}`); continue; }
      const title = m[1];
      if (!/^(about \d+ min|time unknown)$/.test(m[4].trim())) bad(`"${title}" time must be "about N min" or "time unknown"`);
      const field = (k) => sub.map((l) => new RegExp(`^\\s+- ${k}:\\s*(.*)$`).exec(l)?.[1].trim()).find((v) => v !== undefined);
      for (const k of ['Summary', 'Focus', 'Why', 'Read from', 'Date', 'Link'])
        if (!field(k)) bad(`"${title}" needs a ${k} line with text`);
      const from = field('Read from');
      if (from && !READ_FROM.includes(from)) bad(`"${title}" Read from must be one of: ${READ_FROM.join(', ')}`);
      const date = field('Date');
      if (date && date !== 'unknown' && !realDate(date)) bad(`"${title}" Date must be a real YYYY-MM-DD date or unknown`);
      const link = /^(?:opened|not opened, found) (\d{4}-\d{2}-\d{2})$/.exec(field('Link') ?? '');
      if (field('Link') && !(link && realDate(link[1]))) bad(`"${title}" Link must be "opened DATE" or "not opened, found DATE"`);
      if (from === 'unverified' && /\b\d{1,2}:\d{2}\b/.test(field('Focus') ?? ''))
        bad(`"${title}" is unverified, so its Focus line must have no timestamp`);
    }
  }

  const log = section(body, 'Change log');
  if (log === null) bad('missing ## Change log section');
  else for (const l of log.split('\n').filter((l) => l.startsWith('- ')))
    if (!realDate(/^- (\d{4}-\d{2}-\d{2}): /.exec(l)?.[1])) bad(`change log line needs a real date: ${l}`);
  return out;
}

export function checkNotes(notesDir) {
  if (!fs.existsSync(notesDir) || !fs.statSync(notesDir).isDirectory())
    return [`notes folder not found: ${notesDir}`];
  const problems = [];
  const rel = (f) => path.relative(notesDir, f).split(path.sep).join('/');
  const all = walk(notesDir);
  const byName = new Map(); // lowercase file name -> paths; links resolve against every note
  for (const f of all) {
    const k = path.basename(f).toLowerCase();
    byName.set(k, [...(byName.get(k) ?? []), f]);
  }
  const find = (name) => byName.get(name.toLowerCase()) ?? [];

  // One scoping step: the topic folders, then the files the rules apply to.
  // A top-level folder is a topic when an ideas/ note has type: idea or a sessions/ note has a session name.
  const topics = new Set(all.map((f) => rel(f).split('/')).filter((p) => p.length === 3 && (
    (p[1] === 'ideas' && p[2].endsWith('.md') && parse(fs.readFileSync(path.join(notesDir, ...p), 'utf8')).fm?.type === 'idea') ||
    (p[1] === 'sessions' && SESSION_NAME.test(p[2])))).map((p) => p[0]));
  // ponytail: every .md in a top-level roadmaps/ folder counts as a road map; check the type key alone if vaults collide.
  const isRoadmap = (f) => /^roadmaps\/[^/]+\.md$/.test(rel(f));
  const scoped = all.filter((f) => rel(f) === 'Next to learn.md' || isRoadmap(f) || topics.has(rel(f).split('/')[0]) && rel(f).includes('/'));

  // Rule 7: Next to learn.md with the exact header.
  const ntl = path.join(notesDir, 'Next to learn.md');
  if (!fs.existsSync(ntl)) problems.push('Next to learn.md is missing at the notes folder root');
  else if (!fs.readFileSync(ntl, 'utf8').split(/\r?\n/).includes(HEADER))
    problems.push(`Next to learn.md: the header line must be exactly: ${HEADER}`);

  for (const t of topics)
    if (!TOPIC_NAME.test(t)) problems.push(`${t}: topic folder name must be lowercase with hyphens`);

  const ideas = new Map(); // lowercase title -> paths
  for (const f of scoped) {
    const parts = rel(f).split('/');
    const stem = path.parse(f).name;

    // Rule 5: file names, with the 100-character cap before the extension.
    if (ILLEGAL.test(stem)) problems.push(`${rel(f)}: illegal character in file name`);
    if (/ {2,}/.test(stem) || stem !== stem.trim() || stem.length > 100)
      problems.push(`${rel(f)}: illegal file name (repeated, leading, or trailing space, or over 100 characters)`);

    if (!f.endsWith('.md')) continue;
    const { fm, body } = parse(fs.readFileSync(f, 'utf8'));
    const isIdea = parts.length === 3 && parts[1] === 'ideas';
    const sessions = Array.isArray(fm?.sessions) ? fm.sessions.join('\n') : fm?.sessions ?? '';

    // Rule 3: every link and embed resolves.
    for (const [, embed, raw] of links(`${sessions}\n${withoutCode(body)}`)) {
      const t = target(raw);
      if (!find(embed || t.endsWith('.md') ? t : `${t}.md`).length)
        problems.push(`${rel(f)}: broken link [[${raw}]]`);
    }

    if (!isIdea) {
      if (isRoadmap(f)) problems.push(...checkRoadmap(rel(f), fm ?? {}, body));
      else if (fm?.type === 'idea') problems.push(`${rel(f)}: misplaced idea note, it belongs in ${parts[0]}/ideas/`);
      continue;
    }
    if (!fm) { problems.push(`${rel(f)}: no frontmatter`); continue; }
    const title = stem.toLowerCase();
    ideas.set(title, [...(ideas.get(title) ?? []), f]);

    if (fm.type !== 'idea') problems.push(`${rel(f)}: type must be idea`);
    // Rule 1: topic matches the folder.
    if (fm.topic !== parts[0])
      problems.push(`${rel(f)}: topic "${fm.topic}" must equal the folder name "${parts[0]}"`);
    // Rule 2: known or scheduled.
    if (fm.known === 'true') {
      if ('next_practice' in fm || 'interval_days' in fm)
        problems.push(`${rel(f)}: a known idea must not have next_practice or interval_days`);
    } else {
      if (!realDate(fm.next_practice)) problems.push(`${rel(f)}: next_practice must be a real YYYY-MM-DD date`);
      if (!/^[1-9]\d*$/.test(fm.interval_days ?? '')) problems.push(`${rel(f)}: interval_days must be a positive integer`);
    }
    // Rule 6: sessions links point into a sessions folder.
    if (!('sessions' in fm)) problems.push(`${rel(f)}: missing sessions key`);
    for (const [, , raw] of links(sessions)) {
      const hits = find(`${target(raw)}.md`);
      if (hits.length && !hits.some((h) => rel(h).split('/')[1] === 'sessions'))
        problems.push(`${rel(f)}: sessions link [[${raw}]] must point at a note in a sessions folder`);
    }
    // Rule 8: the body holds a claim.
    if (!body.split('\n').filter((l) => !/^\s*Rests on:/.test(l)).join('').trim())
      problems.push(`${rel(f)}: the idea note has no claim in its body`);
  }

  // Rule 4: idea titles are unique.
  for (const [title, paths] of ideas)
    if (paths.length > 1) problems.push(`duplicate idea title "${title}": ${paths.map(rel).join(', ')}`);
  return problems;
}

if (process.argv[1] === fileURLToPath(import.meta.url)) {
  if (!process.argv[2]) {
    console.error('usage: node tests/check-notes.mjs "NOTES_DIR"');
    process.exit(2);
  }
  const problems = checkNotes(process.argv[2]);
  for (const p of problems) console.log(p);
  process.exit(problems.length ? 1 : 0);
}
