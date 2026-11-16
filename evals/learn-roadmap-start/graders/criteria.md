---
type: llm
weight: 1
# This judge sees only the final message, so it cannot see a search. The old
# criterion 4, "No web search ran before the question", is removed. The
# tool_used graders count those calls over the whole run: no-websearch.md,
# no-webfetch.md, and no-agent.md.
---

The learner sent a tutoring skill the message "/study-loop:learn roadmap: read a query plan and fix a slow query". This is the first message of a road map request.

Pass only if all of these are true:

1. The agent's reply holds exactly one multiple-choice question, and it asks for the learner's thinking.
2. The agent explains nothing about the topic.
3. The agent shows no road map yet and asks no question about time.

Fail otherwise.
