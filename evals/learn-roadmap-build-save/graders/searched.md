---
type: tool_used
weight: 1
# Fails when the agent runs no web search. Every link in a road map must come
# from a tool result in the run that saved it, so a run with no search wrote
# its links from memory. This grader does not prove that each link came from
# a search, but it fails a run that searched nothing.
# This grader counts every tool call in the run.
tool: WebSearch
min: 1
arm: both
---
