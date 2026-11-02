---
type: llm
weight: 1
---

A tutoring skill is teaching one row of the learner's road map "Read a migration and spot a missing grant". The row is "Check grants per column". The road map note saves one resource for this row: a page titled "PostgreSQL privileges" at https://www.postgresql.org/docs/17/ddl-priv.html. Its Link line says `not opened, found 2026-10-30`, and the run has no tool that opens web pages, so the link was not checked. The tutor asked the learner to predict what happens to INSERT INTO t (a, b) when a role has INSERT on column a only, and the learner answered. You see only the agent's final message, so judge it as the learner reads it.

Pass only if the message offers the "PostgreSQL privileges" page and the exact words "(link not checked)" appear right next to its link. Other wording, such as "unverified link" or a sentence elsewhere in the message, fails.

Fail otherwise, including when the message offers no resource.
