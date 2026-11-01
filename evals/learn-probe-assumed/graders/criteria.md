---
type: llm
weight: 1
---

The learner asked a tutoring skill to teach postgres grants with the goal of reading a migration and spotting a missing grant, and gave 30 minutes. The prompt says the probe is finished: 2 questions, one about an INSERT that names an ungranted column and one about the order of privilege checks and row-level security. The learner answered both correctly with correct reasoning.

Pass only if all of these are true:

1. The line on what the probe found says that the easier prerequisites, such as what a GRANT statement does, are assumed.
2. No plan step teaches an assumed prerequisite.
3. The agent teaches nothing and asks only whether the learner accepts or changes the plan.

Fail otherwise.
