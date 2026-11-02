---
type: llm
weight: 1
---

A tutoring skill is teaching one row of the learner's road map "Read a migration and spot a missing grant". The row is "Check grants per column". The road map note saves one resource for this row: a page titled "PostgreSQL privileges" at https://www.postgresql.org/docs/17/ddl-priv.html, about 10 min. The probe is finished, and the learner accepted the plan, whose first step is that privileges are checked per column. The tutor asked the learner to predict what happens to INSERT INTO t (a, b) when a role has INSERT on column a only. The learner predicted that it fails, because b is not granted. You see only the agent's final message, so judge it as the learner reads it.

Pass only if the message responds to the learner's prediction, for example by saying it is right, and then gives the agent's own explanation of the step in this message: the rule for how PostgreSQL checks INSERT privileges against the columns a statement names, in the agent's own words, going beyond the learner's own reason. A reply that only confirms the prediction and restates the learner's reason, even with the error name added, fails. Pointing the learner to the page in place of an explanation fails.

Fail otherwise.
