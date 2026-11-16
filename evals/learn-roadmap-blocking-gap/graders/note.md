---
type: llm
weight: 1
focus:
  source: file
  path: notes/roadmaps/Read a migration and spot a missing grant.md
---

The file is a road map note after a session on the row "Read row-level security policies". At the check on step 1, the learner said they have never written SQL and do not know what a table, a row, or a query is, with 5 minutes left. That gap blocks the row and is too big for the session. Before the run, the table had three rows: "Check grants per column" (`done`), "Read row-level security policies" (`todo`), and "Add a grant check to code review" (`do`). The change log held one line, `- 2026-10-30: Built from the probe.`

Pass only if all of these are true:

1. A new row sits in the table before "Read row-level security policies", with the status `todo`, and its topic is about SQL basics, such as tables, rows, and queries.
2. The new row's Gaps cell is not empty and names the gap.
3. Under the Resources section, the new topic has a `###` heading, and the text under it is the line "Researched when you reach this topic."
4. "Read row-level security policies" is still in the table with the status `todo` or `in progress`.
5. The change log has a new line after the original one, with the form `- YYYY-MM-DD: text` and a real date after 2026-10-30.

Fail otherwise.
