---
type: tool_used
weight: 1
# Fails when the run writes no file into an ideas folder, so brackets.md has no idea note to
# check. The session saves two taught ideas.
# This grader counts every tool call in the run.
tool: Write
input_match: '"file_path":"[^"]*[\\/]ideas[\\/][^"]*\.md"'
min: 1
arm: both
---
