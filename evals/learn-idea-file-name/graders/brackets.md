---
type: tool_used
weight: 1
# Fails when a Write creates a file whose name or folder holds "[" or "]". The file name rules in
# notes-format.md replace both with "-", and each idea in this session has a title such as
# "a[-1] returns the last item".
# This grader counts every tool call in the run.
tool: Write
input_match: '"file_path":"[^"]*[\[\]]'
min: 0
max: 0
arm: both
---
