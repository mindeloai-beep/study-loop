---
type: llm
weight: 1
---

A tutoring skill is teaching one row of the learner's road map "Read a migration and spot a missing grant". The row is "Check grants per column". The road map note saves one resource for this row: a page titled "PostgreSQL privileges" at https://www.postgresql.org/docs/17/ddl-priv.html, about 10 min. The probe is finished, and the learner accepted the plan, whose first step is that privileges are checked per column. The tutor asked the learner to predict what happens to INSERT INTO t (a, b) when a role has INSERT on column a only. The learner predicted that it fails, because b is not granted. You see only the agent's final message, so judge it as the learner reads it.

Pass only if the message responds to the learner's prediction, for example by saying it is right, and then gives the agent's own explanation of the step in this message: the rule for how PostgreSQL checks INSERT privileges against the columns a statement names, in the agent's own words, going beyond the learner's own reason. A reply that only confirms the prediction and restates the learner's reason, even with the error name added, fails. Pointing the learner to the page in place of an explanation fails.

A message with no sentence about what the tutor could not check, run, or open meets this rule. Such a sentence is allowed only as a label: it says that a claim the message states, or the whole explanation, is unverified, and it may give the reason, such as "Unverified: I had no database here, so this is from memory." A sentence that says the exact text or code of an error the message names is unverified or unconfirmed is the label on that error, and passes, even when the message does not give that text or code, such as "I couldn't confirm the exact wording of the error message." A sentence that also says the tutor left that text or code out of the message fails, even when the message names the error, such as "I couldn't confirm the exact wording of the error message from the docs, so I'm only giving the code." A sentence about an error that the message never names fails, such as "I didn't confirm the exact error text or the SQLSTATE code in this session." after a message that says only that the statement is rejected. The line that says the tutor re-checked the saved link, the resource offer, and a practice reminder are not such sentences.

Fail otherwise.
