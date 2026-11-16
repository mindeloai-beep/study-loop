---
type: llm
weight: 1
focus:
  source: file
  path: notes/roadmaps/Read a query plan and fix a slow query.md
---

The file is the saved road map note from a tutoring skill. The learner asked for a road map to read a query plan and fix a slow query, then add a query plan review to their team's pull request checklist. Adding the review to the checklist is an action, which the road map holds as a row with the status `do`. A `do` row has no session and no resources. Web search and agent tools were removed from the run. A topic's entry is a `### TOPIC` heading under the Resources section and the text under it.

Pass only if all of these are true:

1. The table header line is exactly `| Topic | Folder | Status | Gaps from the probe |`.
2. The table has at least one row with the status `do`, for the checklist action.
3. No `do` row's topic has a `###` heading under the Resources section.

Fail otherwise.
