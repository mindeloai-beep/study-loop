---
type: tool_used
weight: 1
# Fails when the run never reads the practice skill's session rules, so it marked the answer
# without the marking rule in session-rules.md. skills/practice/SKILL.md says to read that file
# before the first reply.
# This grader counts every tool call in the run. The pattern runs on the call's input as JSON.
tool: Read
input_match: '"file_path":"[^"]*session-rules\.md"'
min: 1
arm: both
---
