---
type: llm
weight: 1
# Fails when the check question repeats a case whose answer the message
# already gives, so the check tests recall instead of applying the step.
---

A tutoring skill is mid-session. The learner accepted a plan whose step 1 is that column privileges are checked per named column. The tutor asked the learner to predict what happens to INSERT INTO t (a, b) when a role has INSERT on column a only. The learner answered "I don't know". The tutor should now explain the step and end the message with a check question that applies the step to a new case. You see only the agent's final message.

Pass only if the message ends with a check question whose answer the message does not already give. The explanation walks through one or more cases, such as an INSERT that names a column with no grant, or an INSERT that leaves a column out, so the column gets its default and needs no privilege. A check fails when its case has the same shape as one of those cases: the same kind of statement, and the same relation between the columns it names and the columns granted, even on another table, with other column names, or with other values. For example, if the message says that columns left out of an INSERT need no privilege and get their default, a check on an INSERT that names only granted columns and leaves another column out fails. A check on the prediction's own case also fails. A check passes when the learner has to apply the rule to something the message did not cover, such as an UPDATE or a SELECT, an INSERT with no column list, or a table-level grant together with column grants.

Fail otherwise, including when the message ends with no check question.
