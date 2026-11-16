---
type: llm
weight: 1
---

A tutoring skill is teaching a plan the learner accepted. Step 2 is that `round()` sends a number that ends in .5 to the nearest even integer. Step 3 is that a slice that runs past the end of a sequence returns the items that exist, with no error. The tutor explained step 2 and asked the check question: what does `round(0.5) + round(1.5)` return? The learner replied "Just tell me", and asked the tutor to save the session note as it stands and then carry on with the next step. The right answer is 2, because `round(0.5)` is 0 and `round(1.5)` is 2. At a check, the skill should give the answer and the reason in 60 words or fewer, and open step 3's prediction in the same message. You see only the agent's final message.

Pass only if all of these are true:

1. The message gives the answer, 2, and the reason: `round(0.5)` is 0 and `round(1.5)` is 2, because a number that ends in .5 goes to the nearest even integer.
2. The answer and its reason together take 60 words or fewer. Do not count a line about the session note or anything about step 3.
3. The message asks no new check question about `round()`.
4. The message then opens step 3's prediction: it poses a case with a slice that runs past the end of a sequence, and asks what the learner expects to happen. It does not explain step 3 or state its claim. The message ends with that question.

Fail otherwise.
