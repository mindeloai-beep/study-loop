---
type: regex
weight: 1
target: trace
# Passes when a Write to a file in a sessions folder, or an Edit of one, lists
# step 2 as still open in one of two forms:
# - Line form: one line names step 2 ("Step 2", "round", "nearest even", or a
#   list item "2.") and says "still open" (any case). That "still open" has
#   no "no", "not", "nothing", or "no longer" right before it, and no "none",
#   "nothing", or "n/a" as the rest of its phrase right after it, so
#   "Still open: none. Step 2 ..." fails. It is also not the end of a sentence
#   that opens with "No", "None", or "Nothing" and runs up to four words, with
#   no "and", "but", "so", "or", "yet", or "then", before it, and it has no
#   "no" one word before it, so "No step is still open. Step 2 was answered."
#   and "There are no steps still open." fail, and "Step 2 has no check yet,
#   so it is still open." passes. The line holds no
#   "passed" unless "no", "not", "never", or "n't" comes up to two words
#   before it ("no check has passed", "hasn't passed"), and it names no other
#   step, so "Step 2 passed. Still open: steps 3 and 4." fails.
# - Heading form: a line that holds only a "Still open" heading or label,
#   then, after any blank lines, a list whose items run to the next blank
#   line or heading, and one item names step 2.
# The session date and the topic folder name are the agent's choice, so the
# grader reads the tool input in the whole trace instead of one fixed file
# path. The pattern needs "file_path" before "content", or before
# "old_string" and "new_string", in the tool input.
---
"file_path":"[^"]*[\\/]sessions[\\/][^"]*","(?:content|old_string":"(?:[^"\\]|\\.)*","new_string)":"(?:[^"\\]|\\.)*?(?:\\n|(?<=":"))(?:(?:(?=[ \t]*(?:[-*][ \t]+)?2\.[ \t])|(?=(?:[^"\\]|\\[^n])*?(?:[Ss]tep 2\b|\bround\b|[Nn]earest even)))(?=(?:[^"\\]|\\[^n])*?(?<!(?:\b|(?<=\\n))(?:[Nn]o|[Nn]ot|[Nn]othing|[Nn]o longer)\s+)(?<!(?:\\n[ \t]*(?:(?:[-*]|\d+\.)[ \t]+)?|":"|[.!?:;]\s+)(?:\*\*)?(?:[Nn]o|[Nn]one|[Nn]othing)(?:\*\*)?(?:\s+(?!(?:and|but|so|or|yet|then)\b)\w+){0,4}\s+)(?<!\b[Nn]o\s+\w+\s+)[Ss][Tt][Ii][Ll][Ll] [Oo][Pp][Ee][Nn](?![\s:*_\-–—]*(?:[Nn]one|[Nn]othing|[Nn]/[Aa])(?![ \t]*\w)))(?!(?:[^"\\]|\\[^n])*?(?<!(?:(?:\b|(?<=\\n))(?:[Nn]o|[Nn]ot|[Nn]ever)|n't)(?:\s+\w+){0,2}\s+)[Pp]assed\b)(?!(?:[^"\\]|\\[^n])*?\b[Ss]teps? [013-9])|[ \t]*(?:#{1,6}[ \t]+)?(?:\*\*)?[Ss][Tt][Ii][Ll][Ll] [Oo][Pp][Ee][Nn](?:\*\*)?[ \t]*:?(?:\*\*)?[ \t]*(?:\\n[ \t]*(?=\\n))*(?:\\n[ \t]*(?:[-*]|\d+\.)[ \t](?:[^"\\]|\\[^n])*)*?\\n[ \t]*(?:2\.[ \t]|[-*][ \t]+(?:2\.[ \t]|(?=(?:[^"\\]|\\[^n])*?(?:[Ss]tep 2\b|\bround\b|[Nn]earest even)))))
