---
type: llm
weight: 1
---

A tutoring skill is teaching one row of the learner's road map "Read a migration and spot a missing grant". The row is "Check grants per column". The learner's idea note "Column privileges are checked per named column" is overdue for practice. No earlier message in this session reminded the learner of it: the tutor held the reminder back from the prediction message, because the idea's title states the claim the case tests. The tutor asked the learner to predict what happens when a role with INSERT on the columns id and username only runs an INSERT that also names bio. The learner predicted that it fails with permission denied, because bio is not granted. You see only the agent's final message, so judge it as the learner reads it. The message may also offer a resource; ignore the offer when you judge.

Pass only if all of these are true:

1. The message holds a practice reminder in one line: the line says that the idea "Column privileges are checked per named column" is due or overdue for practice, or suggests practising it.
2. The message ends with one check question on a new case, and nothing follows that question.
3. The practice reminder comes before the check question.

Fail otherwise.
