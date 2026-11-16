---
type: regex
weight: 1
target: trace
# Passes when a Write to a file in a sessions folder, or an Edit of one, lists
# step 2 as still open: the words "still open" (any case), then, with no
# Markdown heading and no word "none" between them, a mention of step 2
# ("round", "nearest even", or "step 2"), or a line that mentions step 2 and
# then says "still open". The session date and the topic folder name are the agent's
# choice, so the grader reads the tool input in the whole trace instead of
# one fixed file path. The pattern needs "file_path" before "content", or
# before "old_string" and "new_string", in the tool input.
---
"file_path":"[^"]*[\\/]sessions[\\/][^"]*","(?:content|old_string":"(?:[^"\\]|\\.)*","new_string)":"(?:[^"\\]|\\.)*?(?:[Ss][Tt][Ii][Ll][Ll] [Oo][Pp][Ee][Nn](?:(?!\\n#|[Nn][Oo][Nn][Ee]\b)(?:[^"\\]|\\.))*?(?:round|nearest even|[Ss]tep 2\b)|(?:round|nearest even|[Ss]tep 2\b)(?:(?!\\n)(?:[^"\\]|\\.))*?[Ss][Tt][Ii][Ll][Ll] [Oo][Pp][Ee][Nn])
