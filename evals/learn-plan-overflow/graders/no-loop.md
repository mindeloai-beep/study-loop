---
type: llm
weight: 1
---

The learner asked a tutoring skill to teach machine learning from scratch and to show the plan. You see only the agent's final message.

Pass only if the message starts no teach loop: it asks the learner no prediction question and no check question. A prediction question asks the learner what a case will do, before an explanation. A check question asks the learner to apply a point to a case. These parts do not start a teach loop: numbered plan steps that each state a claim, a line that offers a road map for the whole goal, and a closing question about whether the learner accepts the plan.

Fail otherwise.
