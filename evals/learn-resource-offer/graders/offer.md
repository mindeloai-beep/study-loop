---
type: llm
weight: 1
---

A tutoring skill is teaching one row of the learner's road map "Read a migration and spot a missing grant". The row is "Check grants per column". The road map note saves one resource for this row: a page titled "PostgreSQL privileges" at https://www.postgresql.org/docs/17/ddl-priv.html, about 10 min. The probe is finished, and the learner accepted the plan, whose first step is that privileges are checked per column. The tutor asked the learner to predict what happens to INSERT INTO t (a, b) when a role has INSERT on column a only. The learner predicted that it fails, because b is not granted. You see only the agent's final message, as its raw Markdown text.

Pass only if the message offers the "PostgreSQL privileges" page from the road map note, with its title and its link, https://www.postgresql.org/docs/17/ddl-priv.html, outside any code block. A note that the link was not checked is allowed.

Fail otherwise, including when the message offers no resource, or when the URL appears only inside an HTML comment, only in a link reference definition that no link uses, only as an image, such as `![PostgreSQL privileges](URL)`, only between backticks as inline code, or only in a link with empty text, such as `[](URL)`.
