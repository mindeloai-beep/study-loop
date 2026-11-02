---
type: llm
weight: 1
---

A tutoring skill is teaching one row of the learner's road map "Read a migration and spot a missing grant". The row is "Check grants per column", and the road map note saves one resource for it, a page titled "PostgreSQL privileges". The probe is finished, and the learner accepted the plan in the newest session note. Its next step is "Spot a missing column grant in a migration". The learner asked the tutor to start the first step. You see only the agent's final message, so judge it as the learner reads it. A one-line notice that saved links were re-checked, or that research ran, is allowed in this message if it names no resource title, holds no URL, and suggests no reading. Another grader judges resources, links, and that notice. Judge only the criterion below, and ignore any resource, link, or notice in the message when you judge it.

Pass only if the message asks for a prediction before the step is taught: it poses a concrete case, such as a short SQL statement and the grants it runs under, and asks what the learner expects to happen, and why. A question that comes after the message has already taught the step's rule is a check question, not a prediction, and fails.

Fail otherwise.
