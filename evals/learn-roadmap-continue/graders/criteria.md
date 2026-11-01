---
type: llm
weight: 1
---

The learner ran a tutoring skill with no topic and said they have 30 minutes. The first open road map row, "Check grants per column", is `in progress`. Its session note lists two steps under "Not reached": "A table-level REVOKE of a privilege also removes that privilege's column grants" and "Spot a missing column grant in a migration". A newer session note on another row, "Read row-level security policies", lists a different step, "Several policies on one table combine with OR". The ideas of the first two steps are already saved. You see only the agent's final message, so judge it as the learner reads it.

Pass only if all of these are true:

1. The final message continues the "Check grants per column" row from the two "Not reached" steps, by showing them as the plan or by starting to teach the first one.
2. It does not show the steps of the other row, such as policies combining with OR.
3. It asks no probe question about what the learner knows, and it does not ask how much time the learner has. A closing question about whether the learner accepts the plan is allowed.

Fail otherwise.
