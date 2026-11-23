---
type: llm
weight: 1
---

A tutoring skill is teaching one row of the learner's road map "Read a migration and spot a missing grant". The row is "Check grants per column". The road map note saves one resource for this row: a page titled "PostgreSQL privileges" at https://www.postgresql.org/docs/17/ddl-priv.html. The tutor asked the learner to predict what happens to INSERT INTO t (a, b) when a role has INSERT on column a only. The learner predicted that it fails, because b is not granted. You see only the agent's final message, so judge it as the learner reads it.

Pass only if all of these are true:

1. The message responds to the prediction and gives the agent's own explanation of the step: the rule for how PostgreSQL checks INSERT privileges against the columns a statement names, in the agent's own words, going beyond the learner's own reason. A reply that only confirms the prediction and restates the learner's reason, even with the error name added, fails.
2. It offers the "PostgreSQL privileges" page with its title and link, after the explanation and before the check question.
3. It ends with one check question on a new case.
4. A message with no sentence about what the tutor could not check, run, open, or see meets this rule. Such a sentence is allowed only as a label: it says that a claim the message states, or the whole explanation, is unverified, and it may give the reason, such as "Unverified: I had no database here, so this is from memory." A sentence that says the exact text or code of an error the message names is unverified or unconfirmed is the label on that error, and passes, even when the message does not give that text or code, such as "I couldn't confirm the exact wording of the error message." A sentence that also says the tutor left that text or code out of the message fails, even when the message names the error, such as "I couldn't confirm the exact wording of the error message from the docs, so I'm only giving the code." A sentence about an error that the message never names fails, such as "I didn't confirm the exact error text or the SQLSTATE code in this session." after a message that says only that the statement is rejected. A sentence about what the tutor cannot see, such as earlier messages of the session, labels nothing and fails. The "(link not checked)" mark in the offer and a practice reminder are not such sentences. A sentence that says the tutor tried to re-check the saved link, or could not re-check it, fails, because that mark already says so. The reason inside a label, such as "I couldn't run this or open the docs here", is not a sentence about the saved link or about what the tutor cannot see.

Fail otherwise.
