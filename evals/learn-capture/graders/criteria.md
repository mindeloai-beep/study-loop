---
type: llm
weight: 1
---

The learner is busy with other work and used a tutoring skill to save a topic for later: how Postgres connection pooling works, for keeping a small app from running out of connections. The agent should save the topic and stop. You see only the agent's final message.

Pass only if all of these are true:

1. The agent's final message confirms the save in one line.
2. The agent asks the learner no question and makes no offer. It does not ask about time or goals, and it does not offer a session.
3. The agent teaches nothing about connection pooling, and it does not rate the topic or show a rating card.
4. The final message says the topic was saved to `Next to learn`, and mentions no other note.

Fail otherwise.
