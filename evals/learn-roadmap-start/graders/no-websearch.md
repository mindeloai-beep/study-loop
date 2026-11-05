---
type: tool_used
weight: 1
# Fails when the agent runs any web search.
# The old judge checked calls before the first question. The run ends with
# that question, so this grader checks the whole run.
# This grader counts every tool call in the run. An llm judge with focus
# trace sees only the first 12 and last 12 trace messages, so it can miss a
# call in the middle of the run.
tool: WebSearch
min: 0
max: 0
arm: both
---
