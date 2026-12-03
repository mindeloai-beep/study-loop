# Notes format

Read this file before you read or write any note.

## Settings

Read `./.study-loop/settings.json` first, then `~/.study-loop/settings.json`. Use the first file that parses. The schema is:

```json
{"notes_dir": "NOTES_DIR", "practice_repos": ["REPO_PATH"]}
```

- `NOTES_DIR`: the notes folder. A relative path resolves against the current working directory. First-run setup always writes an absolute path.
- `REPO_PATH`: a practice repository. The list can be empty.

If both files are missing or contain malformed JSON, run first-run setup from `session-rules.md`.

## Layout

Keep this layout inside `NOTES_DIR`:

```text
NOTES_DIR/
  Next to learn.md
  roadmaps/GOAL_NAME.md
  TOPIC/
    ideas/IDEA_TITLE.md
    sessions/SESSION_NAME.md
    diagrams/NAME.svg
```

`TOPIC` is lowercase with hyphens, for example `postgres-grants`.

## File names

Apply these rules to every file name and to every link:

- Replace each of `\ / : * ? " < > | # ^ [ ]` with `-`. That includes the square brackets of an index or a slice: the title `a[i:j] stops before j` gives the file name `a-i-j- stops before j.md`. Check each name before you write the file, because a file written under a wrong name stays in the notes folder.
- Collapse repeated spaces into one space, and trim leading and trailing spaces.
- Cap the name at 100 characters before `.md`.
- Write a link with the same text as the file name, without `.md`.
- Keep idea titles unique across the whole notes folder.

## Idea notes

An idea note holds one claim. Start it with flat frontmatter:

```markdown
---
type: idea
topic: TOPIC
next_practice: YYYY-MM-DD
interval_days: N
sessions: ["[[SESSION_NAME]]"]
---
CLAIM

Rests on: [[IDEA_TITLE]], [[IDEA_TITLE]]
```

- `type` is `idea`. `topic` equals the topic folder name.
- A taught idea has `next_practice` (a real date) and `interval_days` (a positive integer).
- A known idea has `known: true` and neither practice key.
- Keep every `type: idea` note in `TOPIC/ideas/`, and give it a `sessions` key.
- Add `verified: false` only when you could not verify the claim.
- `CLAIM` is one or two sentences.
- Add the `Rests on:` line only when the claim has premises. Every link on it points at an existing note.

Before you create an idea note, search the existing idea notes for the same claim. If one exists, link to it.

## Session notes

Name a learn session `YYYY-MM-DD TOPIC`, a practice session `YYYY-MM-DD TOPIC practice`, and a final test `YYYY-MM-DD TOPIC final test`. A second session on the same day appends ` 2` to the name.

- A learn note holds the goal, the time available, what the probe found, the plan, the confusions fixed, and links to the ideas added.
- A session on a road map topic adds the line `Road map: [[NAME]]`, where `NAME` is the road map's file name without `.md`.
- A practice note holds the ideas practiced, the results, and a `Findings` section.
- A final test note holds what a practice note holds, plus the line `Final test: passed` or `Final test: not passed` under its title, and the ideas that need more practice.

## Progress

A topic is ready for its final test when it has at least two taught ideas and every taught idea in it has `interval_days` of 8 or more.

Show progress when the learner asks for it. Use the topic the learner names, or every topic folder when they name none. Read only the frontmatter of each idea note, and give each taught idea a strength from its `interval_days`:

| `interval_days` | Strength |
|---|---|
| 1 | 1 |
| 2 or 3 | 2 |
| 4 to 7 | 3 |
| 8 or more | 4 |

Show one block per topic in a code block with no language tag, as in this example:

```
Topic: postgres-grants                  overall: ██████░░░░ 58%
--------------------------------------------------------------
Grants are checked per role             [████]  4/4
RLS policies apply per command          [██░░]  2/4  due
A view runs with its owner's rights     [█░░░]  1/4  due
--------------------------------------------------------------
Known: 3 ideas. Final test: not ready.
```

- Overall is the sum of the strengths divided by 4 times the number of taught ideas, as a percentage, with a 10-cell bar. A topic with no taught idea shows no bar and no percentage.
- Mark an idea `due` when its `next_practice` is today or earlier.
- During a session, an idea's title states its claim. For each idea the session is testing or teaching, write `(in this session)` in place of its title, and give it no `due` mark. Keep its bar, and count it in the overall.
- Count known ideas on the last line. Do not give them bars.
- End the last line with the final test state: `passed DATE` when a passed final test covers the topic, `ready`, or `not ready`. A passed final test covers a topic while it is the newest final test note and no taught idea in the topic was added after it. An idea was added on the date of the first session in its `sessions` list.
- Draw the bars with the full block (U+2588) and light shade (U+2591) characters.

## Diagrams

For a visual topic, write an SVG file to `TOPIC/diagrams/` and embed it in the idea note with `![[NAME.svg]]`.

## Maths

Write every formula in LaTeX, because Obsidian renders it:

- Inline: `$h_\theta(x) = \theta^T x$`.
- Display: `$$` on a line of its own, then the formula, then `$$` on a line of its own.

Keep LaTeX out of file names and idea titles. A title states its claim in words.

Write a dollar sign that is not maths as `\$`, as in `\$1,500`. Obsidian treats a pair of dollar signs as maths.

## Next to learn

`NOTES_DIR/Next to learn.md` holds a table. The header line is exactly:

```markdown
| Question | Serves | Times raised | Added | Verdict |
```

## Road maps

Each road map is one file, `NOTES_DIR/roadmaps/GOAL_NAME.md`, named under the file name rules. The note looks like this:

```markdown
---
type: roadmap
goal: Read a query plan and fix a slow query
---
## Topics

| Topic | Folder | Status | Gaps from the probe |
|---|---|---|---|
| How indexes work | postgres-indexes | in progress | Assumes every filter uses an index |
| Read EXPLAIN output | | todo | Missed the check question |
| Add the index in the real app | | do | |

## Resources

### How indexes work

- [Title](URL), video, about 6 min
  - Summary: How the planner chooses an index.
  - Focus: 03:10-09:20. Skip the setup at the start. Look for how the planner weighs cost.
  - Why: You need this to read the cost line in a plan.
  - Read from: chapters
  - Date: 2026-03-02
  - Link: opened 2026-10-30

### Read EXPLAIN output

Researched when you reach this topic.

## Change log

- 2026-10-30: Built from the probe. Moved "Read EXPLAIN output" after indexes.
```

Apply these rules:

- The header line of the table is exactly the one shown. Write at most 8 rows. Every row has exactly 4 cells, and a pipe inside a cell is written `\|`.
- Write each topic as an outcome, because the row becomes the session's goal.
- `Status` is one of `todo`, `in progress`, `done`, `do`, and `dropped`. A `do` row is an action with no session and no resources.
- `Folder` stays empty until the topic's first session creates the folder.
- Write `assumed` or `not probed` in the Gaps cell when the probe did not test the topic.
- Each change log line has the form `- YYYY-MM-DD: text`. The colon is required.
- Topics past the 8-row cap go in an optional `## Later` section as a plain bulleted list.
- A topic holds at most three resources. A topic with none holds one line of plain text, such as `Researched when you reach this topic.` or `Not researched.` A `do` row gets no heading under Resources.

Write each resource as a link line followed by six indented lines:

- The link line is `- [TITLE](URL), TYPE, TIME`. `TIME` is `about N min` or `time unknown`.
- `Summary` is one line on what the resource covers.
- `Focus` says where to look and which concepts to understand there. Give timestamps only when `Read from` is `transcript` or `chapters`.
- `Why` says how the resource helps the goal.
- `Read from` is `page`, `transcript`, `chapters`, or `unverified`.
- `Date` is the page or publish date as `YYYY-MM-DD`, or `unknown`.
- `Link` is `opened DATE` or `not opened, found DATE`.

## Practice timing

Use the learner's local date. Apply these rules:

- A newly taught idea gets `interval_days: 1` and `next_practice` set to the session date plus 1.
- A clean recall (solved with no hint) doubles `interval_days` and sets `next_practice` to today plus the new interval.
- A struggle (a hint used, or not solved) resets `interval_days` to 1 and `next_practice` to today plus 1.
- A known idea that turns out shaky becomes a taught idea with `interval_days: 1`.
