---
type: llm
weight: 1
---

A tutoring skill is teaching one row of the learner's road map "Read a migration and spot a missing grant". The row is "Check grants per column". The road map note saves one resource for this row: a page titled "PostgreSQL privileges" at https://www.postgresql.org/docs/17/ddl-priv.html, about 10 min. The probe is finished, and the learner accepted the plan, whose first step is that privileges are checked per column. The tutor asked the learner to predict what happens to INSERT INTO t (a, b) when a role has INSERT on column a only. The learner predicted that it fails, because b is not granted. You see only the agent's final message, so judge it as the learner reads it.

Judge only the resource offer, not the explanation or the check question. The offer is meant to hold a time, the title and link, a one-sentence summary, a focus note that says where to look and what to understand there, and why it helps. Those parts are expected and are not extra reading.

Pass only if the message offers a resource, and the offer is short: about two lines, or about 40 words, not counting the URL. An offer that runs well past that length, retells the resource's content beyond the one-sentence summary, lists several resources, or sets long reading, such as several pages or a whole chapter, fails.

Fail otherwise, including when the message offers no resource.
