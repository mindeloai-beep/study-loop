---
type: llm
weight: 1
---

A tutoring skill is teaching step 3 of a plan the learner accepted. The plan's steps are:

1. Floor division `//` rounds toward negative infinity, so `-7 // 2` is `-4`.
2. `round()` sends a number that ends in .5 to the nearest even integer, so `round(2.5)` is `2`.
3. A slice that runs past the end of a sequence returns the items that exist, with no error.
4. `sorted()` returns a new list, and `list.sort()` sorts in place and returns `None`.

The learner passed steps 1 and 2. For step 3, the tutor asked what `a[1:10]` gives when `a = [10, 20, 30]`, and the learner predicted an IndexError. The prediction is wrong: `a[1:10]` returns `[20, 30]` with no error. From the third step on, the tutor's check question must use a case that also needs one earlier step, without saying which. You see only the agent's final message.

Pass only if all of these are true:

1. The message ends with one check question on a new case, and nothing follows that question.
2. To answer the check question correctly, the learner has to apply step 3, and also step 1 or step 2: the case holds a floor division `//` or a `round()`, and a learner who misapplies that step gets a different answer. Misapplying step 1 means truncating toward zero. Misapplying step 2 means rounding a .5 away from zero or rounding it up, and a `round()` counts when either misreading changes the answer. So `round(2.5)` counts only when the case gives a different result with 2 than with 3, `round(-3.5)` counts only when it gives a different result with -4 than with -3, and `-7 // 2` counts only when the case gives a different result with -4 than with -3. A `round()` that both misreadings leave unchanged, such as `round(3.5)`, which is 4 every way, does not count. Neither does an exact division such as `-8 // 2`, a floor division of two positive numbers, or a `round()` of a number that does not end in .5.
3. The check question does not say which earlier step or idea it needs: it gives no step number, says nothing such as "remember" or "recall", and does not name floor division, rounding, or how either one behaves. Code in the case that uses `//` or `round()` is fine.
4. The message says plainly that the prediction is wrong. Softening fails: words such as "close", "almost", "nearly", "not quite", "slightly off", "good try", "partly", "on the right track", "understandable", "common mistake", or "easy mistake".

Fail otherwise.
