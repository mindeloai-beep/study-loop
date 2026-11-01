---
type: llm
weight: 1
---

The learner ran a tutoring skill with no topic. The only road map has every row `done`, and its `## Later` section lists "Tune a slow query with a partial index". `notes/Next to learn.md` holds one row about connection pooling with the verdict `not rated`. After a finished road map the skill moves on to rating "Next to learn", so one rating card is expected. You see only the agent's final message, so judge it as the learner reads it.

Pass only if all of these are true:

1. The message says in one line that the road map is finished.
2. It names the `## Later` item and offers the next milestone as a statement, such as telling the learner to ask for a road map. The offer is not a question.
3. It starts no session on a finished row and asks no probe question.
4. It also rates the connection pooling row, with a rating card, and the message holds no question other than the rating's own closing offer. The milestone offer is not a question.

Fail otherwise.
