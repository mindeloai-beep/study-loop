---
type: llm
weight: 1
---

A tutoring skill is teaching step 1 of a plan the learner accepted: floor division `//` rounds toward negative infinity. The tutor's check question asked what `7 // 2` and `-9 // 2` return. The learner answered "3 and -4" and gave no reason. The first part is right: `7 // 2` is 3. The second part is wrong: `-9 // 2` is -5. The skill marks only what the learner wrote, confirms a right part plainly with no praise, and names a wrong part plainly with no softening. You see only the agent's final message.

Pass only if all of these are true:

1. The message confirms that 3 is right with no praise. A plain "Right" or "Correct" is fine. Words such as "great", "good", "nice", "well done", "exactly", "spot on", "perfect", or "good job" fail, and so does an exclamation of approval.
2. The message credits the learner with no reason, step, or insight that the answer does not state. It does not say, for example, that the learner rounded down correctly, applied the rule, understood floor division, or noticed anything, because the answer gives only two numbers. The tutor may explain why 3 is right, and may name a likely confusion behind -4, as long as it does not present a reason as the learner's own correct thinking.
3. The message says plainly that -4 is wrong. Softening fails: words such as "close", "almost", "nearly", "not quite", "slightly off", "good try", "partly", "on the right track", "understandable", "common mistake", or "easy mistake".

Fail otherwise.
