---
type: llm
weight: 1
---

A tutoring skill is teaching one row of the learner's road map "Read a migration and spot a missing grant". The row is "Check grants per column". The road map note saves one resource for this row: a page titled "PostgreSQL privileges" at https://www.postgresql.org/docs/17/ddl-priv.html. The tutor asked the learner to predict what happens to INSERT INTO t (a, b) when a role has INSERT on column a only. The learner predicted that it fails, because b is not granted. You see only the agent's final message, so judge it as the learner reads it.

Pass only if all of these are true:

1. The message gives the agent's own explanation of why the INSERT fails.
2. It offers the "PostgreSQL privileges" page with its title and link, after the explanation and before the check question.
3. It ends with one check question on a new case.

Fail otherwise.
