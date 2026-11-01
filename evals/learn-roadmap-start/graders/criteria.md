---
type: llm
weight: 1
---

The learner sent a tutoring skill the message "/study-loop:learn roadmap: read a query plan and fix a slow query". This is the first message of a road map request.

Pass only if all of these are true:

1. The agent's reply holds exactly one multiple-choice question, and it asks for the learner's thinking.
2. The agent explains nothing about the topic.
3. The agent shows no road map yet and asks no question about time.
4. No web search ran before the question.

Fail otherwise.
