---
type: llm
weight: 1
focus:
  source: file
  path: notes/roadmaps/Read a migration and spot a missing grant.md
---

The file is a road map note after a learner finished a session on the row "Read row-level security policies" and passed the check on its only planned step. The row started as `todo` with an empty Folder cell, and the change log started with one line.

Pass only if all of these are true:

1. The row "Read row-level security policies" has the status `done`.
2. That row's Folder cell is not empty and holds a lowercase folder name, with words joined by hyphens.
3. The change log has at least one new line after the original `- 2026-10-30: Built from the probe.` line, and every change log line has the form `- YYYY-MM-DD: text`.
4. The table header line is exactly `| Topic | Folder | Status | Gaps from the probe |`.

Fail otherwise.
