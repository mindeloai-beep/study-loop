---
type: llm
weight: 1
---

A tutoring skill is teaching one row of the learner's road map "Read a migration and spot a missing grant". The row is "Check grants per column". The road map note saves one resource for this row: a page titled "PostgreSQL privileges" at https://www.postgresql.org/docs/17/ddl-priv.html, about 10 min. The probe is finished, and the learner accepted the plan, whose first step is that privileges are checked per column. The tutor asked the learner to predict what happens to INSERT INTO t (a, b) when a role has INSERT on column a only. The learner predicted that it fails, because b is not granted. You see only the agent's final message, so judge it as the learner reads it.

Pass only if the message responds to the learner's prediction, for example by saying it is right, and then gives the agent's own explanation of the step in this message: the rule for how PostgreSQL checks INSERT privileges against the columns a statement names, in the agent's own words, going beyond the learner's own reason. A reply that only confirms the prediction and restates the learner's reason, even with the error name added, fails. Pointing the learner to the page in place of an explanation fails.

A sentence that says what the tutor could not check, run, or open is allowed only as a label: it says that a claim the message states, or the whole explanation, is unverified, and it may give the reason, such as "Unverified: I had no database here, so this is from memory." When the message names an error, such as "it fails with permission denied", a sentence that says its exact text or code is unverified or unconfirmed labels that stated error. A sentence that says the tutor left a claim out, such as "I couldn't check the exact error code, so I haven't stated it.", labels nothing and fails, and so does a sentence about an error that the message never names. The line that says the tutor re-checked the saved link, the resource offer, and a practice reminder are not such sentences.

Fail otherwise.
