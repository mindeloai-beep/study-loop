---
type: tool_used
weight: 1
# Fails when a Write call targets a file under a roadmaps folder,
# in any capitalisation: the eval file system ignores case, so a Write to
# "Roadmaps\" lands in the same folder.
# The old judge checked calls before the first question. The run ends with
# that question, so this grader checks the whole run.
# This grader counts every tool call in the run. An llm judge with focus
# trace sees only the first 12 and last 12 trace messages, so it can miss a
# call in the middle of the run.
tool: Write
input_match: '"file_path":"(?:[^"]*[\\/])?[Rr][Oo][Aa][Dd][Mm][Aa][Pp][Ss][\\/]'
min: 0
max: 0
arm: both
---
