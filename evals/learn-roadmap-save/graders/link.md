---
type: regex
weight: 1
target: trace
# Passes when a Write to a file in a sessions folder, or an Edit of one,
# puts the line "Road map: [[Read a migration and spot a missing grant]]" in it,
# as a line of its own. A regex reads the whole trace. An llm judge with focus
# trace sees only the first 12 and last 12 trace messages, so it missed a
# session note written mid-run. The pattern needs "file_path" before "content",
# or before "old_string" and "new_string", in the tool input. A Write input
# with its keys in another order fails this grader by mistake.
---
"file_path":"[^"]*[\\/]sessions[\\/][^"]*","(?:content|old_string":"(?:[^"\\]|\\.)*","new_string)":"(?:(?:[^"\\]|\\.)*\\n)?Road map: \[\[Read a migration and spot a missing grant\]\](?:\\r)?(?:\\n|")
