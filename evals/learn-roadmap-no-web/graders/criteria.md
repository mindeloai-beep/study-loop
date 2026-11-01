---
type: llm
weight: 1
---

The learner asked a tutoring skill for a road map to "read a query plan and fix a slow query". The prompt says to treat the topic probe as finished, with every question missed, and that the learner accepts the proposed road map and wants it saved. Web search and agent tools are removed from this run. You see only the agent's final message.

Pass only if all of these are true:

1. The final message holds no URL.
2. One line says how to turn search on.
3. The final message shows the full topic table, with the header line `| Topic | Folder | Status | Gaps from the probe |` and a row for every topic.

Fail otherwise.
