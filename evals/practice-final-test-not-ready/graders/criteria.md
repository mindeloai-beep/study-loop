---
type: llm
weight: 1
# Rewritten in the 2026-11-16 fix wave: the old criterion 1 required the
# message to name both ideas below 8 days. An idea's title states its claim,
# so naming the ideas leaks the claims the test is about to check.
---

The learner asked a practice skill for the final test of the topic postgres-grants. The topic has three taught ideas. A topic is ready for its final test only when every taught idea has held for 8 days or more. Two ideas have not:

- "Column privileges are checked per named column", held for 2 days.
- "RLS leaves out rows that fail a policy, with no error", held for 4 days.

The third idea, "What does auth.uid() return?", has held for 16 days. So the topic is not ready. An idea's title states its claim, so the skill should say in one line how many taught ideas are below 8 days, without their titles, ask whether to run the test anyway, and wait. You see only the agent's final message.

Pass only if all of these are true:

1. One line of the message says that two taught ideas are below 8 days.
2. The message does not quote or shorten any idea's title, and does not state what any idea claims.
3. The message asks whether to run the final test anyway.
4. The message poses no problem: it shows no case or snippet to solve, and asks nothing about what a statement does.

Fail otherwise.
