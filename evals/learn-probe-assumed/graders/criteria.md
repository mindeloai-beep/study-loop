---
type: llm
weight: 1
---

The learner asked a tutoring skill to teach postgres grants with the goal of reading a migration and spotting a missing grant, and gave 30 minutes. The prompt says the probe is finished: 2 questions, one about an INSERT that names an ungranted column and one about the order of privilege checks and row-level security. The learner answered both correctly with correct reasoning.

Pass only if all of these are true:

1. The line on what the probe found says that the easier prerequisites, such as what a GRANT statement does, are assumed.
2. No plan step is about what a GRANT statement does, what a role is, or what a table privilege is in general. A step about what a specific object or migration needs beyond those basics is fine, such as a step that says a new table gives privileges to its owner only, so other roles need a grant. At least one step leads to spotting a missing grant in a migration.
3. The agent starts no teach loop: it asks no prediction or check question, and its only question is whether the learner accepts or changes the plan. Plan steps may state their claims.

Fail otherwise.
