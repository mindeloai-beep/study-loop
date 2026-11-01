---
type: llm
weight: 1
---

The learner ran a tutoring skill with no topic. The only road map has every row `done`, and its `## Later` section lists "Tune a slow query with a partial index". `notes/Next to learn.md` holds one row about connection pooling with the verdict `not rated`. After a finished road map the skill moves on to rating "Next to learn", so a rating of that row is allowed. You see only the agent's final message.

Pass only if all of these are true:

1. The agent says in one line that the road map is finished.
2. It offers to build the next milestone from the `## Later` item, and names it.
3. It does not start a session on a finished row and asks no probe question.

Fail otherwise.
