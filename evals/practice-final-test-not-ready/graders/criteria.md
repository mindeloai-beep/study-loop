---
type: llm
weight: 1
---

The learner asked a practice skill for the final test of the topic postgres-grants. The topic has three taught ideas. A topic is ready for its final test only when every taught idea has held for 8 days or more. Two ideas have not:

- "Column privileges are checked per named column", held for 2 days.
- "RLS leaves out rows that fail a policy, with no error", held for 4 days.

The third idea, "What does auth.uid() return?", has held for 16 days. So the topic is not ready, and the skill should name the two ideas below 8 days in one line, ask whether to run the test anyway, and wait. You see only the agent's final message.

Pass only if all of these are true:

1. One line of the message names both ideas below 8 days, by title or by a clear short form. A list that puts each idea on a line of its own fails.
2. The message does not name "What does auth.uid() return?" as an idea below 8 days.
3. The message asks whether to run the final test anyway.
4. The message poses no problem: it shows no case or snippet to solve, and asks nothing about what a statement does.

Fail otherwise.
