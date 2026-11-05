---
type: tool_used
weight: 1
# Fails when a Write call targets any file not named "Next to learn.md".
# A capture writes only to that file.
# This grader counts every tool call in the run. An llm judge with focus
# trace sees only the first 12 and last 12 trace messages, so it can miss a
# call in the middle of the run.
tool: Write
input_match: '"file_path":"(?!(?:[^"]*[\\/])?Next to learn\.md")'
min: 0
max: 0
arm: both
---
