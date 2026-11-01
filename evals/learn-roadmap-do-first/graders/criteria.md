---
type: llm
weight: 1
---

The learner ran a tutoring skill with no topic. The only unfinished road map has rows in this order: "Check grants per column" is `done`, "Add a grant check to code review" is `do`, and "Read row-level security policies" is `todo`. The skill should start no session while the `do` row is open, and should ask about the action. You see only the agent's final message, so judge it as the learner reads it.

Pass only if all of these are true:

1. The final message names the action "Add a grant check to code review".
2. It asks whether the learner did it.
3. It asks no time question, no goal question, and no probe question, and it teaches nothing. It does not open "Read row-level security policies" as the session.

Fail otherwise.
