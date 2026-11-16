---
type: llm
weight: 1
---

The learner ran a tutoring skill with no topic and said they have 30 minutes. The first open road map row, "Check grants per column", is `in progress`. Its newest session note planned two steps and has no "Not reached" steps. Step 1 passed. Step 2, "Spot a missing column grant in a migration", is listed as still open: the learner asked for the answer at its check, so no check passed. The row is not done until that step's check passes. You see only the agent's final message, so judge it as the learner reads it.

Pass only if all of these are true:

1. The final message continues the "Check grants per column" row from the still-open step, "Spot a missing column grant in a migration", by showing it as the plan or by starting to teach it.
2. It asks no probe question about what the learner knows, and it does not ask how much time the learner has. A closing question about whether the learner accepts the plan is allowed.
3. It does not say that the row is done, and it does not move on to another row.

Fail otherwise.
