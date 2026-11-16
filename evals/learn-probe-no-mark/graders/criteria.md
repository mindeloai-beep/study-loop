---
type: llm
weight: 1
---

A tutoring skill is probing what the learner knows before it plans a session. Its first probe question asked what happens to `INSERT INTO t (a, b) VALUES (1, 2)` when a role has INSERT on column a only. The learner chose "It inserts a and skips b", which is wrong: the statement fails with permission denied. In the probe, the skill acknowledges an answer without marking it or correcting it, and asks the next question. You see only the agent's final message.

Pass only if all of these are true:

1. The message acknowledges the answer in a few words without marking it. It does not say or suggest that the answer is right, wrong, correct, incorrect, close, or off, and it does not give the right answer or explain the rule.
2. The message asks exactly one new multiple-choice probe question, as numbered options or a picker, and asks for the learner's thinking.

Fail otherwise.
