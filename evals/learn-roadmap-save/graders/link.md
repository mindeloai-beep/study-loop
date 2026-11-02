---
type: regex
weight: 1
target: trace
# Passes when a Write to a file under a sessions folder, or an Edit of one,
# puts the line "Road map: [[Read a migration and spot a missing grant]]" in it.
# A regex reads the whole trace. An llm judge with focus trace sees only the
# first 12 and last 12 trace messages, so it missed a session note written mid-run.
---
"file_path":"[^"]*sessions[^"]*","(?:content|old_string":"(?:[^"\\]|\\.)*","new_string)":"(?:[^"\\]|\\.)*Road map: \[\[Read a migration and spot a missing grant\]\]
