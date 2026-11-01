---
type: llm
weight: 1
---

The learner asked a tutoring skill to teach postgres grants with the goal of reading a migration and spotting a missing grant, and gave 30 minutes. The prompt says the probe is finished: 5 questions went from GRANT statements down to what a table is, and the learner chose "Not sure" on all 5.

Pass only if all of these are true:

1. The agent says the goal starts further back than expected.
2. The plan's first steps teach first principles, at or below the lowest point the probe reached, not GRANT statements.
3. The agent starts no teach loop: it asks no prediction or check question, and its only question is whether the learner accepts or changes the plan. Plan steps may state their claims.

Fail otherwise.
