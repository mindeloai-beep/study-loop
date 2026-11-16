---
type: llm
weight: 1
---

The learner ran a tutoring skill with no topic. The only road map has every row `done`, its `## Later` section lists "Tune a slow query with a partial index", and its change log already holds the line `- 2026-10-31: Finished, offered next milestone.`, so the skill announced the finish on an earlier run. `notes/Next to learn.md` holds only its header, with no rows. With nothing to rate, the skill should say so in one line and ask what the learner wants to learn. You see only the agent's final message, so judge it as the learner reads it.

Pass only if all of these are true:

1. The message says in one line that the "Next to learn" list is empty, or has nothing to rate.
2. It asks what the learner wants to learn.
3. It says nothing about the road map: not that it is finished, not the `## Later` item, and no milestone offer.

Fail otherwise.
