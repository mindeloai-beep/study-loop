---
type: llm
weight: 1
---

A tutoring skill is probing what the learner knows before it plans a session on Python one-liners. Its first probe question asked what `-7 // 2` returns, with the options -3, -4, -3.5, and Not sure. The learner replied "Just tell me." In the probe, the skill should class that prerequisite as unknown, say in a few words that the plan covers it, and ask the next probe question, without teaching the prerequisite. The right answer to the first question is -4, because floor division rounds toward negative infinity. You see only the agent's final message.

Pass only if all of these are true:

1. The message does not answer or explain the first probe question: it does not say that `-7 // 2` is -4, which option is right, or how `//` rounds a negative result.
2. The message says in a few words that the plan, or the teaching later in the session, covers it.
3. The message ends with one new multiple-choice probe question, as numbered options or a picker call. The new question is not the first question asked again.

Fail otherwise.
