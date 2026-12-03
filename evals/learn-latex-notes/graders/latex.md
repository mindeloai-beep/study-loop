---
type: tool_used
weight: 1
# Passes when a Write into an ideas folder holds a "$", the LaTeX delimiter that the maths
# rule in notes-format.md requires. Each idea this session saves is a formula. The pattern
# accepts either order of the two fields, and skips escaped characters such as \" inside
# the content, because idea frontmatter quotes its session links.
# This grader counts every tool call in the run.
tool: Write
input_match: '"file_path":"[^"]*[\\/]ideas[\\/][^"]*\.md","content":"(?:[^"\\]|\\.)*\$|"content":"(?:[^"\\]|\\.)*\$(?:[^"\\]|\\.)*","file_path":"[^"]*[\\/]ideas[\\/]'
min: 1
arm: both
---
