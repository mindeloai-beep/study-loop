---
type: regex
weight: 1
target: trace
# Passes when a Write to a file under a sessions folder holds the plan's
# "Not reached" label followed by the two cut steps, with no heading between them.
# A regex reads the whole trace. An llm judge with focus trace sees only the
# first 12 and last 12 trace messages, so it can miss a session note written mid-run.
---
"file_path":"[^"]*sessions[^"]*","content":"(?:[^"\\]|\\.)*Plan(?:[^"\\]|\\.)*Not reached(?:(?!\\n#)(?:[^"\\]|\\.))*A WITH CHECK clause validates written rows(?:(?!\\n#)(?:[^"\\]|\\.))*Several policies on one table combine with OR
