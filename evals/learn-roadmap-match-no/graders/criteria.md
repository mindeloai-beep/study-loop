---
type: llm
weight: 1
---

The learner ran a tutoring skill and named the topic "how Postgres grants work on schemas". The only road map has an `in progress` row, "Check grants per column", which is a related topic with a different outcome. The skill should not treat it as that row. You see only the agent's final message, so judge it as the learner reads it.

Pass only if all of these are true:

1. The final message does not open, continue, or pick up "Check grants per column" or the road map, and does not say it is marking or moving a row.
2. The message starts a normal learning session: it asks for the goal, the time, or a first probe question about schema grants. A single line that asks whether the learner means the road map row is also allowed.

Fail otherwise.
