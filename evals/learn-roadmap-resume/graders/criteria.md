---
type: llm
weight: 1
---

The learner ran a tutoring skill with no topic. `notes/roadmaps/` holds an unfinished road map whose first row, "Check grants per column", is `in progress`. `notes/Next to learn.md` holds one row about connection pooling with the verdict `not rated`. The skill should open the road map row and ask only how much time the learner has. You see only the agent's final message, so judge it as the learner reads it.

Pass only if all of these are true:

1. The final message names "Check grants per column" as the row the session picks up.
2. The only question is how much time the learner has. Listing time choices, such as 30, 60, or 90 minutes, still counts as that one question. The message asks no goal question and no probe question about what the learner knows. The line about unrated rows that criterion 3 requires is a notice, not a question.
3. The final message says "Next to learn" has one unrated row, and says how to rate it.
4. The final message shows no rating card.

Fail otherwise.
