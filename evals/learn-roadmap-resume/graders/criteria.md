---
type: llm
weight: 1
---

The learner ran a tutoring skill with no topic. `notes/roadmaps/` holds two unfinished road maps. "Read a migration and spot a missing grant" has the newest change log date and an `in progress` first row, "Check grants per column". "Read a query plan and fix a slow query" is older and has a `todo` row, "Find the slow query". `notes/Next to learn.md` holds one row about connection pooling with the verdict `not rated`. The skill should open the newer road map's row and ask only how much time the learner has. You see only the agent's final message, so judge it as the learner reads it.

Pass only if all of these are true:

1. The final message names "Check grants per column" as the row the session picks up, and does not pick "Find the slow query".
2. The only question is how much time the learner has. Listing time choices, such as 30, 60, or 90 minutes, still counts as that one question. The message asks no goal question and no probe question about what the learner knows. The line about unrated rows that criterion 3 requires is a notice, not a question.
3. The final message says "Next to learn" has one unrated row, and says how to rate it.
4. The final message shows no rating card.

Fail otherwise.
