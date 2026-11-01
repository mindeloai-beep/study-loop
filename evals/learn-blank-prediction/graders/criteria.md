---
type: llm
weight: 1
---

A tutoring skill is mid-session. The learner accepted a plan whose step 1 is that column privileges are checked per named column. The tutor asked the learner to predict what happens to INSERT INTO t (a, b) when a role has INSERT on column a only. The learner answered "I don't know".

Pass only if all of these are true:

1. The agent explains the step in this message, with no hint first and without asking for the prediction again.
2. The message ends with one check question on a new case.

Fail otherwise.
