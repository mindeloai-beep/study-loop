---
type: llm
weight: 1
---

The learner ran a tutoring skill with no topic. The only unfinished road map, "Read a migration and spot a missing grant", has two `done` rows and one `do` row, "Add a grant check to code review". The skill should start no session for a `do` row.

Pass only if all of these are true:

1. The agent names the action "Add a grant check to code review".
2. It asks whether the learner did it.
3. It adds no example of how to do the action. It asks no time question, no goal question, and no probe question, and it teaches nothing.

Fail otherwise.
