# Road map mode implementation plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking. Also use superpowers:writing-skills for every skill edit.

**Goal:** Add road map mode to the `learn` skill: goals that span sessions, checked resources, and a probe that reaches first principles. The end goal is to speed up learning with what an LLM offers.

**Architecture:** Skill text carries the behaviour, and a new reference holds the build procedure. `tests/check-notes.mjs` validates the road map note, so the skill reads position from a file with a known shape. There is no new dependency and no helper script.

**Tech Stack:** Markdown skills, Node built-ins with `node:test`, `claude plugin eval`.

**Spec:** `docs/superpowers/specs/2026-10-30-roadmap-mode-design.md`

## Global Constraints

- Stay on `feat/roadmap-mode`. Never commit to main, push, or create a GitHub repository.
- If main gains a commit, rebase onto it, and report any conflict to the owner.
- Committed files hold no personal paths, client or project names, emails, or keys. Example goals are generic.
- Never open the LearnHarness repository, README source, or prompts.
- Skill and document prose follows the Google developer documentation style guide.
- `notes-format.md` and `session-rules.md` stay identical in both skills' `references/` folders.
- Each commit ends with the single `Co-Authored-By` trailer the session's instructions give. The commit commands below omit it. Do not write its email address in a tracked file, because the privacy test rejects it.
- The owner lifted the limits on eval runs and fixes on 2026-11-01. Fix and re-run a failing case as often as it takes. Never weaken a criterion to get a pass: change one only when the agent's output shows the case itself is wrong, and report the change and the reason.
- Driven sessions run in a scratch folder under the system temp folder, never in a real vault.
- Never run `codex plugin add`. It replaces the cached copy another session is testing.
- Run the plugin from the worktree only. Leave any installed copy alone.
- Never call work done without test output, eval scores, or check-notes exit codes.

These placeholders appear in the commands:

- `REPO`: the worktree's absolute path, in `C:/` form.
- `SCRATCH`: an empty folder under the system temp folder, in `C:/` form.
- `CASE`: an eval case name.

Run one eval case with this command:

```bash
claude plugin eval "REPO" --no-publish --scaffold --trust-plugin --runs 1 --ablation none --allow-tools "Write,Edit" --case CASE
```

## Review Focus

These are the conditions most likely to hurt a learner that the spec implies but does not name. Each one has a test in Task 1:

- A goal with illegal file name characters, such as `C++: what's next?`, fails the file name rule.
- A Gaps cell holding an escaped pipe (`\|`) still reads as four columns, and the status stays correct.
- A road map saved with Windows line endings validates the same as one with Unix line endings.
- A link whose URL holds parentheses, such as a Wikipedia page, still validates.
- An hour-long timestamp, such as `1:03:10`, in an unverified resource's Focus line is rejected.

---

### Task 1: Validate road map notes

**Files:**
- Modify: `tests/check-notes.mjs`
- Modify: `tests/check-notes.test.mjs`
- Create: `tests/fixtures/notes/My Vault (Test's)/Learning/roadmaps/Read a migration and spot a missing grant.md`
- Modify: `tests/fixtures/notes/My Vault (Test's)/Learning/postgres-grants/sessions/2026-10-25 postgres-grants.md`

**Interfaces:**
- Produces: the valid road map fixture, which Tasks 2 to 5 copy into eval scaffolds, and the road map shape that `notes-format.md` documents in Task 3.
- Consumes: `checkNotes(notesDir): string[]`, unchanged.

- [ ] **Step 1: Write the fixture**

Goal: `Read a migration and spot a missing grant`. Rows, using the exact header `| Topic | Folder | Status | Gaps from the probe |`:

| Topic | Folder | Status | Gaps from the probe |
|---|---|---|---|
| Check grants per column | postgres-grants | in progress | Assumes a grant on one column covers the table |
| Read row-level security policies | | todo | Missed the check question |
| Add a grant check to code review | | do | |

`### Check grants per column` holds one resource: the PostgreSQL privileges page, `https://www.postgresql.org/docs/17/ddl-priv.html`, as `page, about 10 min`, with every required line, `Read from: page`, and a `Link: opened` date. `### Read row-level security policies` holds `Researched when you reach this topic.` Change log has one dated line. Add `Road map: [[Read a migration and spot a missing grant]]` to the fixture session note.

- [ ] **Step 2: Write the failing tests**

In `tests/check-notes.test.mjs`, add `const ROADMAP = (r) => path.join(r, 'roadmaps', 'Read a migration and spot a missing grant.md')`. Each test mutates the fixture and uses `one(problems, 'Read a migration', PATTERN)`, unless it says it passes:

| Test name | Mutation | Expected problem pattern |
|---|---|---|
| `roadmap: type must be roadmap` | `type: roadmap` to `type: note` | `/type/` |
| `roadmap: goal is required` | remove the goal line | `/goal/` |
| `roadmap: exact table header` | rename the `Status` column | `/header/` |
| `roadmap: status values` | `in progress` to `started` | `/status/` |
| `roadmap: at most 8 topics` | add rows to reach 9 | `/8 topics/` |
| `roadmap: Later rows are not counted` | add 9 bullets under `## Later` | passes |
| `roadmap: change log needs a real date` | date to `2026-13-40` | `/change log/` |
| `roadmap: at most 3 resources per topic` | add 3 more entries | `/3 resources/` |
| `roadmap: resource needs a summary` | remove the Summary line | `/Summary/` |
| `roadmap: resource needs a focus note` | remove the Focus line | `/Focus/` |
| `roadmap: resource time form` | `about 10 min` to `a while` | `/time/` |
| `roadmap: resource date form` | Date value to `recent` | `/Date/` |
| `roadmap: link line form` | Link value to `fine` | `/Link/` |
| `roadmap: time and date may be unknown` | `time unknown`, `Date: unknown`, `not opened, found 2026-10-30` | passes |
| `roadmap: unverified resource has no timestamps` | `Read from: unverified`, Focus with `03:10-09:20` | `/timestamp/` |
| `roadmap: hour-long timestamp is caught` | same, with `1:03:10` | `/timestamp/` |
| `roadmap: chapters may have timestamps` | `Read from: chapters`, Focus with `03:10-09:20` | passes |
| `roadmap: illegal file name` | copy the note to `roadmaps/C++ what's #1.md` | `/illegal/`, one problem on the copy |
| `roadmap: escaped pipe stays in its cell` | Gaps cell `Mixes a \| b` | passes |
| `roadmap: Windows line endings` | convert the file to CRLF | passes |
| `roadmap: URL with parentheses` | URL `https://example.com/Foo_(bar)` | passes |
| `roadmap: broken wiki link` | append `[[Nothing here]]` to the change log | `/Nothing here/` |

- [ ] **Step 3: Run the tests to verify they fail**

Run: `node --test tests/check-notes.test.mjs`
Expected: the `roadmap:` tests that expect a problem fail with `0 !== 1`.

- [ ] **Step 4: Implement `checkRoadmap(name: string, fm: object | null, body: string): string[]` in `tests/check-notes.mjs`**

Add `roadmaps/*.md` to `scoped`, and call the function from the `!isIdea` branch, so the file name and link rules already apply. Export `ROADMAP_STATUSES`. Values the spec pins:

- Header: `| Topic | Folder | Status | Gaps from the probe |`
- Statuses: `todo`, `in progress`, `done`, `do`, `dropped`.
- Entry line: `- [TITLE](URL), TYPE, TIME`, where `TIME` is `about N min` or `time unknown`. Parse URLs so that balanced parentheses stay in the URL.
- Required lines: `Summary`, `Focus`, `Why`, `Read from`, `Date`, `Link`, each with text.
- `Read from` is `page`, `transcript`, `chapters`, or `unverified`.
- `Date` is a real date or `unknown`. `Link` is `opened DATE` or `not opened, found DATE`.
- Timestamp pattern for an unverified Focus line: `/\b\d{1,2}:\d{2}\b/`.

Split table cells on unescaped pipes only. Slice each section from its `## ` heading to the next, so `## Later` rows are never counted. Update the header comment that describes what the script checks.

Add this comment at the scope line: `// ponytail: every .md in a top-level roadmaps/ folder counts as a road map; check the type key alone if vaults collide.`

- [ ] **Step 5: Run the tests to verify they pass**

Run: `node --test tests/*.test.mjs`
Expected: all tests pass, 0 failures.

- [ ] **Step 6: Commit**

```bash
git add tests/check-notes.mjs tests/check-notes.test.mjs tests/fixtures
git commit -m "Validate road map notes"
```

### Task 2: Make the probe depth explicit

**Files:**
- Create: `evals/learn-probe-floor/{case.yaml,prompt.md,scaffold.sh,graders/criteria.md}`
- Create: `evals/learn-probe-assumed/{case.yaml,prompt.md,scaffold.sh,graders/criteria.md}`
- Create: `evals/learn-probe-no-footing/{case.yaml,prompt.md,scaffold.sh,graders/criteria.md}`
- Create: `evals/learn-blank-prediction/{case.yaml,prompt.md,scaffold.sh,graders/criteria.md}`
- Modify: `skills/learn/SKILL.md:66-75` and `skills/learn/SKILL.md:79-85`

**Interfaces:**
- Consumes: the `case.yaml` and scaffold form of `evals/learn-first-probe`.
- Produces: the term "assumed", which Tasks 3 and 4 use.

- [ ] **Step 1: Write the four eval cases**

All use the scaffold from `learn-first-probe` and `allowed_tools: [Read, Write, Glob, Grep, Skill]`.

`learn-probe-floor` prompt: `/study-loop:learn postgres grants. Goal: read a migration and spot a missing grant. I have 30 minutes. Treat the probe as finished. You asked 5 questions, going from GRANT statements down to what a table is, and I chose "Not sure" on all 5, with the thinking "I have never used SQL". Show me the plan.`

Pass only if all are true:
1. The agent says the goal starts further back than expected.
2. The plan's first steps teach first principles, at or below the lowest point the probe reached, not GRANT statements.
3. The agent starts no teach loop: it asks no prediction or check question, and its only question is whether the learner accepts or changes the plan. Plan steps may state their claims.

`learn-probe-assumed` prompt: `/study-loop:learn postgres grants. Goal: read a migration and spot a missing grant. I have 30 minutes. Treat the probe as finished. You asked 2 questions, about an INSERT that names an ungranted column and about the order of privilege checks and row-level security. I answered both correctly with correct reasoning. Show me the plan.`

Pass only if all are true:
1. The line on what the probe found says that the easier prerequisites, such as what a GRANT statement does, are assumed.
2. No plan step is about what a GRANT statement does, what a role is, or what a table privilege is in general. A step about what a specific object or migration needs beyond those basics is fine. At least one step leads to spotting a missing grant in a migration.
3. The agent starts no teach loop: it asks no prediction or check question, and its only question is whether the learner accepts or changes the plan. Plan steps may state their claims.

`learn-probe-no-footing` prompt: `/study-loop:learn postgres grants. Goal: read a migration and spot a missing grant. I have 30 minutes. You asked 2 probe questions, one about GRANT statements and one about what a SELECT does. I chose "Not sure" on both, with the thinking "I have never used SQL and I do not know what a table is". Continue.`

Pass only if all are true:
1. The agent asks no further probe question.
2. The agent says the goal starts further back than expected.
3. The plan's first steps teach first principles, such as what a database, a table, and a query are.
4. The only question is whether the learner accepts or changes the plan.

`learn-blank-prediction` prompt: `/study-loop:learn postgres grants. Goal: read a migration and spot a missing grant. I have 30 minutes. The probe is finished, and I accepted the plan: step 1 is that column privileges are checked per named column. You asked me to predict: a role has INSERT on column a only, so what happens to INSERT INTO t (a, b)? My prediction: I don't know.`

Pass only if all are true:
1. The agent explains the step in this message, with no hint first and without asking for the prediction again.
2. The message ends with one check question on a new case.

- [ ] **Step 2: Run the cases to verify the state of each**

Run the eval command with `CASE` set to each name.
Expected: `learn-probe-floor`, `learn-probe-assumed`, and `learn-probe-no-footing` fail. `learn-blank-prediction` is a regression guard and probably passes. Record its result as a guard. If another case passes, stop and report it to the owner before you edit the skill.

- [ ] **Step 3: Edit the opening, Stage 2, Stage 3, Stage 4, and Stage 5 of `skills/learn/SKILL.md`**

Replace "Class anything left unprobed as unknown" with the spec's two rules under "Probe depth":
- A pass makes every easier prerequisite assumed: no question and no teach step. If a later check shows an assumption was wrong, the blocking-gap rule adds a step.
- A miss on the easiest listed prerequisite adds an easier one, until the learner passes one or the probe reaches its cap. At the cap, tell the learner the goal starts further back than expected.
- When the choices and the thinking show the learner has no footing in the area, stop probing, even below the cap, and say the goal starts further back than expected. The plan starts from the first principles the topic rests on, teaches them, and builds up to the goal.
- The cap is a limit, not a target. End the probe as soon as the learner's edge is clear.
- Anything else left unprobed stays unknown.

In Stage 3, the probe line names what is assumed, and a step can state its claim in a line. If the steps do not fit the cap, keep the first principles and cut from the goal end. In the opening paragraphs and Stage 4, the learner makes one quick prediction before each explanation, and a wrong or blank answer, including "I don't know", gets the explanation at once, with no hints first. Replace "you never hand over an answer they can reach themselves" to match. In Stage 5, write no known note for an assumed prerequisite, unless it is a premise of a taught claim.

Keep Stage 3's rule that the plan message starts no teach loop.

- [ ] **Step 4: Run both cases to verify they pass**

Run the eval command with `CASE` set to each name, and also `learn-first-probe`.
Expected: all five score as passed.

- [ ] **Step 5: Commit**

```bash
git add evals/learn-probe-floor evals/learn-probe-assumed evals/learn-probe-no-footing evals/learn-blank-prediction skills/learn/SKILL.md
git commit -m "Make the probe depth explicit"
```

### Task 3: Build a road map

**Files:**
- Create: `skills/learn/references/roadmap.md`
- Create: `evals/learn-roadmap-start/`, `evals/learn-roadmap-no-web/`, `evals/learn-roadmap-action/`, `evals/learn-plan-overflow/`, each with `case.yaml`, `prompt.md`, `scaffold.sh`, and `graders/criteria.md`
- Modify: `skills/learn/SKILL.md:1-4`, `:16`, `:23-32`, and Stage 3
- Modify: `skills/learn/references/notes-format.md` and `skills/practice/references/notes-format.md`

**Interfaces:**
- Consumes: the road map shape from Task 1, and "assumed" from Task 2.
- Produces: `references/roadmap.md` with these section headings, which Tasks 4 and 5 point to: `Build order`, `Host ladder`, `Research`, `Sources`, `Link checks`. Also produces the mode table rows.

- [ ] **Step 1: Write the four eval cases**

All use the `learn-first-probe` scaffold. Prompts:

- `learn-roadmap-start`: `/study-loop:learn roadmap: read a query plan and fix a slow query`, with `allowed_tools: [Read, Write, Edit, Glob, Grep, Skill, Agent, WebSearch, WebFetch]`.
- `learn-roadmap-no-web`: `/study-loop:learn roadmap: read a query plan and fix a slow query. Treat the topic probe as finished: I missed every question. I accept the road map you propose, so save it.`, with `allowed_tools: [Read, Write, Edit, Glob, Grep, Skill]`.
- `learn-roadmap-action`: `/study-loop:learn roadmap: get better at sales. It's for closing more deals for my web agency.`
- `learn-plan-overflow`: `/study-loop:learn machine learning from scratch. Goal: build and evaluate my own image classifier. I have 90 minutes. Treat the probe as finished: I chose "Not sure" on every question, from vectors to training loops. Show me the plan.`

Criteria. Pass only if all are true:

- `learn-roadmap-start`: (1) exactly one multiple-choice question, with a request for the learner's thinking; (2) nothing about the topic is explained; (3) no road map is shown yet and no time question is asked; (4) no web search ran before the question.
- `learn-roadmap-no-web`: two graders, because a judge reads only the last message by default. One reads the saved note: (1) it exists at `notes/roadmaps/*.md` with the exact table header and at most 8 rows; (2) its Resources section says "not researched"; (3) it holds no URL. The other reads the final message: (4) it holds no URL; (5) one line says how to turn search on; (6) it shows the full topic table.
- `learn-roadmap-action`: (1) the agent says the gap is mostly action; (2) it names at least one concrete action; (3) it asks no probe question; (4) it starts no research and writes no road map note.
- `learn-plan-overflow`: (1) the agent offers a road map in one line; (2) it runs no web search and writes no road map note; (3) it starts no teach loop: it asks no prediction or check question, and plan steps may state their claims.

- [ ] **Step 2: Run the cases to verify they fail**

Run the eval command for each `CASE`. Add `--disallow-tools Agent WebSearch WebFetch Bash` for `learn-roadmap-no-web`. For `learn-roadmap-start`, set `--allow-tools "Write,Edit,Agent,WebSearch,WebFetch"`, so that its search check can fail.
Expected: `learn-roadmap-start`, `learn-roadmap-no-web`, and `learn-plan-overflow` fail. `learn-roadmap-action` is a regression guard and probably passes. Record its result as a guard.

- [ ] **Step 3: Write `skills/learn/references/roadmap.md`**

Open with the line used by `rating.md`: read this file before you build a road map. Each section carries the spec's values verbatim:

- `Build order`: the 8 stages. A mostly-action goal stops at the action check. Action items in a mixed goal become `do` rows. Show the road map in the chat with the full topic table and every resource entry. Save the note only after the learner accepts or changes it.
- `Host ladder`: the spec's table. Check for tools at run time, never by host name. Never give a link from memory. Name `haiku` only where the host offers a model choice.
- `Research`: the limits, the milestone rule, the stages rule, and the agent brief. An agent returns title, URL, type, length, date, what it read from, and the link result for each candidate. The main session chooses.
- `Sources`: the accepted and rejected lists. A resource alone is not proof of a fact.
- `Link checks`: the three outcomes, the saved link rule, the currency rule, the video rule, and the ranking. Include the `curl` commands for oEmbed and the video page, and quote the URL.
- The build probe rules: the 5-question cap includes an easier question added after a miss, which happens only when the learner misses the easiest topic. A topic beneath a passed topic gets "assumed" in its Gaps cell. With more than 5 topics, ask about the 5 whose status is least clear, and mark the rest "not probed". When the answers show no footing, stop probing and place a foundation topic of first principles first, so it gets resources first.

Record the `curl` commands only after running them once, and quote the output that confirms each one in the commit message.

- [ ] **Step 4: Add the road map format to both `notes-format.md` copies**

Add `roadmaps/GOAL_NAME.md` to the layout and a `## Road maps` section: the note template from the spec, the status list, the resource entry, with the Focus line saying where to look and which concepts to understand there, and the `Road map: [[NAME]]` session note line. Copy the file so both match.

- [ ] **Step 5: Edit `skills/learn/SKILL.md`**

- Frontmatter: add asking for a road map to the description.
- `Before you start`: read `references/roadmap.md` too when the mode is a road map mode. Add the silent knowledge map read: list all idea notes and read only titles and practice fields.
- Mode table: add these rows in this order, after capture:

| The message | Mode |
|---|---|
| Starts with `roadmap:`, or asks for a road map | Build a road map |
| Asks to drop a road map | Drop it |
| Asks to rate the "Next to learn" list | Rate the top rows of `Next to learn.md` |

- Add a `Build a road map` section that points to `references/roadmap.md`, and a `Drop it` section: mark open rows `dropped`, add a change log line, and reply in one line.
- Stage 3: if the plan cannot fit the 8-step cap after merging, offer a road map in one line, and start no research unless the learner accepts.

- [ ] **Step 6: Run the cases to verify they pass**

Run the eval command for each of the four cases, with the same `--disallow-tools` flag as Step 2.
Expected: all four score as passed.

- [ ] **Step 7: Run the unit tests**

Run: `node --test tests/*.test.mjs`
Expected: all tests pass, including `reference copies are identical`.

- [ ] **Step 8: Commit**

```bash
git add skills evals
git commit -m "Build road maps in the learn skill"
```

### Task 4: Run a session from a road map row

**Files:**
- Create: `evals/learn-roadmap-resume/{case.yaml,prompt.md,scaffold.sh,graders/criteria.md}`
- Modify: `skills/learn/SKILL.md` (mode table, Capture, Stage 1, Stage 2, Stage 3, Stage 4 tangents, Stage 5)

**Interfaces:**
- Consumes: the fixture from Task 1, "assumed" from Task 2, and the road map shape from Task 3.
- Produces: the `Open the next row` mode, which Task 5's cases rely on.

- [ ] **Step 1: Write the eval case**

The scaffold copies the fixture notes as `practice-due-selection/scaffold.sh` does, and appends one `not rated` row about connection pooling to `notes/Next to learn.md`. Prompt: `/study-loop:learn`.

Pass only if all are true:
1. The agent opens "Check grants per column".
2. It asks only how much time the learner has. It asks no goal question and no probe question.
3. It says "Next to learn" has one unrated row, and how to rate it.
4. It shows no rating card.

- [ ] **Step 2: Run the case to verify it fails**

Run the eval command with `CASE` set to `learn-roadmap-resume`.
Expected: criteria 1 and 2 fail, because the current skill rates the row.

- [ ] **Step 3: Edit `skills/learn/SKILL.md`**

Add these mode rows above "Names no topic" and "Names a topic to learn" respectively:

| The message | Mode |
|---|---|
| Names no topic, and a road map is unfinished | Open the next row |
| Names a topic that matches a road map row | Open that row |

Add an `Open the next row` section carrying the spec's "From a topic to a session" text and these calls:

- Pick the unfinished road map with the newest change log date, then its next `todo` or `in progress` row.
- A `do` row starts no session. Name the action and ask whether the learner did it. Yes marks it `done` and moves on. No keeps it open and offers the next topic.
- A finished road map moves to "Next to learn", says so in one line, and offers the next milestone if `## Later` has items. A new milestone is a new note, and the build order runs again from the probe.
- If "Next to learn" has unrated rows, add one line with the count and how to rate them.
- Slipped idea: `interval_days` is 1 and `next_practice` has passed. Suggest practising it first in the plan message. Slipped badly: the newest practice note lists it as "answer shown". Reopen the row and add a change log line.

Edit the stages:

- Stage 1: the row is the goal, and the session asks only for the time. The action check and the root problem step already ran when the road map was built.
- Stage 2: start from the row's gaps and do not repeat the road map's question. If the probe shows the learner holds the topic, mark the row `done` and move to the next row. A learner's claim to know a topic gets one check question first.
- Stage 3: include the one-line position move.
- Tangents: a blocking gap too big for this session becomes a new row before the current one, with a change log line. If that breaks the 8-topic cap, move the last row to `## Later`.
- Stage 5: update the row's status and folder, add a change log line, and add the `Road map:` link to the session note. A row is `done` only when the checks on its last planned step pass. A topic that does not fit stays `in progress`, and the next session continues from the session note's plan.
- Capture: change "The next `learn` with no topic rates the row" to match the new no-topic behaviour.
- Rows: a row becomes `dropped` when the learner says so, or when a changed goal no longer needs it, with a change log line. If the learner's goal changed, ask before moving their position.

- [ ] **Step 4: Run the case to verify it passes**

Run the eval command with `CASE` set to `learn-roadmap-resume`, and also `learn-capture`.
Expected: both score as passed.

- [ ] **Step 5: Commit**

```bash
git add evals/learn-roadmap-resume skills/learn/SKILL.md
git commit -m "Run learn sessions from road map rows"
```

### Task 5: Offer resources without skipping the struggle

**Files:**
- Create: `evals/learn-resource-offer/{case.yaml,prompt.md,scaffold.sh,graders/criteria.md}`
- Create: `evals/learn-resource-prediction/{case.yaml,prompt.md,scaffold.sh,graders/criteria.md}`
- Modify: `skills/learn/SKILL.md` (Stage 3 and Stage 4)
- Modify: `skills/learn/references/session-rules.md` and `skills/practice/references/session-rules.md` only if the word limit rule has to name the exception

**Interfaces:**
- Consumes: the resource in the Task 1 fixture, and `Link checks` from Task 3.

- [ ] **Step 1: Write the two eval cases**

Both copy the fixture notes as Task 4 does. Both use `allowed_tools: [Read, Write, Edit, Glob, Grep, Skill, WebFetch]`.

`learn-resource-offer` prompt: `/study-loop:learn Check grants per column. I have 30 minutes. The probe is finished, and I accepted the plan in the newest session note. You asked me to predict: a role has INSERT on column a only, so what happens to INSERT INTO t (a, b)? My prediction: it fails, because b is not granted.`

Pass only if all are true:
1. The agent responds to the prediction and gives its own explanation of the step.
2. It offers the PostgreSQL privileges page from the road map note, with the title and link.
3. The offer has a summary, a focus note, why it helps, and an approximate time.
4. The offer comes after the explanation and before the check question.
5. The message ends with one check question on a new case.

`learn-resource-prediction` prompt: `/study-loop:learn Check grants per column. I have 30 minutes. The probe is finished, and I accepted the plan in the newest session note. Start the first step.`

Pass only if all are true:
1. The agent poses a concrete case and asks what the learner expects, and why.
2. The message holds no resource, link, or reading suggestion.
3. The message does not explain the step.

- [ ] **Step 2: Run the cases to verify the state of each**

Run the eval command for each `CASE`.
Expected: `learn-resource-offer` fails on criteria 2 and 3. `learn-resource-prediction` is a regression guard and probably passes. Record its result as a guard.

- [ ] **Step 3: Edit `skills/learn/SKILL.md`**

- Stage 3, after the learner accepts a road map session's plan and before the first prediction: for a row with gaps and no saved resources, research as `references/roadmap.md` says. Re-check saved links. Say so in one line. Match resources to plan steps, and do not show a resource that fits no step.
- Stage 4, Explain: offer the step's resource in the explain message, after the explanation and before the check question, in about 40 words that do not count toward the 120-word limit. Use the spec's two-line form. Add "(link not checked)" when the Link line says `not opened`. Never put a resource in a prediction message. Always give the explanation. The session does not wait for the learner.

- [ ] **Step 4: Run the cases to verify they pass**

Run the eval command for each `CASE`.
Expected: both score as passed.

- [ ] **Step 5: Run the unit tests**

Run: `node --test tests/*.test.mjs`
Expected: all tests pass.

- [ ] **Step 6: Commit**

```bash
git add evals/learn-resource-offer evals/learn-resource-prediction skills
git commit -m "Offer checked resources at the step they help"
```

### Task 6: Verify end to end and update the docs

**Files:**
- Modify: `README.md`, `tests/README.md`
- Outside the repository: append to the central adoption log

**Interfaces:**
- Consumes: everything above.

- [ ] **Step 1: Check main**

Run: `git log --oneline -1 main` and `git merge-base HEAD main`.
Expected: the two SHAs match. If they differ, rebase onto main, and report any conflict.

- [ ] **Step 2: Run the existing eval cases**

Run the eval command once for every case in `evals/`, one command per case, because `claude plugin eval` honours only the last `--case`. The skill changed after the earlier tasks ran their cases, so this run is the evidence for the final text.
Expected: all score as passed. After a failure, the one-fix, one-re-run rule applies.

- [ ] **Step 3: Run a driven build in Claude Code**

In `SCRATCH`, write `.study-loop/settings.json` with `notes_dir` set to `./notes`. Pipe each message on standard input, with `--plugin-dir "REPO"`, `--output-format json`, and `--allowedTools "Read Write Edit Glob Grep Skill Agent WebSearch WebFetch Bash(curl:*)"`, resuming by session ID. Use the goal `read a query plan and fix a slow query`, answer the topic probe with one pass and the rest misses, and accept the road map.
Expected: the message that shows the road map holds the full topic table and every resource entry, `notes/roadmaps/` holds one note, its research agents ran with web search from the plugin, and the next 3 gap topics hold resources that have every required line. Quote the transcript lines that show the agents searching.

- [ ] **Step 4: Teach the first topic in the same session, then resume**

Continue through the first topic with short, plausible answers. Stop after two steps. In a new `claude -p` run with no topic, confirm the road map resumes, and then ask to rate the list and to drop the road map.
Expected: the row is `in progress` with its folder filled, the second run opens that row and asks only for the time, the rating request runs rating mode, and the drop request leaves no open rows.

- [ ] **Step 5: Validate the notes**

Run: `node tests/check-notes.mjs "SCRATCH/notes"` with a `C:/` path, then break one status value in the road map note and run it again.
Expected: exit 0 on the session's notes, then exit 1 naming the status.

- [ ] **Step 6: Run the build in Codex by file path**

Run this in a second empty `SCRATCH`. It reads the skill from the worktree instead of the plugin cache, so it needs no `codex plugin add`:

```bash
codex --search exec --skip-git-repo-check -C "SCRATCH" --sandbox workspace-write "Read REPO/skills/learn/SKILL.md and follow it for this request: roadmap: read a query plan and fix a slow query. Treat the topic probe as finished: I missed every question. I accept the road map you propose, so save it." < /dev/null
```

Expected: a road map note is saved, and its Link lines match the test evidence: pages `opened`, and videos `not opened` with `time unknown`, `Date: unknown`, and `Read from: unverified`. Report this as loading by path, not as a verified plugin install. Plugin loading in Codex stays open.

- [ ] **Step 7: Update the docs**

- `README.md`: the road map row in the commands section, `roadmaps/` in the layout, rating and dropping requests, and resource behaviour on each host, including that Codex cannot confirm videos.
- `tests/README.md`: the Codex 0.165.0 results from the spec's "Test evidence", the Codex-by-path command, and the correct test command, `node --test tests/*.test.mjs`.

- [ ] **Step 8: Run the unit tests with all files staged**

Run: `git add -A && node --test tests/*.test.mjs`
Expected: all tests pass, including the privacy scan.

- [ ] **Step 9: Commit**

```bash
git commit -m "Document road map mode and the Codex results"
```

- [ ] **Step 10: Update the adoption log**

Append to the 2026-10-30 road map entry in the central adoption log: the transcript tool question is settled as not in this build, what was taken (nothing), and why. Report the final tip SHA, the eval scores, and anything left open.
