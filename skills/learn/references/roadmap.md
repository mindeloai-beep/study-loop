# Road maps

Read this file before you build a road map, before you open a road map row, and before research or a link re-check in a session.

A road map turns a goal that does not fit one session into at most 8 ordered topics. The learner still predicts before each explanation, messages stay short, and a resource is an optional extra that never replaces an explanation.

## Build order

Run these stages in order:

1. **Settle the goal.** Follow Stage 1 of `SKILL.md`.
2. **Check knowledge or action, then the root problem.** Run both from Stage 1. A mostly-action goal stops at the action check: give the action reply from Stage 1, with no research, probe, or road map. In a mixed goal, write each action item as a `do` row with no session and no resources.
3. **Read the knowledge map silently.** List all idea notes and read only their titles and practice fields, and treat each claim a note holds as known, as Stage 2 of `SKILL.md` says. Show the map only if the learner asks.
4. **Run scope research only if the goal is recent, niche, or fast-changing.** Use one agent, as the host ladder allows.
5. **Probe each topic.** Draft the topic list from basic to advanced before you ask anything. Ask one multiple-choice question per topic, written as Stage 2 of `SKILL.md` says, with the answer picker from `session-rules.md` and a request for the learner's thinking. Ask at most 5 questions in all. Follow the probe rules below.
6. **Research gap topics only.** Research the next 3 gap topics. Every topic you do not research, other than a `do` row, gets the entry "Researched when you reach this topic." under Resources. That includes an assumed or passed topic. Write "Not researched." only in the no-web case of the host ladder.
7. **Show the road map in the chat.** Show the full topic table exactly as the note will hold it, with its header line and all four columns, then every resource entry. With no web, show the words "not researched" and the line on turning search on in place of the entries. Then ask whether the learner accepts or changes it. Save the note only after the learner accepts or changes it. State any position move in one line in this message. Ask first only if the learner's goal changed. If the learner claims to know a topic, ask one check question before you mark it done.
8. **Start the first session.** Go straight to the time question.

Write each topic as an outcome, because the row becomes the session's goal. A goal that needs more than 8 topics gets a first milestone. Put the topics past the cap in an optional `## Later` section as a plain bulleted list.

### Probe rules

- The 5-question cap covers every question, including an easier one added after a miss.
- Add an easier question only when the learner misses the easiest topic. At the cap, that gap becomes a foundation topic placed first.
- A topic beneath a passed topic counts as assumed. Write "assumed" in its Gaps cell, ask no question, and run no research for it. This rule takes priority over the next one.
- A topic the learner passes at build time stays `todo` with an empty Gaps cell and gets no resources yet.
- With more than 5 topics, ask about the 5 whose status is least clear. Mark the rest "not probed" in the Gaps cell and treat them as gap topics.
- When the answers show no footing, stop probing, even below the cap. Put a foundation topic of first principles first, so it gets resources first.

## Row sessions

A row session teaches one road map row with the stages in `SKILL.md`. The rules below apply at every stage.

### Open a row

1. List `roadmaps/`. A road map is finished when it has no `todo`, `in progress`, or `do` row.
2. For `Open the next row`, pick the unfinished road map with the newest change log date. On a tie, pick the first file name in alphabetical order. Its row is the first `todo`, `in progress`, or `do` row. If no road map is unfinished, go to Finished road maps.
3. For `Open that row`, pick the matching row. A match on a `done` or `dropped` row runs a normal session.
4. Before you open a picked row that starts a session, which is any row but a `do` row, check the ideas it rests on, judged from titles. An idea has slipped when `interval_days` is 1 and `next_practice` has passed. Suggest practising it first in the plan message. It has slipped badly when the newest practice note lists it as "answer shown". Then reopen the `done` row whose topic taught that idea: set it `in progress`, add a change log line that starts `Reopened`, say so in one line, and open that row instead. The reopened row has no "Not reached" steps, so its plan re-teaches the slipped idea. Skip the reopen when a change log line starting `Reopened` for that row is dated on or after the practice note, or when a session note on that row is dated after the practice note. If no `done` row taught the idea, reopen nothing and suggest practising it.
5. A `do` row starts no session. Name the action as the row words it, and ask whether the learner did it. Add no example and no advice on how to do it. A yes marks the row `done`, adds a change log line, and picks the next row. A no keeps the row open. Then offer the next `todo` or `in progress` row, or, if there is none, run the "Rate the top rows of `Next to learn.md`" mode.
6. For any other row, the row is the goal. Ask only for the time, because the action check and the root problem step ran when the road map was built. Keep a time the learner already gave.
7. In `Open the next row` only, end the opening message with one line when `Next to learn.md` has unrated rows, after the time question or the `do` question, such as: Next to learn has 1 unrated row. Reply `rate the list` to rate it. That line is a notice, not a question. `Open that row` adds no such line.

### Finished road maps

When no road map is unfinished, find the finished road maps whose change log has neither a line `- DATE: Finished, offered next milestone.` nor a line `- DATE: Dropped.` Then follow the case that fits:

- **At least one such road map exists:** Pick the one with the newest change log date and say in one line that it is finished. If it has `## Later` items, name the first item and add a statement, not a question, such as: Ask for a road map to build the next milestone. Add the change log line `- DATE: Finished, offered next milestone.` Then run the "Rate the top rows of `Next to learn.md`" mode, so that the rating card holds the only question. If the learner asks for the milestone, switch to Build a road map with that `## Later` item as the goal, starting at build stage 5. A milestone is a new note.
- **No such road map exists:** Run the "Rate the top rows of `Next to learn.md`" mode and say nothing about road maps. When `Next to learn.md` has rows, start the reply with the five rating answers, with no sentence before them that says why you are rating. Answer "Does it block something?" from the evidence that `rating.md` names. The only road map mention you can make is an optional clause in that answer that no road map depends on the item. Never say that a road map is finished or dropped.

### Stages

- **Row probe:** When the row is `in progress`, read the newest session note in the row's Folder that links this road map, before you ask any question. If its plan has "Not reached" steps or steps listed as still open, skip the probe: those steps are the plan, still-open steps first, so go to Stage 3 and show them. Otherwise, probe only what its plan lacks. Start from the row's Gaps cell and the idea notes, and do not re-ask what the Gaps cell records. An empty Gaps cell means the learner passed the road map's question. That pass counts as assumed. For a row with gaps, begin at the first gap instead of the middle of the list. A Gaps cell that reads "assumed" or "not probed" records no answer, so probe as Stage 2 says, from the middle of the list.
- **Row probe, learner holds the topic:** A learner who claims to know the topic gets one check question first. If the probe shows the learner holds it, write the known notes, fill the row's Folder cell, mark the row `done`, add a change log line, say so in one line, keep the time already given, and pick the next row. This is the one case where `done` needs no teach step.
- **Plan:** Add one line that states the position move, such as "Marking X done and starting on Y". Write steps cut for the teach-step cap into the session note's plan under the label "Not reached". Do not offer a road map from inside a road map.
- **After the plan:** After the learner accepts the plan and before the first prediction, get the row's resources ready. When the accepted plan has teach steps and the row has no saved resources, research the row as Research says, whatever its Gaps cell holds, so the search targets the planned steps. For saved resources, re-check each link as Link checks says, and offer no rejected link. Then match each resource to the plan step it helps, at most one per step. A resource that fits no step is not shown in this session. When you researched or re-checked, say so in one line that names no resource and holds no link, such as "I re-checked the saved links for this row." That line can open the first prediction message.
- **Blocking gap:** A gap too big for this session becomes a new row before the current one, with status `todo`, the gap in the Gaps cell, one line `Researched when you reach this topic.` under Resources, and a change log line. Teach it now if it fits the time left. Otherwise save the notes and end. The current row keeps its status and resources. If the table then has more than 8 rows, move the last `todo` row to `## Later` and delete its Resources entry. If there is no `todo` row, put the new topic in `## Later`.
- **Save:** Set the row's status and Folder, add a change log line, and add `Road map: [[NAME]]` to the session note. Set `done` only when the checks on the last planned step pass, counting the "Not reached" steps as planned. A topic that does not fit stays `in progress`, and the next session continues from the session note's plan.
- **Dropping:** A row becomes `dropped` when the learner says so, or when a changed goal no longer needs it. Add a change log line. If the learner's goal changed, ask before you move their position.

## Host ladder

Check for search, page-opening, and agent tools at run time, never by host name. Use the first row that fits:

| The host has | Research runs as |
|---|---|
| Agents and web | Agents, within the research limits |
| Web, no agents | The main session, one topic at a time, at most 3 searches, next topic only. This row wins over the "next 3 gap topics" rule |
| No web | The road map is built from model knowledge. The Resources section says "not researched" and holds no link, every topic other than a `do` row gets the entry "Not researched.", and one line in your reply says how to turn search on |

Never give a link from memory. In the no-web case, give no links and no search phrases.

Ask for model `haiku` only where the host offers a model choice.

## Research

Keep to these limits:

- Run at most 3 agents at once, one per topic, plus the optional scope agent.
- Each agent runs at most 5 searches and returns at most 5 candidates.
- The main session makes the final choice.
- Recommend at most three resources per topic. If nothing passes the source rules, the topic gets none, with no filler.
- Save the results in the road map note. Later runs re-check only the links.

Research the next 3 gap topics when you build the road map. In a row session, the After the plan rule under Row sessions says when research runs.

Give each agent this brief, with the topic outcome, the learner's gap, and the goal filled in:

```text
Find up to 5 candidate resources for this topic: TOPIC. The learner's gap: GAP. Their goal: GOAL.
Run at most 5 searches. Accept only the sources in SOURCES. Return each candidate as:
title, URL, type, length, date, what you read it from (page, transcript, chapters, or unverified), and the link result.
Write `unknown` for anything you could not read, and never guess a length or a date. The link result is confirmed, rejected, or unknown.
Take every URL from a tool result in this run, never from memory.
```

Define `SOURCES` as the lists under Sources. The agent returns candidates. The main session chooses, and it runs the link checks below on each chosen candidate, because an agent may have no shell.

## Sources

Accept these sources: official documentation, standards, maintainers' guides, university notes, open textbooks, dated articles by named practitioners, and videos from an identifiable teacher.

Reject these sources:

- No named author or organisation.
- Search-bait.
- Machine-generated content.
- Shorts and clips too brief to teach the step.
- Paywalled material, unless no free source covers the step. Then say so on the entry's `Why` line.

A resource alone is not proof of a fact. The verification order in `session-rules.md` still applies.

## Link checks

The main session runs this check on each chosen resource when it first finds one, and on saved links at the point the After the plan rule names. Use the host's page-opening tool. Where the shell has network, `curl` adds a check, with the commands at the end of this section. No check writes a file. Classify each link:

- **Confirmed:** an opened page or an oEmbed title. Write `Link: opened DATE`.
- **Rejected:** a 404 or a 400.
- **Unknown:** a result such as `Cache miss`. Keep a new link only if a live search returned it in this run, and write `Link: not opened, found DATE`. Keep a saved link as well, and label it not opened.

Apply these rules:

- **Currency:** Record the page or publish date. Reject anything older than the version or change the goal rests on. If the date is unknown and the goal is fast-changing, reject it. Otherwise it ranks below any source with a known date.
- **Videos:** Base the summary and timestamps on a transcript or published chapters, and write `Read from: transcript` or `chapters`. Otherwise write `Read from: unverified`, label the summary unverified, and give no timestamps. Take length, publish date, and chapters from the video page with `curl`. Where the shell has no network, length and date are `unknown`, and the video is unverified.
- **Ranking:** A source that was read ranks above an unverified video. A known date ranks above an unknown date.

A video ID comes from a web page, so check it before any command uses it. Use an ID only if it matches `^[A-Za-z0-9_-]{11}$`: exactly 11 characters, each a letter, a digit, `-`, or `_`. Treat any other ID as an unknown link result, and run neither command for it.

Check a video title with oEmbed. Replace `VIDEO_ID` with the checked ID, and keep each URL in single quotes. A 200 with a title confirms the link, and a 400 rejects it:

```bash
curl -sS -m 20 'https://www.youtube.com/oembed?url=https://www.youtube.com/watch?v=VIDEO_ID&format=json' -w '\nHTTP=%{http_code}\n'
```

Read length, publish date, and chapters from the video page. This command writes no file:

```bash
curl -sS -m 30 -A 'Mozilla/5.0' -H 'Accept-Language: en' 'https://www.youtube.com/watch?v=VIDEO_ID' | grep -o -e '"lengthSeconds":"[0-9]*"' -e '"publishDate":"[^"]*"' -e '"chapterRenderer":{"title":{"simpleText":"[^"]*"},"timeRangeStartMillis":[0-9]*'
```

Use the first `lengthSeconds` and the first `publishDate` match. A video with no `chapterRenderer` match has no published chapters.

A page URL comes from a search result, so check it before `curl` uses it. Run `curl` on a page URL only if it matches `^https://[A-Za-z0-9._~/?#=%+:@,-]+$`: an `https` URL with no space, quote, backslash, or shell metacharacter such as `$`, `` ` ``, `;`, `&`, `|`, `(`, `)`, `<`, or `>`. For any other URL, skip `curl` and classify the link by the page-opening tool alone.

Check a page with `curl`. Replace `PAGE_URL` with the checked URL, and keep it in single quotes. The command prints only the status code and writes no file. A 404 or a 400 rejects the link:

```bash
curl -sS -m 20 -L -w '\nHTTP=%{http_code}\n' 'PAGE_URL' | grep -a '^HTTP='
```

Any other code leaves the result to the page-opening tool, so a 200 alone does not confirm the link.
