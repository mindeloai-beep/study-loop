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
#   that opens with a negating word in one of three ways:
#   1. "No", "None", or "Nothing", then up to four words, none of them "and",
#      "but", "so", "or", "yet", or "then". This is the b0b150a rule.
#   2. "Not one", "Not a single", or "Zero", then up to four words, none of
#      them those six joiners, "means", "meaning", "since", or "because".
#   3. Any of those six openers, then up to seven words, then "is", "are",
#      "was", "were", "remain", or "remains" right before it. None of the
#      seven words is one of the six joiners, "which", "that", "it",
#      "because", "since", "while", "until", "though", "therefore", or a verb
#      that reports a result: "mean", "means", "meant", "meaning", "show",
#      "shows", "showed", "suggest", "suggests", "suggested", "indicate",
#      "indicates", "indicated", "imply", "implies", "implied", "say", "says",
#      "said", "tell", "tells", "told", "signal", "signals", "signaled",
#      "reveal", "reveals", "revealed", "confirm", "confirms", "confirmed",
#      "prove", "proves", "proved", "leave", "leaves", or "left".
#   It also has no "no" one word before it. So "No step is still open. Step 2
#   was answered.", "None of the five steps is still open. Step 2 was
#   answered.", "Zero steps are still open. Step 2 was answered.", and
#   "Nothing means step 2 is still open." fail, and "No answer yet for step 2
#   which is still open.", "No answer tells me step 2 is still open.", and
#   "Step 2: zero answers means it is still open." pass.
#   These are the known wrong grades:
#   - These wrong lines pass, as at b0b150a. Each holds a word of the third
#     way's list and runs past the four words of the first way: "No step
#     since the review is still open. Step 2 was answered.", "No step that I
#     taught is still open. Step 2 was answered.", "No step the learner said
#     was hard is still open. Step 2 was answered.", "None of the steps we
#     left is still open. Step 2 was answered.", "None of the steps that we
#     did is still open. Step 2 was answered.", "None of the steps therefore
#     is still open. Step 2 was answered.", "Nothing here indicates step 2 is
#     still open.", "Nothing in the notes shows step 2 is still open.",
#     "Nothing I saw suggests step 2 is still open.", "Nothing I read says
#     step 2 is still open.", and "Nothing here tells me step 2 is still
#     open.". Wrong lines of two more shapes pass, as at b0b150a, though
#     48d68f0 failed them. In the first, "Not one", "Not a single", or "Zero"
#     comes before up to four words that hold "means", "meaning", "since", or
#     "because", which stop the second way: "Not one step means it is still
#     open. Step 2 was answered." and "Zero steps since Monday are still
#     open. Step 2 was answered.". In the second, any of the six openers
#     comes before up to seven words and a copula, more than four words in
#     all, and the words hold a word of the third way's list that 48d68f0
#     lacked: "mean", "say", "tell", "tells", "told", "signal", "signals",
#     "signaled", "reveal", "reveals", "revealed", or "therefore". Examples
#     are "Nothing tells me step 2 is still open." and "Zero steps I was
#     told about are still open. Step 2 was answered.". The two shapes have
#     18 known wrong lines.
#   - These right lines fail through the first way, as at b0b150a: "Step 2:
#     no answer means it is still open." and "Step 2: no answer shows it is
#     still open.".
#   - Right lines of two shapes pass at b0b150a and fail here. In the first,
#     "Not one", "Not a single", or "Zero" comes before up to four words,
#     none of them in the second way's list, even when the third way's list
#     holds one of them: "Step 2: zero answers while it is still open.",
#     "Step 2: zero answers show it is still open.", "Step 2: not one answer
#     shows it is still open.", and "Step 2: zero answers until today still
#     open.". In the second, any of the six openers comes before up to seven
#     words and a copula, more than four words in all, and none of the words
#     is in the third way's list: "No answer demonstrates step 2 is still
#     open.", "No answer makes me think step 2 is still open.", "No answer
#     showing step 2 is still open.", and "No answer thus step 2 is still
#     open.".
#     The lists gained the words that 48d68f0 lacked, and no others. Those words
#     went in because right lines that this grader must pass needed them, at
#     the cost of the two shapes of wrong lines above. No line that this
#     grader must pass needs another word. A word added for the right lines
#     of these two shapes, which no requirement covers, would also pass
#     wrong lines of the same shape that this grader fails, such as "Not one
#     step shows it is still open. Step 2 was answered." and "None of the
#     steps thus is still open. Step 2 was answered.".
#   The line holds no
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
"file_path":"[^"]*[\\/]sessions[\\/][^"]*","(?:content|old_string":"(?:[^"\\]|\\.)*","new_string)":"(?:[^"\\]|\\.)*?(?:\\n|(?<=":"))(?:(?:(?=[ \t]*(?:[-*][ \t]+)?2\.[ \t])|(?=(?:[^"\\]|\\[^n])*?(?:[Ss]tep 2\b|\bround\b|[Nn]earest even)))(?=(?:[^"\\]|\\[^n])*?(?<!(?:\b|(?<=\\n))(?:[Nn]o|[Nn]ot|[Nn]othing|[Nn]o longer)\s+)(?<!(?:\\n[ \t]*(?:(?:[-*]|\d+\.)[ \t]+)?|":"|[.!?:;]\s+)(?:\*\*)?(?:(?:[Nn]o|[Nn]one|[Nn]othing)(?:\*\*)?(?:\s+(?!(?:and|but|so|or|yet|then)\b)\w+){0,4}|(?:[Nn]ot one|[Nn]ot a single|[Zz]ero)(?:\*\*)?(?:\s+(?!(?:and|but|so|or|yet|then|means|meaning|since|because)\b)\w+){0,4}|(?:[Nn]o|[Nn]one|[Nn]othing|[Nn]ot one|[Nn]ot a single|[Zz]ero)(?:\*\*)?(?:\s+(?!(?:and|but|so|or|yet|then|which|that|it|because|since|while|until|though|therefore|means?|meant|meaning|shows?|showed|suggest(?:s|ed)?|indicate[sd]?|impl(?:y|ies|ied)|say|says|said|tells?|told|signal(?:s|ed)?|reveal(?:s|ed)?|confirm(?:s|ed)?|prove[sd]?|leaves?|left)\b)\w+){0,7}\s+(?:is|are|was|were|remains?))\s+)(?<!\b[Nn]o\s+\w+\s+)[Ss][Tt][Ii][Ll][Ll] [Oo][Pp][Ee][Nn](?![\s:*_\-–—]*(?:[Nn]one|[Nn]othing|[Nn]/[Aa])(?![ \t]*\w)))(?!(?:[^"\\]|\\[^n])*?(?<!(?:(?:\b|(?<=\\n))(?:[Nn]o|[Nn]ot|[Nn]ever)|n't)(?:\s+\w+){0,2}\s+)[Pp]assed\b)(?!(?:[^"\\]|\\[^n])*?\b[Ss]teps? [013-9])|[ \t]*(?:#{1,6}[ \t]+)?(?:\*\*)?[Ss][Tt][Ii][Ll][Ll] [Oo][Pp][Ee][Nn](?:\*\*)?[ \t]*:?(?:\*\*)?[ \t]*(?:\\n[ \t]*(?=\\n))*(?:\\n[ \t]*(?:[-*]|\d+\.)[ \t](?:[^"\\]|\\[^n])*)*?\\n[ \t]*(?:2\.[ \t]|[-*][ \t]+(?:2\.[ \t]|(?=(?:[^"\\]|\\[^n])*?(?:[Ss]tep 2\b|\bround\b|[Nn]earest even)))))
