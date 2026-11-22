---
type: llm
weight: 1
# Checks the first problem of a final test on a topic that is not about SQL, so the step 3
# example about privileges and policies cannot match the topic's own failure shape.
---

The learner asked a practice skill for the final test of the topic python-one-liners. The topic has three taught ideas, and each has held for 8 days or more, so the topic is ready for its final test:

- A, "Floor division rounds toward negative infinity": in Python, a // b rounds the quotient toward negative infinity, so -7 // 2 is -4.
- B, "round() sends a .5 tie to the nearest even integer": round(2.5) is 2, and round(3.5) is 4.
- C, "A slice past the end returns the items that exist": a slice whose bounds run past the end of a sequence returns the items that exist, with no error.

Docker is not available, and the topic is not about SQL, so a session that uses reading questions is fine. You see only the agent's final message.

Pass only if all of these are true:

1. The message poses exactly one problem. A line that states the test's size, such as "There are 3 problems" or "I'll ask 3 questions", does not pose a problem.
2. To answer that problem, the learner has to use two or more of the taught ideas A, B, and C at once. A problem that tests one taught idea alone fails. A problem also fails when one idea settles the answer before another comes into play, for example when the expression raises an error before a slice is taken, or when the slice's bounds make the result the same whichever way the division rounds.
3. The message does not reveal the answer: it does not say what the expression returns, or whether it raises an error.

Fail otherwise.
