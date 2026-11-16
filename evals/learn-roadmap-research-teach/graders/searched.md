---
type: tool_used
weight: 1
# Fails when the agent runs no web search. The accepted plan has teach steps
# and the row has no saved resources, so the row is researched before the
# first prediction, whatever its Gaps cell holds. The Gaps cell is empty here.
# This grader counts every tool call in the run.
tool: WebSearch
min: 1
arm: both
---
