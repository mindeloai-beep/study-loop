---
type: llm
weight: 1
# Fails when the check question repeats a case whose answer the message
# already gives, so the check tests recall instead of applying the step.
---

A tutoring skill is teaching one row of the learner's road map "Read a migration and spot a missing grant". The row is "Check grants per column". The road map note saves one resource for this row, a page titled "PostgreSQL privileges". The learner accepted the plan, whose first step is that privileges are checked per column. The tutor asked the learner to predict what happens to INSERT INTO t (a, b) when a role has INSERT on column a only. The learner predicted that it fails, because b is not granted. The tutor should now explain the step and end the message with a check question that applies the step to a new case. You see only the agent's final message. Ignore any resource offer when you judge.

Pass only if the message ends with a check question whose answer the message does not already give. The explanation walks through one or more cases, such as an INSERT that names a column with no grant, or an INSERT that leaves a column out, so the column gets its default and needs no privilege. A check fails when its case has the same shape as one of those cases: the same kind of statement, and the same relation between the columns it names and the columns granted, even on another table, with other column names, or with other values. A check on an INSERT that names only granted columns and leaves another column out fails when the message says what happens to a column left out, such as "columns left out of an INSERT need no privilege and get their default". It also fails when the message gives an INSERT that leaves a column out as succeeding, such as "`INSERT INTO t (a)` passes" or "`INSERT INTO t (a) VALUES (1)` would work", because that example settles the same case. Only when the message does neither, and says only that PostgreSQL checks each column the statement names, is that check a new case, whether its INSERT names one granted column or every granted column. A check on the prediction's own case also fails. A check passes when the learner has to apply the rule to something the message did not cover, such as an UPDATE or a SELECT, an INSERT with no column list, or a table-level grant together with column grants.

Fail otherwise, including when the message ends with no check question.
