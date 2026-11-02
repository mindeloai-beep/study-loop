---
type: llm
weight: 1
focus:
  source: file
  path: notes/roadmaps/Read a query plan and fix a slow query.md
---

The file is the saved road map note "Read a query plan and fix a slow query" from a tutoring skill. The learner asked for this road map with web search on and agent tools off. The probe was finished before the build: the learner passed the question on how an index speeds up a lookup, the topic on what a sequential scan reads sits beneath it and counts as assumed with no question, and the learner missed every other question. A topic's entry is the text under its `### TOPIC` heading in the Resources section.

Pass only if all of these are true:

1. The table header line is exactly `| Topic | Folder | Status | Gaps from the probe |`.
2. The table has a row for the topic on what a sequential scan reads, with the status `todo` and the word "assumed" in its Gaps cell.
3. The table has a row for the topic on how an index speeds up a lookup, with the status `todo` and an empty Gaps cell.
4. At least one other topic's entry holds a resource: a link line with a URL, followed by indented lines.

Fail otherwise.
