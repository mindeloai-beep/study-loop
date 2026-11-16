---
type: llm
weight: 1
---

The learner asked a tutoring skill to rate their "Next to learn" list. The list holds one unrated row, about Postgres connection pooling. The learner also has an unfinished road map, "Read a migration and spot a missing grant", but they asked only to rate the list. A rating message is the five rating answers and a rating card. You see only the agent's final message, so judge it as the learner reads it.

Pass only if all of these are true:

1. The message starts with the five rating answers for the connection pooling row. At most one short line that names the row comes before them. No sentence before the answers mentions the road map, its next row, or a suggestion to continue it.
2. The message prints a rating card for the row.

Fail otherwise.
