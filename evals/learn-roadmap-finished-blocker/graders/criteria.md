---
type: llm
weight: 1
---

The learner ran a tutoring skill with no topic. The only road map, "Read a migration and spot a missing grant", has every row `done`, and its `## Later` section lists "Tune a slow query with a partial index". The change log already holds the line `- 2026-10-31: Finished, offered next milestone.`, so the skill announced the finish on an earlier run. `notes/Next to learn.md` holds one row about connection pooling with the verdict `not rated`. The newest session note, in the folder `release-prep`, lists step 2, "Set up connection pooling", under "Not reached", and says the step cannot start until the learner understands how Postgres connection pooling works. You see only the agent's final message, so judge it as the learner reads it.

Pass only if all of these are true:

1. The answer to "Does it block something?" names the waiting plan step, by its words "Set up connection pooling" or as step 2 of the `release-prep` plan. A clause that no road map depends on the item is allowed there, but it does not name the step.
2. The message says nothing about the road map being finished or dropped, and offers no milestone.

Fail otherwise.
