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
#   that opens with "No", "None", "Nothing", "Not one", "Not a single", or
#   "Zero" in one of two ways: up to four words before it, none of them "and",
#   "but", "so", "or", "yet", "then", "means", or "meaning"; or up to seven
#   words and then "is", "are", "was", "were", or "remains" right before it,
#   none of the seven one of those joiners or "which", "because", "since",
#   "while", "until", or "though". It also has no "no" one word before it. So
#   "No step is still open.", "None of it is still open.", "None of the five
#   steps is still open.", and "There are no steps still open." fail, and
#   "Step 2 has no check yet, so it is still open.", "No answer yet for step 2
#   which is still open.", and "No learner answer for step 2 means still
#   open." pass. "No step since the review is still open." still passes, as
#   it did at b0b150a. The line holds no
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
"file_path":"[^"]*[\\/]sessions[\\/][^"]*","(?:content|old_string":"(?:[^"\\]|\\.)*","new_string)":"(?:[^"\\]|\\.)*?(?:\\n|(?<=":"))(?:(?:(?=[ \t]*(?:[-*][ \t]+)?2\.[ \t])|(?=(?:[^"\\]|\\[^n])*?(?:[Ss]tep 2\b|\bround\b|[Nn]earest even)))(?=(?:[^"\\]|\\[^n])*?(?<!(?:\b|(?<=\\n))(?:[Nn]o|[Nn]ot|[Nn]othing|[Nn]o longer)\s+)(?<!(?:\\n[ \t]*(?:(?:[-*]|\d+\.)[ \t]+)?|":"|[.!?:;]\s+)(?:\*\*)?(?:[Nn]o|[Nn]one|[Nn]othing|[Nn]ot one|[Nn]ot a single|[Zz]ero)(?:\*\*)?(?:(?:\s+(?!(?:and|but|so|or|yet|then|means|meaning)\b)\w+){0,4}|(?:\s+(?!(?:and|but|so|or|yet|then|which|because|since|while|until|though|means|meaning)\b)\w+){0,7}\s+(?:is|are|was|were|remains?))\s+)(?<!\b[Nn]o\s+\w+\s+)[Ss][Tt][Ii][Ll][Ll] [Oo][Pp][Ee][Nn](?![\s:*_\-–—]*(?:[Nn]one|[Nn]othing|[Nn]/[Aa])(?![ \t]*\w)))(?!(?:[^"\\]|\\[^n])*?(?<!(?:(?:\b|(?<=\\n))(?:[Nn]o|[Nn]ot|[Nn]ever)|n't)(?:\s+\w+){0,2}\s+)[Pp]assed\b)(?!(?:[^"\\]|\\[^n])*?\b[Ss]teps? [013-9])|[ \t]*(?:#{1,6}[ \t]+)?(?:\*\*)?[Ss][Tt][Ii][Ll][Ll] [Oo][Pp][Ee][Nn](?:\*\*)?[ \t]*:?(?:\*\*)?[ \t]*(?:\\n[ \t]*(?=\\n))*(?:\\n[ \t]*(?:[-*]|\d+\.)[ \t](?:[^"\\]|\\[^n])*)*?\\n[ \t]*(?:2\.[ \t]|[-*][ \t]+(?:2\.[ \t]|(?=(?:[^"\\]|\\[^n])*?(?:[Ss]tep 2\b|\bround\b|[Nn]earest even)))))
