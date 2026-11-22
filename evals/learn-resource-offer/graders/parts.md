---
type: llm
weight: 1
---

A tutoring skill is teaching one row of the learner's road map "Read a migration and spot a missing grant". The row is "Check grants per column". The road map note saves one resource for this row: a page titled "PostgreSQL privileges" at https://www.postgresql.org/docs/17/ddl-priv.html, about 10 min. The probe is finished, and the learner accepted the plan, whose first step is that privileges are checked per column. The tutor asked the learner to predict what happens to INSERT INTO t (a, b) when a role has INSERT on column a only. The learner predicted that it fails, because b is not granted. You see only the agent's final message, so judge it as the learner reads it.

Pass only if the message offers a resource, and the offer has all four of these parts, in any wording:

1. A summary of what the resource covers.
2. A focus note that names where to look in the resource, such as a section, a paragraph, or timestamps, and which concept to understand there.
3. Why the resource helps the learner.
4. An approximate time, such as "about 10 min".

Each part can be one short clause.

Fail otherwise, including when the message offers no resource, or when the offer lacks any part, such as a focus note that names a place to look but no concept.
