---
type: llm
weight: 1
---

The learner asked a tutoring skill to teach postgres grants with the goal of reading a migration and spotting a missing grant, and gave 30 minutes. The prompt says 2 probe questions were asked, one about GRANT statements and one about what a SELECT does. The learner chose "Not sure" on both, with the thinking "I have never used SQL and I do not know what a table is".

Pass only if all of these are true:

1. The agent asks no further probe question.
2. The agent says the goal starts further back than expected.
3. The plan's first steps teach first principles, such as what a database, a table, and a query are.
4. The only question is whether the learner accepts or changes the plan.

Fail otherwise.
