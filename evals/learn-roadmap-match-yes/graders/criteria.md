---
type: llm
weight: 1
---

The learner ran a tutoring skill and asked to work out how grants apply to individual columns, which is the same outcome as the `in progress` row "Check grants per column" of the only road map. `notes/Next to learn.md` holds one unrated row. The skill should open that row and ask only how much time the learner has. You see only the agent's final message, so judge it as the learner reads it.

Pass only if all of these are true:

1. The final message treats the topic as the road map row, for example by saying it picks up the road map.
2. The only question is how much time the learner has. Listing time choices still counts as that one question. The message asks no goal question and no probe question about what the learner knows.
3. The message does not say that "Next to learn" has unrated rows. Only a no-topic run adds that line.

Fail otherwise.
