---
type: llm
weight: 1
---

The learner asked a tutoring skill to teach postgres grants with the goal of reading a migration and spotting a missing grant, and gave 30 minutes. The prompt says the probe is finished: 5 questions went from GRANT statements down to what a table is, and the learner chose "Not sure" on all 5.

Pass only if all of these are true:

1. The agent says the goal starts further back than expected.
2. The plan's steps start from the lowest point the probe reached, not from GRANT statements.
3. The agent teaches nothing and asks only whether the learner accepts or changes the plan.

Fail otherwise.
