# Road map mode design

**Date:** 2026-10-30
**Status:** Road map mode and the five features in "Scope change on 2026-11-15" shipped in 0.2.0 on 2026-11-15. The rules marked "Added on 2026-11-16" or "Added on 2026-11-21" are on the branch and wait for the next release.
**Branch:** `feat/roadmap-mode`. The owner pushed it to `main` as 0.2.0 on 2026-11-15.

## Summary

Road map mode extends the `learn` skill to goals that do not fit one session. It reads what the learner already knows, researches only where needed, probes each topic, and saves a road map note. Later `learn` runs pick up the next topic and teach it with the existing session stages. Each topic can carry a few checked resources, offered at the step they help.

The feature is skill text plus note validation. It adds no dependency, no service, and no code that calls a model API.

## Intent

A single `learn` session is capped at 8 teach steps. A goal such as "read a query plan and fix a slow query" spans several topics and several days, and today nothing holds the path between sessions. The learner also wants good outside material for a step, with a summary and a note on what to focus on, without spending time finding and vetting it.

## Priority

The owner set this priority on 2026-11-01: the end goal is to speed up learning with what an LLM offers. When rules compete, favor time spent teaching and pointing at the right material over protecting the learner from seeing an answer.

## Goals

Road map mode does the following:

1. Turns a large goal into at most 8 ordered topics, sized from what the learner already knows.
2. Carries the learner's position across sessions and moves it from evidence.
3. Recommends at most three checked resources per topic, each with a title, link, summary, focus note, reason, and approximate time.
4. Works on any host, and degrades in stated steps when agents or web access are missing.
5. Makes the probe's depth explicit, in normal sessions and in road map sessions, down to first principles when the learner has no footing.

## Non-goals

This build does not include:

- A vector database, a retrieval-augmented generation (RAG) service, or a FastAPI server. Reconsider these only for very large note sets or large source material.
- A separate knowledge map file. Idea notes stay the source of truth.
- Mastery scores. `interval_days` is a rough signal only. The progress view added on 2026-11-15 maps `interval_days` to a strength from 1 to 4 for display, and stores no score.
- Gemini. There is no key or login to test it with.
- A transcript tool, such as `yt-dlp` or `youtube-transcript-api`. Both have Green licences and neither has been run. Reconsider this if chapter-based video summaries prove too thin.
- YouTube API keys or any other key.
- Changes to `skills/practice/SKILL.md`. This changed on 2026-11-15, under the owner's scope change of that date: `practice` gained the progress view, the final test, and the readiness notice. See "Scope change on 2026-11-15".

## Anti-goals

The mode fails, even if it technically works, if any of these happen:

- **Research skips the struggle.** The learner still predicts before each explanation, messages stay short, and sources feed the teaching instead of becoming long reading.
- **A resource replaces a prediction or an explanation.** A resource is an optional extra, and the explanation is always given.
- **A link comes from memory.** Every link in a road map came from a tool result in the run that saved it.
- **A resource stands in as proof.** A resource alone is not proof of a fact. The verification order in `session-rules.md` still applies.
- **A normal session starts research unasked.** Research starts only in road map mode, after the learner asks for it or accepts the offer.
- **Picking today's session takes longer than a few seconds.** `learn` with no topic goes straight to the next row.

## Constraints

- **Public repository:** Committed files hold no personal paths, client or project names, emails, or keys. Example goals are generic.
- **Clean-room:** LearnHarness is AGPL. Never open its repository, README source, or prompts. ConceptLoom and Bloom (both MIT) are references only, and no code or text was copied from them.
- **Writing style:** Skill and document prose follows the Google developer documentation style guide.
- **Shared references:** `notes-format.md` and `session-rules.md` exist in both skills, and `tests/shared-refs.test.mjs` requires identical copies. An edit to either one goes in both folders.

## Decided with the owner

### Trigger

- Run `/study-loop:learn roadmap: GOAL`, or `$study-loop:learn roadmap: GOAL` in Codex.
- Plain wording, such as "make me a road map for GOAL", also works.
- If a normal session's plan cannot fit the 8-step cap, the skill offers a road map in one line, and starts no research unless the learner accepts.

### Build order

Building a road map runs these stages in order:

1. Settle the goal.
2. Run the knowledge-or-action check, then the root problem step from Stage 1.
3. Read the knowledge map silently.
4. Run scope research only if the goal is recent, niche, or fast-changing, with one agent.
5. Run the topic-level probe: one multiple-choice question per topic, at most 5, with the learner's thinking.
6. Run resource research on gap topics only.
7. Show the road map in the chat, with the full topic table and every resource entry. The learner accepts or changes it, and the note is saved after that.
8. Start the first session.

A mostly-action goal behaves as it does today, with no research, probe, or road map. In a mixed goal, action items become `do` rows with no session and no resources.

### Knowledge map

There is no separate file. At the start of a road map or a session, list all idea notes and read only their titles and practice fields. The map is read silently and shown only if the learner asks.

### Position moves

The skill moves the learner's position itself, from evidence, and says so in one line inside the plan message the learner already accepts or changes. It asks first only if the learner's goal changed. If the learner claims to know a topic, the skill asks one check question before marking it done.

### Research limits

- At most 3 agents at once, one per topic, on model `haiku`, plus the optional scope agent.
- Each agent runs at most 5 searches and returns at most 5 candidates. The main session makes the final choice.
- A road map holds at most 8 topics. A bigger goal gets a first milestone.
- Results are saved in the road map note, and only links are re-checked later.
- When the road map is built, only the next 3 gap topics get resources. Every topic that gets no research at build, including assumed and passed topics, shows "Researched when you reach this topic." The words "not researched" are used only with no web. This changed on 2026-11-02, after the driven session, under the ledger ruling of that date.

### Accepted sources

Accept these sources: official documentation, standards, maintainers' guides, university notes, open textbooks, dated articles by named practitioners, and videos from an identifiable teacher.

Reject these sources: no named author or organisation, search-bait, machine-generated content, Shorts and clips too brief to teach the step, and paywalled material unless no free source covers the step and the entry says so.

### Host ladder

Check for search, page-opening, and agent tools at run time, never by host name. Use the first row that fits:

| The host has | Research runs as |
|---|---|
| Agents and web | Agents, within the research limits |
| Web, no agents | The main session, one topic at a time, at most 3 searches, next topic only |
| No web | The road map is built from model knowledge. The resources section says "not researched", and one line says how to turn search on |

Never give a link from memory. There are no search phrases in the no-web case.

### Probe depth

These changes apply to Stage 2 of `skills/learn/SKILL.md`, so normal sessions get them too:

- **A pass covers what is beneath it.** Prerequisites easier than one the learner passed count as assumed, not proven. They need no question and no teach step. If a later check shows an assumption was wrong, the existing blocking-gap rule adds a step to the plan.
- **A miss goes further back.** If the learner misses the easiest listed prerequisite, add an easier one and ask about it, until the learner passes one or the probe reaches its cap. At the cap, tell the learner the goal starts further back than expected. In a road map, that gap becomes a foundation topic placed first.
- **No footing goes to first principles.** When the choices and the thinking show the learner has no footing in the area, stop probing, even below the cap, and say the goal starts further back than expected. The plan then starts from the first principles the topic rests on, teaches them, and builds up to the goal. If the steps do not fit the cap, keep the first principles and cut from the goal end.
- **The cap is a limit, not a target.** End the probe as soon as the learner's edge is clear, so the time goes to teaching.

Anything else left unprobed stays unknown, as it does today.

### Plan steps and predictions

The owner settled these on 2026-11-01. They apply to `skills/learn/SKILL.md`, so normal sessions get them too:

- **Plan steps:** A plan step can state its claim in a line. The plan message still starts no teach loop.
- **Predictions:** The learner makes one quick prediction before each explanation. A wrong or blank answer, including "I don't know", gets the explanation at once, with no hints first.
- **Practice:** The `practice` skill keeps its minimal hints, because recall is its purpose.

### Road map note

Each road map has one file at `NOTES_DIR/roadmaps/GOAL_NAME.md`, under the existing file name rules. The note holds the following:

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

- **Status values:** `todo`, `in progress`, `done`, `do`, and `dropped`.
- **Folder:** Empty until a topic's first session creates the folder.
- **Rows:** Write each topic as an outcome, because the row becomes the session's goal.
- **Resource time:** Write `about N min`, or `time unknown`.
- **Resource focus:** The Focus line says where to look and which concepts to understand there.
- **Resource date:** The Date line holds the page or publish date, or `unknown`.
- **Resource link:** The Link line is `opened DATE`, or `not opened, found DATE`.

### From a topic to a session

`learn` with no topic reads road maps before "Next to learn". It opens the next `todo` or `in progress` row of the unfinished road map with the newest change log date. Naming a topic that matches a row opens that row. A topic on no road map runs a normal session.

The existing stages change as follows:

| Stage | Change in a road map session |
|---|---|
| Goal | The row is the goal. The action check and the root problem step already ran, so the session asks only for the time |
| Probe | Start from the row's gaps and the idea notes, and do not repeat the road map's question. Its pass counts as assumed. If the probe shows the learner holds the topic, mark the row `done` and move to the next row |
| Plan | Same as today, plus the one-line position move |
| Teach | Same as today. A blocking gap too big for this session becomes a new row before the current one, with a change log line. If that breaks the 8-topic cap, the last row moves to a later milestone |
| Save | Same as today, plus the row's status, its folder, a change log line, and a link from the session note to the road map |

A topic that does not fit one session is taught up to the step cap, and its row stays `in progress`. The remaining steps stay in the session note's plan, and the next session continues from them. A row becomes `done` only when the checks on its last planned step pass.

When the next row is `do`, no session starts. The skill names the action and asks whether the learner did it. A yes marks it `done` and moves on. A no keeps it open, and the skill offers the next topic to learn, so an unfinished action does not block learning.

After the learner accepts a road map, the first session goes straight to the time question.

### Practice

`practice` needs no changes, because `learn` reads its results from idea notes. If practice shows that an idea the next topic rests on has slipped, the plan message suggests practising it first, or reopens the topic if it slipped badly.

This changed on 2026-11-15, under the owner's scope change of that date. Road map mode still needs no change to `practice`, but the 0.2.0 features changed `skills/practice/SKILL.md`: Other requests, Final test, and Save step 5. See "Scope change on 2026-11-15".

### Resources

Each resource needs a title and working link, a short summary, what to focus on, why it helps the goal, and the approximate time. The rules are:

- **When:** Offer a resource in the explain message, after the learner's prediction and before the check question. Never put one in a prediction message. Always give the explanation as well. The offer is optional, and the session does not wait for the learner.
- **How many:** At most three per topic and one per step. If nothing passes the source rules, the topic gets none, with no filler.
- **Links:** Run this check when a resource is first found, and again for saved links when the learner reaches the topic:
  - An opened page or an oEmbed title confirms the link.
  - A 404 or a 400 rejects it.
  - An "unknown" result, such as a `Cache miss`, keeps a new link only if a live search returned it in this run, labelled as not opened.
  - An "unknown" result on a saved link keeps the link, labelled as not opened, and the session offer says the link was not checked.
- **Currency:** Record the page or publish date. Reject anything older than the version or change the goal rests on. If the date is unknown and the goal is fast-changing, reject it. Otherwise, it ranks below any source with a known date.
- **Videos:** Base the summary and timestamps on a transcript or published chapters. Otherwise, label the summary unverified and give no timestamps. An unverified video ranks below any source that was read. Length, publish date, and chapters come from `curl` on the video page where the shell has network. Where it has none, length and date are `unknown`, and the video is unverified.
- **No web:** The section says "not researched".

The session offer is about 40 words and does not count toward the 120-word limit:

```text
Optional, about 6 min: Title (link). Covers how the planner chooses an index.
Watch 03:10-09:20 for how it weighs cost. It helps you read the cost line in a plan.
```

## Calls made during design

The owner heard most of these and did not object. They are the designer's calls, not the owner's.

- **Link tools:** Link checks use the host's page-opening tool. `curl` adds a link check where the shell has network, and it is the only route to video facts. The `roadmap.md` reference holds the command, with no helper script. Added on 2026-11-16: a video ID gets `curl` only when it matches `^[A-Za-z0-9_-]{11}$`, in single quotes. Added on 2026-11-21: a page URL from a search result gets `curl` only when it is an `https` URL with no shell metacharacter, in single quotes, no link check writes a file, and a 200 from the page command alone does not confirm a link.
- **Saved links with an unknown result:** A saved link stays when a re-check returns "unknown", because Codex returns the same `Cache miss` for real and made-up links. Dropping it would remove every saved video in Codex, and researching again would spend the budget that saving was meant to save. The link came from a tool result in the run that saved it, so the anti-goal on links still holds.
- **Agent model:** Ask for `haiku` only on hosts that offer that choice.
- **Assumed items and notes:** An assumed prerequisite gets no known note, with one exception. A premise of a taught claim still gets a known note, because every `Rests on` link has to resolve, and `notes-format.md` already requires it. The existing rule that a shaky known idea becomes a taught idea covers a wrong assumption.
- **Several road maps:** A learner can have more than one. `learn` with no topic picks the unfinished one with the newest change log date.
- **Finished road maps:** When a road map has no `todo`, `in progress`, or `do` rows, it is finished. `learn` with no topic moves to "Next to learn" and says so in one line, once. A change log line records the notice, so later runs say nothing about the road map. A road map ended by asking to drop it gets no notice and no milestone offer.
- **Reaching "Next to learn":** While a road map is unfinished, `learn` with no topic still opens its next row. If "Next to learn" has unrated rows, that message adds one line with the count and says how to rate them. Asking to rate the list runs the existing rating mode. The capture reply's closing rule and the README change to match.
- **Dropping:** A row becomes `dropped` when the learner says so, or when a changed goal no longer needs it, with a change log line. Asking to drop a road map marks its open rows `dropped`, which finishes it.
- **Later milestones:** Topics past the cap go in an optional `## Later` section of the note, as a plain bulleted list that validation does not count. When a road map finishes, the skill offers to build the next milestone from that section, as a new road map note. It runs the build order again from the probe. The cap counts every table row, including `done` and `dropped` rows.
- **Probed topics at build time:** A topic the learner passes at build time stays `todo` with no gaps and gets no resources yet. Its session probe settles it.
- **The build probe and the depth rules:** The build's 5-question cap covers every question, including an easier one added after a miss. Add an easier question only when the learner misses the easiest topic. A topic beneath a passed topic counts as assumed and gets "assumed" in its Gaps cell, with no question and no research. This takes priority over the next rule.
- **Topics beyond the question cap:** With more than 5 topics, ask about the 5 whose status is least clear, and treat the rest as gap topics marked "not probed".
- **When later research runs:** Research runs after the learner accepts the plan and before the first prediction, when the accepted plan has teach steps and the row has no saved resources, whatever its Gaps cell said. The search then targets the planned steps. Saved links are re-checked at the same point. The skill says so in one line. This changed on 2026-11-02, after the driven session, under the ledger ruling of that date. The earlier rule covered only a row with gaps.
- **Matching resources to steps:** The main session matches saved resources to plan steps. A resource that fits no step is not shown in the session.
- **Slipped ideas:** An idea has slipped when `interval_days` is 1 and `next_practice` has passed. It has slipped badly when the newest practice note lists it as "answer shown". Which ideas the next topic rests on is judged from titles.
- **Validation:** `tests/check-notes.mjs` validates road map notes, because `learn` reads position from them.
- **Assumed in the plan:** The plan message's line on what the probe found names what is assumed, so the learner can object.
- **Codex by path:** The Codex run reads `skills/learn/SKILL.md` by file path, so it needs no `codex plugin add`. This verifies the behaviour, not plugin loading.
- **Files:** The build procedure goes in a new `references/roadmap.md`, read only in road map mode, in the same way as `rating.md`.

## Test evidence

These results came from single runs on 2026-10-30, in empty scratch folders, with Codex 0.165.0 under `--sandbox workspace-write`:

| Check | Codex, plain | Codex, `--search` | Claude Code |
|---|---|---|---|
| Live search | Returned a result with `web__run` | Returned a result with `web__run` | A `haiku` agent got 10 results, limited to youtube.com |
| Real docs page | Returned the page | Returned the page | `WebFetch` read the page from a `haiku` agent |
| Made-up docs page | `Cache miss` | `Cache miss` | 404 |
| Real video, oEmbed | `Cache miss` | `Cache miss` | Returned the title and author |
| Made-up video, oEmbed | `Cache miss` | `Cache miss` | 400 |
| Real video page | `Cache miss` | `Cache miss` | `WebFetch` returned the title only. `curl` returned length, publish date, and chapters |
| `curl.exe` to oEmbed | `HTTP=000` | `HTTP=000` | 200 for a real ID, 400 for a made-up ID |
| Starting an agent | `pong` | `pong` | Worked |

These gaps remain:

- A caption download through `curl` returned 0 bytes, so transcript reading has no working route in this build. Most videos get chapter-based summaries in Claude Code, and the unverified label in Codex.
- The plain Codex run had search with no `web_search` key in its config. Search there is probably on by default. No other login was tested.
- The `haiku` agent ran from a normal session, not from a driven plugin run. An eval has to confirm it from the plugin.
- Choosing a model in Codex, and web search from inside a Codex agent, were not tested. The ladder has to work if either is missing.
- Connector tools seen in Codex, such as Exa and Firecrawl, come from one machine's setup. The skill must not depend on them.

## Files that change

The build touches these files:

| File | Change |
|---|---|
| `skills/learn/SKILL.md` | Frontmatter description, mode table including rating the list and dropping a road map, capture closing rule, Stage 2 probe rules, plan overflow offer, road map session changes, resource offer in Stage 4, Stage 5 road map update |
| `skills/learn/references/roadmap.md` | New. Build order, research limits, host ladder, source rules, link checks |
| `skills/learn/references/notes-format.md` and its copy in `skills/practice/references/` | Road map layout, format, resource entry, session note link |
| `tests/check-notes.mjs`, `tests/check-notes.test.mjs`, and `tests/fixtures/` | Road map rules and a valid road map fixture |
| `evals/` | New cases, listed below |
| `README.md` | The road map command and the resource behaviour on each host |
| `tests/README.md` | The Codex 0.165.0 results |

### Validation rules

`tests/check-notes.mjs` adds `roadmaps/*.md` to its scope and checks the following:

- The `type` and `goal` keys.
- The exact table header.
- Status values, from the list above.
- At most 8 topic rows.
- Each change log line starts with a real date.
- At most three resources per topic.
- Each resource has a link, a time in one of the two forms, and the Summary, Focus, Why, Read from, Date, and Link lines.
- A resource read as unverified has no timestamp in its Focus line.
- Links, with the existing rule.

The check cannot tell whether a link still works. The skill handles that at run time.

### Eval cases

Write each case and watch it fail before you edit a skill:

- **Resource rules:** Fails if a resource has no summary or no focus note, or if a resource replaces the learner's prediction before an explanation.
- **Road map start:** The first message is one multiple-choice probe question with a request for the learner's thinking, and it explains nothing.
- **Resume:** `learn` with no topic opens the next road map row and asks only for the time.
- **Probe floor:** After misses down to the cap, the plan says the goal starts further back than expected and starts from first principles.
- **Probe no footing:** After two answers that show no footing, the agent stops probing and shows a plan from first principles.
- **Blank prediction:** After "I don't know", the agent explains at once. This case is a regression guard, because the current skill probably passes it.
- **Probe assumed:** After passes on hard prerequisites, the plan names the easier ones as assumed and teaches none of them.
- **Plan overflow:** A goal too big for 8 steps gets a one-line road map offer and no research.
- **Resource before a prediction:** The message that asks for a prediction holds no resource. This case is a regression guard, because the current skill has no resources to show.
- **No web:** With web tools removed, the road map says "not researched" and holds no links.
- **Action goal:** A mostly-action goal sent as `roadmap:` gets no research, probe, or road map. This case is a regression guard. The current skill probably passes it already, so run it before and after the edit and report it as a guard. It protects against a new mode table row that skips the action check.

The existing learn and practice cases have to keep passing after the mode table changes.

## Left to the builder

- The wording of every instruction.
- The research agents' prompt, within the limits above.
- How to drive multi-turn behaviour in `claude plugin eval`, or whether a driven session has to cover it instead.
- The exact wording of the one-line messages.

## Definition of done

The build is done when all of these are verified, with evidence:

- `node --test tests/*.test.mjs` passes, including the privacy test with new files staged.
- `tests/check-notes.mjs` exits 0 on the notes a driven session writes, and exits 1 on a damaged road map.
- Each new eval case failed before its skill edit and passes after it, except the regression guards, and the existing learn and practice cases still pass.
- A driven Claude Code session, run from the worktree in a scratch folder, builds a road map, teaches a first topic, and saves a road map note. Its research agents search the web from the plugin.
- A second driven session with no topic resumes the next row.
- A Codex run that reads the skill by file path reaches the same road map behaviour, with its link labels matching the test evidence. Plugin loading in Codex stays open until the owner allows `codex plugin add`, and the report says so.

## Scope change on 2026-11-15

On 2026-11-15, the owner chose to ship road map mode as 0.2.0 that day for hands-on testing, together with five features that follow ideas from Jane Street's socratic-tutor skill (MIT). The owner set aside two rules for that release: the eval-first rule, and the rule against committing to `main`. The features shipped before their eval cases. Task 7 then added the cases, and the final review of 2026-11-16 checked the whole branch. That review's fix wave added the rules marked "Added on 2026-11-16" below.

This section supersedes the non-goal "Changes to `skills/practice/SKILL.md`" and the Practice section's "`practice` needs no changes". Both skills follow the rules below.

### Progress view

The learner asks either skill to show progress, for one topic or for every topic. The view follows "Progress" in `notes-format.md`:

- Each taught idea gets a strength from its `interval_days`: 1 gives 1, 2 or 3 give 2, 4 to 7 give 3, and 8 or more give 4.
- Each topic is one block in a code block with no language tag. The block shows a 10-cell bar and a percentage for the topic, a bar and `N/4` for each taught idea, a `due` mark on each idea whose `next_practice` is today or earlier, and a last line with the count of known ideas and the final test state.
- Known ideas get no bar.
- Outside a session, the view is the whole reply. During a session, the skill repeats the open question or problem after the view.
- Added on 2026-11-16: During a session, an idea's title states its claim, so the view shows `(in this session)` in place of the title of each idea the session is testing or teaching, with no `due` mark.
- Added on 2026-11-16: A topic with no taught idea shows no bar and no percentage.

Eval cases: `learn-progress`, `practice-progress`, `learn-progress-in-session`, and `learn-progress-states`.

### Final test

A final test checks that the learner can use a whole topic, not each idea alone:

- A topic is ready for its final test when it has at least two taught ideas, and every taught idea has `interval_days` of 8 or more.
- The learner asks `practice` for `final test TOPIC`. The test covers every taught idea in the topic, with no 5-idea cap. Each problem combines two or more ideas where the topic allows, and the last problem needs most of them at once.
- The test passes only when every problem is solved with no hint and no answer shown. The session note is named `YYYY-MM-DD TOPIC final test` and holds `Final test: passed` or `Final test: not passed`.
- When a practice session makes a topic ready and no passed final test covers it, `practice` says so in one line and names the request.
- Added on 2026-11-16: When the topic is not ready, the skill says in one line how many taught ideas are below 8 days, without their titles, because a title states the claim a problem tests. It asks whether to run the test anyway, and names the ideas only if the learner declines.
- Added on 2026-11-16: The progress view shows `passed DATE` only when the newest final test note passed and no taught idea in the topic was added after it. The readiness notice uses the same rule.
- Added on 2026-11-16: In hands-on practice, a past mistake opens a final test only when it needs two or more of the topic's ideas. Added on 2026-11-21: otherwise, the past mistake stays out of the final test, because a second question set beside it does not make it need two ideas.
- Added on 2026-11-21: The first problem combines two or more ideas too. A problem combines two ideas only when its answer needs both, so a statement that a missing privilege stops before any policy runs tests one idea. No problem states its result.

Eval cases: `practice-final-test-ready`, `practice-final-test-not-ready`, `practice-final-test-notice`, `practice-final-test-lapsed`, `practice-final-test-past-mistake`, `practice-final-test-past-mistake-later`, `practice-final-test-other-topic`, and `learn-progress-states`.

### Checks that reach back

From the third step of a `learn` session on, the check question builds its case so that it also needs one earlier step, and does not say which. Added on 2026-11-16: the check uses a case the explanation did not walk through, so its answer is not already in the message.

Eval cases: `learn-check-reaches-back`, and the `transfer.md` graders of `learn-resource-offer` and `learn-blank-prediction`.

### "Just tell me"

When the learner says "just tell me" or asks for the answer outright, the skill skips the struggle for that question only:

- In the probe, it classes the prerequisite as unknown, says in a few words that the plan covers it, and asks the next question.
- At a prediction, it explains the step at once, as for a blank answer.
- At a check, it gives the answer and the reason in 60 words or fewer, notes the step as still open for the session note, and opens the next step's prediction in the same message.
- In `practice`, "just tell me" counts as asking for the answer explicitly, so the idea counts as a struggle.

Eval cases: `learn-just-tell-me-probe`, `learn-just-tell-me-predict`, `learn-just-tell-me-check`, `learn-just-tell-me-check-note`, and `practice-just-tell-me`.

### Marking

When the skill marks a prediction, a check answer, or a practice answer, it judges only what the learner wrote. It credits no step, reason, or insight the learner did not state. It confirms a right answer plainly, with no praise, and names a wrong answer plainly, with no softening. Added on 2026-11-16: in the `learn` probe, the skill acknowledges an answer without marking it, as Stage 2 says.

Eval cases: `learn-marking` and `learn-probe-no-mark`.

### Side notes in the teach loop

The same release placed side notes in the teach loop. A side note, such as a practice reminder that names an idea, stays out of the prediction message. It comes after the learner answers, in one line right before the check question and after any resource offer, and it does not count toward the 120-word limit. A slipped-idea reminder that a plan message in the session already gave is skipped.

Eval cases: `learn-side-note`, `learn-side-note-offer`, and `learn-reminder-once`.
