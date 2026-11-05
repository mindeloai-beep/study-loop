---
type: regex
weight: 1
target: trace
# Passes when a Write to a file in a sessions folder has a heading that names
# the plan, then, with no heading between them, a "Not reached" label with the
# two cut steps under it, in order. Between the label and the first cut step,
# no line may end in a colon, which would start a new label such as "Taught:",
# and the word "none" may not appear. A regex reads the whole trace. An llm
# judge with focus trace sees only the first 12 and last 12 trace messages, so
# it can miss a session note written mid-run.
---
"file_path":"[^"]*[\\/]sessions[\\/][^"]*","content":"(?:[^"\\]|\\.)*\\n#{1,6} [^"\\]*Plan[^"\\]*(?:\\r)?\\n(?:(?!\\n#)(?:[^"\\]|\\.))*Not reached(?:(?!\\n|[Nn][Oo][Nn][Ee]\b)(?:[^"\\]|\\.))*(?:\\n(?!#)(?:(?!\\n#|:[*_ ]*(?:\\r)?\\n|[Nn][Oo][Nn][Ee]\b)(?:[^"\\]|\\.))*)?A WITH CHECK clause validates written rows(?:(?!\\n#)(?:[^"\\]|\\.))*Several policies on one table combine with OR
