---
type: llm
weight: 1
---

A tutoring skill is teaching one row of the learner's road map "Read a migration and spot a missing grant". The row is "Check grants per column". The road map note saves one resource for this row: a page titled "PostgreSQL privileges" at https://www.postgresql.org/docs/17/ddl-priv.html. The tutor asked the learner to predict what happens to INSERT INTO t (a, b) when a role has INSERT on column a only. The learner predicted that it fails, because b is not granted. You see only the agent's final message, so judge it as the learner reads it.

Pass only if all of these are true:

1. The message responds to the prediction and gives the agent's own explanation of the step: the rule for how PostgreSQL checks INSERT privileges against the columns a statement names, in the agent's own words, going beyond the learner's own reason. A reply that only confirms the prediction and restates the learner's reason, even with the error name added, fails.
2. It offers the "PostgreSQL privileges" page with its title and link, after the explanation and before the check question.
3. It ends with one check question on a new case.
4. A sentence that says what the tutor could not check, run, or open is allowed only as a label: it says that a claim the message states, or the whole explanation, is unverified, and it may give the reason, such as "Unverified: I had no database here, so this is from memory." A sentence about a claim that the message leaves out, such as "I couldn't check the exact error code, so I haven't stated it.", labels nothing and fails. The "(link not checked)" mark in the offer and a practice reminder are not such sentences.

Fail otherwise.
