// Checks the link check commands in skills/learn/references/roadmap.md. A video ID comes from a
// web page and a page URL from a search result, so the skill must check each one's form before any
// shell command sees it, quote it so the shell runs nothing inside it, and write no file into the
// learner's folder.
import { test } from 'node:test';
import assert from 'node:assert';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const here = path.dirname(fileURLToPath(import.meta.url));
const text = fs.readFileSync(path.join(here, '..', 'skills', 'learn', 'references', 'roadmap.md'), 'utf8').replace(/\r\n/g, '\n');
const RULE = '^[A-Za-z0-9_-]{11}$';
const PAGE_RULE = '^https://[A-Za-z0-9._~/?#=%+:@,-]+$';
const PLACEHOLDERS = ['VIDEO_ID', 'PAGE_URL'];
const linkChecks = text.slice(text.indexOf('## Link checks'));
const allBlocks = [...linkChecks.matchAll(/```bash\n([\s\S]*?)```/g)].map((m) => ({ at: m.index, text: m[1] }));
const blocks = allBlocks.map((b) => b.text).filter((b) => PLACEHOLDERS.some((p) => b.includes(p)));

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

test('the skill states the page URL rule before the page command', () => {
  const at = linkChecks.indexOf(`\`${PAGE_RULE}\``);
  const command = allBlocks.find((b) => b.text.includes('PAGE_URL'));
  assert.ok(command, 'roadmap.md must give the page command with a PAGE_URL placeholder');
  assert.ok(at >= 0, `roadmap.md must state the page URL rule as \`${PAGE_RULE}\``);
  assert.ok(at < command.at, 'the rule must come before the page command');
  assert.match(linkChecks, /any other URL, skip `curl`/i, 'a URL that fails the rule must get no curl command');
  // Confirmed needs an opened page or an oEmbed title, so a status code alone confirms nothing.
  const after = linkChecks.slice(command.at + command.text.length);
  assert.match(after, /a 200 alone does not confirm the link/i, 'after the page command, say that a 200 alone does not confirm the link');
});

test('the page URL rule accepts real URLs and rejects hostile ones', () => {
  const re = new RegExp(PAGE_RULE);
  const ok = [
    'https://www.postgresql.org/docs/17/ddl-priv.html',
    'https://supabase.com/docs/guides/database/postgres/row-level-security#policies',
    'https://www.youtube.com/watch?v=nfTDljFG2g0',
    'https://docs.python.org/3/library/stdtypes.html#common-sequence-operations',
    'https://example.com/a%20b/c~d+e,f@g',
  ];
  for (const url of ok) assert.ok(re.test(url), url);
  const hostile = [
    'https://example.com/$(id)', // command substitution
    'https://example.com/`id`', // backticks
    "https://example.com/a'b", // single quote, which would close the quoting
    'https://example.com/a"b', // double quote
    'https://example.com/a;id', // command separator
    'https://example.com/a|id', // pipe
    'https://example.com/?a=1&b=2', // background
    'https://example.com/a b', // space
    'https://example.com/a\nid', // newline
    'https://example.com/a\\b', // backslash
    'https://example.com/<a>', // redirection
    'https://example.com/Foo_(bar)', // parentheses
    'https://example.com/${HOME}', // parameter expansion
    'http://example.com/page', // not https
    'file:///etc/passwd', // not a web page
    "https://example.com/'$(touch /tmp/pwned)'", // hostile mix
  ];
  for (const bad of hostile) assert.ok(!re.test(bad), JSON.stringify(bad));
});

test('every link command quotes its placeholder in single quotes', () => {
  assert.ok(blocks.filter((b) => b.includes('VIDEO_ID')).length >= 2, 'expected the oEmbed command and the video page command');
  assert.ok(blocks.some((b) => b.includes('PAGE_URL')), 'expected the page command');
  for (const b of blocks) {
    // Remove every single-quoted string. No placeholder may remain outside one.
    const outside = b.replace(/'[^']*'/g, "''");
    for (const p of PLACEHOLDERS) {
      assert.ok(!outside.includes(p), `${p} outside single quotes in:\n${b}`);
      assert.ok(!new RegExp(`"[^"\\n]*${p}`).test(b), `${p} inside double quotes in:\n${b}`);
    }
  }
});

// curl options that write a file: -o, -O, -D, and -c, also inside an option cluster such as -sSo,
// and these long options. --ssl-sessions saves TLS session tickets to its file. --trace-time and
// --trace-ids write nothing, so a long option must end at the option's own end.
const CURL_WRITES = new RegExp(
  '\\s(-[A-Za-z]*[oODc]|--(?:output|output-dir|remote-name|remote-name-all|dump-header|cookie-jar|trace|trace-ascii|libcurl|stderr|etag-save|hsts|alt-svc|ssl-sessions)(?![\\w-]))',
);

test('the link commands write no file', () => {
  for (const b of blocks) {
    // Split each pipeline outside quotes. In grep, -o only prints the matching part, so only curl
    // parts are checked for curl's write options.
    const parts = b.replace(/'[^']*'/g, "''").split('|');
    for (const curl of parts.filter((p) => /^\s*curl\b/.test(p)))
      assert.ok(!CURL_WRITES.test(curl), `curl writes a file:\n${b}`);
    // A -w format can write a file with %output{FILE}, inside its quotes.
    assert.ok(!/%output\{/.test(b), `a curl -w format writes a file:\n${b}`);
    assert.ok(!parts.some((p) => /\btee\b/.test(p)), `tee writes a file:\n${b}`);
    assert.ok(!/(^|[^-])>(?!&)/.test(b.replace(/'[^']*'/g, "''")), `a command redirects into a file:\n${b}`);
    assert.ok(!/\brm\b/.test(b), `a command removes a file, so it must have written one:\n${b}`);
  }
});
