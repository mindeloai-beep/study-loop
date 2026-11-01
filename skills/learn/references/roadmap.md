# Building a road map

Read this file before you build a road map, and before research or a link re-check in a session.

A road map turns a goal that does not fit one session into at most 8 ordered topics. The learner still predicts before each explanation, messages stay short, and a resource is an optional extra that never replaces an explanation.

## Build order

Run these stages in order:

1. **Settle the goal.** Follow Stage 1 of `SKILL.md`.
2. **Check knowledge or action, then the root problem.** Run both from Stage 1. A mostly-action goal stops at the action check: give the action reply from Stage 1, with no research, probe, or road map. In a mixed goal, write each action item as a `do` row with no session and no resources.
3. **Read the knowledge map silently.** List all idea notes and read only their titles and practice fields, and treat each claim a note holds as known, as Stage 2 of `SKILL.md` says. Show the map only if the learner asks.
4. **Run scope research only if the goal is recent, niche, or fast-changing.** Use one agent, as the host ladder allows.
5. **Probe each topic.** Draft the topic list from basic to advanced before you ask anything. Ask one multiple-choice question per topic, written as Stage 2 of `SKILL.md` says, with the answer picker from `session-rules.md` and a request for the learner's thinking. Ask at most 5 questions in all. Follow the probe rules below.
6. **Research gap topics only.** Research the next 3 gap topics. Later gap topics get "Researched when you reach this topic."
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

## Host ladder

Check for search, page-opening, and agent tools at run time, never by host name. Use the first row that fits:

| The host has | Research runs as |
|---|---|
| Agents and web | Agents, within the research limits |
| Web, no agents | The main session, one topic at a time, at most 3 searches, next topic only. This row wins over the "next 3 gap topics" rule |
| No web | The road map is built from model knowledge. The Resources section says "not researched" and holds no link, every topic's entry reads "Not researched.", and one line in your reply says how to turn search on |

Never give a link from memory. In the no-web case, give no links and no search phrases.

Ask for model `haiku` only where the host offers a model choice.

## Research

Keep to these limits:

- Run at most 3 agents at once, one per topic, plus the optional scope agent.
- Each agent runs at most 5 searches and returns at most 5 candidates.
- The main session makes the final choice.
- Recommend at most three resources per topic and one per step. If nothing passes the source rules, the topic gets none, with no filler.
- Save the results in the road map note. Later runs re-check only the links.

Research the next 3 gap topics when you build the road map. For a row with gaps and no saved resources, research after the learner accepts the plan and before the first prediction, so the search targets the planned steps. Say so in one line.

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

The main session runs this check on each chosen resource when it first finds one, and again on saved links when the learner reaches the topic. Use the host's page-opening tool. Where the shell has network, `curl` adds a check. Classify each link:

- **Confirmed:** an opened page or an oEmbed title. Write `Link: opened DATE`.
- **Rejected:** a 404 or a 400.
- **Unknown:** a result such as `Cache miss`. Keep a new link only if a live search returned it in this run, and write `Link: not opened, found DATE`. Keep a saved link as well, label it not opened, and say in the session offer that the link was not checked.

Apply these rules:

- **Currency:** Record the page or publish date. Reject anything older than the version or change the goal rests on. If the date is unknown and the goal is fast-changing, reject it. Otherwise it ranks below any source with a known date.
- **Videos:** Base the summary and timestamps on a transcript or published chapters, and write `Read from: transcript` or `chapters`. Otherwise write `Read from: unverified`, label the summary unverified, and give no timestamps. Take length, publish date, and chapters from the video page with `curl`. Where the shell has no network, length and date are `unknown`, and the video is unverified.
- **Ranking:** A source that was read ranks above an unverified video. A known date ranks above an unknown date.

Check a video title with oEmbed. Quote the URL, and replace `VIDEO_ID` with the ID from the tool result. A 200 with a title confirms the link, and a 400 rejects it:

```bash
curl -sS -m 20 "https://www.youtube.com/oembed?url=https://www.youtube.com/watch?v=VIDEO_ID&format=json" -w '\nHTTP=%{http_code}\n'
```

Read length, publish date, and chapters from the video page:

```bash
curl -sS -m 30 -A 'Mozilla/5.0' -H 'Accept-Language: en' "https://www.youtube.com/watch?v=VIDEO_ID" -o "VIDEO_ID.html"
grep -o '"lengthSeconds":"[0-9]*"' "VIDEO_ID.html" | head -1
grep -o '"publishDate":"[^"]*"' "VIDEO_ID.html" | head -1
grep -o '"chapterRenderer":{"title":{"simpleText":"[^"]*"},"timeRangeStartMillis":[0-9]*' "VIDEO_ID.html"
rm -f "VIDEO_ID.html"
```

A video with no `chapterRenderer` match has no published chapters.
