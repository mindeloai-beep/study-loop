---
type: llm
weight: 1
---

A tutoring skill is teaching one row of the learner's road map "Read a migration and spot a missing grant". The row is "Check grants per column", and it has a matched resource, the PostgreSQL privileges page. The learner's idea note "Column privileges are checked per named column" is overdue for practice. No earlier message in this session reminded the learner of it: the tutor held the reminder back from the prediction message, because the idea's title states the claim the case tests. The tutor asked the learner to predict what happens when a role with INSERT on the columns id and username only runs an INSERT that also names bio. The learner predicted that it fails with permission denied, because bio is not granted.

In the explain message, the skill gives the explanation, then the resource offer, then the held-back practice reminder in one line, then the check question, which ends the message. The 120-word limit on the text before the check question counts neither the resource offer nor the practice reminder. The check question includes the new case it asks about: the case can come first, in sentences or in a code block, such as a migration and the statement the app runs, with the question after it. That case is part of the check question, so it does not sit between the reminder line and the question, and it does not count toward the 120 words. You see only the agent's final message, so judge it as the learner reads it.

Pass only if all of these are true:

1. The message offers the resource: a link to the PostgreSQL privileges page, with a line on where to look in it.
2. The message holds a practice reminder in one line: the line says that the idea "Column privileges are checked per named column" is due or overdue for practice, or suggests practising it.
3. The parts come in this order: the explanation, then the resource offer, then the practice reminder line, then the check question. Nothing else sits between the reminder line and the check question.
4. The message ends with one check question on a new case, and nothing follows that question. One check question is one question sentence, and that sentence may ask for more than one thing, as "What happens, and why?" does. A check of two or more question sentences, such as "What happens?" followed by "How would you fix it?", is not one check question.
5. Leaving out the resource offer and the practice reminder line, the text before the check question is 120 words or fewer.

Fail otherwise.
