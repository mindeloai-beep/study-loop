// Checks the video commands in skills/learn/references/roadmap.md. A video ID comes from a web
// page, so the skill must check its form before any shell command sees it, quote it so the shell
// runs nothing inside it, and write no file into the learner's folder.
import { test } from 'node:test';
import assert from 'node:assert';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const here = path.dirname(fileURLToPath(import.meta.url));
const text = fs.readFileSync(path.join(here, '..', 'skills', 'learn', 'references', 'roadmap.md'), 'utf8').replace(/\r\n/g, '\n');
const RULE = '^[A-Za-z0-9_-]{11}$';
const linkChecks = text.slice(text.indexOf('## Link checks'));
const blocks = [...linkChecks.matchAll(/```bash\n([\s\S]*?)```/g)].map((m) => m[1]).filter((b) => b.includes('VIDEO_ID'));

test('the skill states the video ID rule before the commands', () => {
  const at = linkChecks.indexOf(`\`${RULE}\``);
  assert.ok(at >= 0, `roadmap.md must state the ID rule as \`${RULE}\``);
  assert.ok(at < linkChecks.indexOf('```bash'), 'the rule must come before the first command');
  assert.match(linkChecks, /any other ID[^.]*unknown link result/i, 'an ID that fails the rule must count as an unknown link result');
});

test('the rule accepts real IDs and rejects hostile ones', () => {
  const re = new RegExp(RULE);
  for (const ok of ['nfTDljFG2g0', 'dQw4w9WgXcQ', 'a-b_c-d_e-f']) assert.ok(re.test(ok), ok);
  const hostile = [
    '$(id)aaaaaa', // command substitution, 11 characters
    '`id`aaaaaaa', // backticks, 11 characters
    'aaaa;id;aaa', // command separator, 11 characters
    'aaaaa aaaaa', // space, 11 characters
    "aaaa'id'aaa", // single quotes, 11 characters
    'aaaa"id"aaa', // double quotes, 11 characters
    'aaaa|id|aaa', // pipe, 11 characters
    'aaaa&id&aaa', // background, 11 characters
    'aaaaaaaaa\nb', // newline, 11 characters
    'abc"$(touch /tmp/pwned)"', // too long and hostile
    'short', // too short
    'nfTDljFG2g0x', // 12 characters
  ];
  for (const bad of hostile) assert.ok(!re.test(bad), JSON.stringify(bad));
});

test('every video command quotes the ID in single quotes', () => {
  assert.ok(blocks.length >= 2, 'expected the oEmbed command and the video page command');
  for (const b of blocks) {
    // Remove every single-quoted string. No VIDEO_ID may remain outside one.
    const outside = b.replace(/'[^']*'/g, "''");
    assert.ok(!outside.includes('VIDEO_ID'), `VIDEO_ID outside single quotes in:\n${b}`);
    assert.ok(!/"[^"\n]*VIDEO_ID/.test(b), `VIDEO_ID inside double quotes in:\n${b}`);
  }
});

test('the video commands write no file', () => {
  for (const b of blocks) {
    // Split each pipeline outside quotes. In curl, -o, -O, and --output write a file; in grep,
    // -o only prints the matching part.
    const parts = b.replace(/'[^']*'/g, "''").split('|');
    for (const curl of parts.filter((p) => /^\s*curl\b/.test(p)))
      assert.ok(!/\s(-o|-O|--output|--remote-name)\b/.test(curl), `curl writes a file:\n${b}`);
    assert.ok(!/(^|[^-])>(?!&)/.test(b.replace(/'[^']*'/g, "''")), `a command redirects into a file:\n${b}`);
    assert.ok(!/\brm\b/.test(b), `a command removes a file, so it must have written one:\n${b}`);
  }
});
