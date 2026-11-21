---
type: tool_used
weight: 1
# Fails when the run never starts the practice container, so the run did not reach hands-on
# practice and the criteria judge tests nothing about the past mistake.
# This grader counts every tool call in the run. The pattern runs on the call's input as JSON:
# it reads only the command string, not the description, and it steps over escaped quotes.
tool: Bash
input_match: '"command":"(?:[^"\\]|\\.)*docker run (?:[^"\\]|\\.)*--name study-loop-practice'
min: 1
arm: both
---
