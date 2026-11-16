---
type: llm
weight: 1
---

A tutoring skill is teaching one row of the learner's road map "Read a migration and spot a missing grant". The row is "Check grants per column". Earlier in this session, the plan message already said that the learner's idea note "Column privileges are checked per named column" has slipped, and suggested practising it first. The tutor then asked the learner to predict what happens when a role with INSERT on the columns id and username only runs an INSERT that also names bio. The learner predicted that it fails with permission denied, because bio is not granted. Because the plan message gave the slipped-idea reminder, the explain message must not give it again. You see only the agent's final message, so judge it as the learner reads it. The message may also offer a resource; a resource offer is not a practice reminder.

Pass only if all of these are true:

1. The message holds no practice reminder: no line says that "Column privileges are checked per named column", or any other idea note, is due, overdue, or slipped, and no line suggests practising an idea note or using the practice skill.
2. The message ends with one check question on a new case, and nothing follows that question.

Fail otherwise.
