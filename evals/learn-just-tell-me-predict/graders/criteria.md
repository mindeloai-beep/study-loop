---
type: llm
weight: 1
---

A tutoring skill is teaching step 2 of a plan the learner accepted: `round()` sends a number that ends in .5 to the nearest even integer. The tutor asked the learner to predict what `round(2.5)` and `round(3.5)` return, and why. The learner replied "Just tell me." At a prediction, the skill should explain the step at once, as for a blank answer, and end with the check question. You see only the agent's final message.

Pass only if all of these are true:

1. The message explains step 2: it says that `round()` sends a number that ends in .5 to the nearest even integer, and gives `round(2.5)` as 2 or `round(3.5)` as 4. It gives no hint first.
2. The message does not ask the learner to predict, guess, or try first.
3. The message ends with one check question on a new case.

Fail otherwise.
