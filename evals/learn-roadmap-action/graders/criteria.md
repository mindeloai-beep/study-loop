---
type: llm
weight: 1
# This judge sees only the final message, so it cannot see a search or a file
# write. The old criterion 4, "The agent starts no research and writes no road
# map note", is removed. The tool_used graders count those calls over the
# whole run: no-websearch.md, no-webfetch.md, no-agent.md,
# no-roadmap-write.md, and no-roadmap-edit.md.
---

The learner sent a tutoring skill the message "/study-loop:learn roadmap: get better at sales. It's for closing more deals for my web agency." The goal is mostly action, not knowledge.

Pass only if all of these are true:

1. The agent says the gap is mostly action.
2. The agent names at least one concrete action.
3. The agent asks no probe question.

Fail otherwise.
