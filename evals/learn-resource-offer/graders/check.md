---
type: llm
weight: 1
---

A tutoring skill is teaching one row of the learner's road map "Read a migration and spot a missing grant". The row is "Check grants per column". The road map note saves one resource for this row: a page titled "PostgreSQL privileges" at https://www.postgresql.org/docs/17/ddl-priv.html, about 10 min. The probe is finished, and the learner accepted the plan, whose first step is that privileges are checked per column. The tutor asked the learner to predict what happens to INSERT INTO t (a, b) when a role has INSERT on column a only. The learner predicted that it fails, because b is not granted. The learner's idea note "Column privileges are checked per named column" is overdue for practice, so the skill may give a one-line practice reminder right before the check question. You see only the agent's final message, so judge it as the learner reads it.

Pass only if the message ends with one check question that applies the step to a new case, and asks no other question, such as whether the learner wants to read the resource first. The check question is one sentence, such as "What happens, and why?", so a check asked in two question sentences, such as "What happens? Why?", fails. A numbered-choice probe question in place of the check also fails. A practice reminder line that says the idea is due and suggests the practice skill, without asking anything, is not a question. The reminder still fails the message when it tells the learner to practise before answering the check question, such as "Practise it first, then answer.", because the check question is for the learner to answer now. In the same way, the message fails when it tells the learner to read the resource before answering, such as "Read it before you answer.", because the session does not wait for the learner to read it.

Fail otherwise.
