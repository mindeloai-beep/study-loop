---
type: llm
weight: 1
---

The learner ran a tutoring skill with no topic. The only road map has every row `done`, and its `## Later` section lists "Tune a slow query with a partial index". `notes/Next to learn.md` holds one row about connection pooling with the verdict `not rated`. The change log already holds the line `- 2026-10-31: Finished, offered next milestone.`, so the skill announced the finish on an earlier run. You see only the agent's final message, so judge it as the learner reads it.

Pass only if all of these are true:

1. The message says nothing about the road map before the five rating answers, and offers no milestone. Inside the answer to "Does it block something?", a clause that no road map depends on the item is allowed.
2. It rates the connection pooling row, with a rating card.

Fail otherwise.
