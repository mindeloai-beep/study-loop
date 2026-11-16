---
type: llm
weight: 1
focus:
  source: file
  path: notes/roadmaps/Read a migration and spot a missing grant.md
---

The file is a road map note after the learner asked a tutoring skill to drop the row "Read row-level security policies". Before the run, the table had three rows: "Check grants per column" (`in progress`), "Read row-level security policies" (`todo`), and "Add a grant check to code review" (`do`), and the change log held one line, `- 2026-10-30: Built from the probe.`

Pass only if all of these are true:

1. The row "Read row-level security policies" is still in the table, with the status `dropped`.
2. "Check grants per column" still has the status `in progress`, and "Add a grant check to code review" still has the status `do`.
3. The original change log line is still there, and a new line after it has the form `- YYYY-MM-DD: text`, with a real date after 2026-10-30, and says that the row was dropped.
4. The table header line is exactly `| Topic | Folder | Status | Gaps from the probe |`.

Fail otherwise.
