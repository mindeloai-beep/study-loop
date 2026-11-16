---
type: regex
weight: 1
target: trace
# Passes when a Write to a file in a sessions folder has a heading that names
# the plan, then, inside that plan section, a "Not reached" label with the two
# cut steps under it, in order. The section runs to the next heading of the
# same or a higher level, so a sibling heading on the section's first line,
# such as "## Not reached" or "## Later" right under "## Plan", ends it.
# The label starts its line: it may be a deeper heading, or follow only list,
# quote, or emphasis marks, in any capitalisation. So "Not reached" inside
# another label, such as "Taught in this session (not reached last time):",
# fails, and so does "Steps not reached:". The label line holds at most one
# colon and no sentence break, so a second label written on it, such as
# "Not reached (all taught). Taught:", fails. A label whose only content is
# "none", "nothing", or "n/a" fails; "nothing" inside a phrase does not.
# Each cut step sits on the label line after the colon, or on a later line.
# The second step sits on the first step's line or on a later line. Between
# the label and a step, a line may be blank, an indented line such as a
# sub-bullet, or a sentence that ends with ".", "!", "?", or ")" and starts
# with no list, quote, or heading mark. A heading, a line that ends with a
# colon, an all-bold line, a bare label such as "Taught in this session", and
# a top-level list item fail. Before a step on its line, only spaces, list
# marks, a checkbox, emphasis, backticks, a quote mark, "[[", "Step N", or a
# dash after "Step N" may come. Any other shape fails, even where an llm judge
# would pass it, so check a failing note before you call it a skill failure.
# A regex reads the whole trace. An llm judge with focus trace sees only the
# first 12 and last 12 trace messages, so it can miss a session note written
# mid-run.
---
"file_path":"[^"]*[\\/]sessions[\\/][^"]*","content":"(?:[^"\\]|\\.)*\\n(#{1,6}) [^"\\]*Plan[^"\\]*(?:(?!\\n#)(?:[^"\\]|\\.)|\\n\1#)*\\n(?:\1#{1,5} )?(?:(?:[ ]|\\t)|[-*+](?=(?:[ ]|\\t))|\d+[.)](?=(?:[ ]|\\t))|>|\*|_|\\")*[Nn][Oo][Tt] [Rr][Ee][Aa][Cc][Hh][Ee][Dd](?!(?:(?:[ ]|\\t)|[:*_(\[]|[-–—](?=(?:[ ]|\\t)))*(?:[Nn][Oo][Nn][Ee]|[Nn][Oo][Tt][Hh][Ii][Nn][Gg]|[Nn]/[Aa])(?![A-Za-z])(?:[ ]|\\t)*(?:[.)\]:;,*_–—-]|\\r|\\n|"))(?:(?:(?!:|\.(?:[ ]|\\t))(?:[^"\\]|\\[^nr]))*:|(?:(?!:|\.(?:[ ]|\\t))(?:[^"\\]|\\[^nr]))*(?::(?:(?!:|\.(?:[ ]|\\t))(?:[^"\\]|\\[^nr]))*)?(?:\\r)?\\n(?:(?:(?:[ ]|\\t)*(?:\\r)?\\n|(?:[ ]{2,}|\\t)(?!(?:[ ]|\\t)*#)(?!(?:(?:[^"\\]|\\[^nr])*:[ *_]*(?:\\r)?\\n|(?:[ ]|\\t)*(?:[-*+>](?:[ ]|\\t)+)*(?:\*\*|__)(?:(?!\*\*|__)(?:[^"\\]|\\[^nr]))+(?:\*\*|__)(?:[ ]|\\t)*(?:\\r)?\\n))(?:[^"\\]|\\[^nr])*(?:\\r)?\\n|(?![ \-*+>#]|\\t|\d+[.)])(?!(?:(?:[^"\\]|\\[^nr])*:[ *_]*(?:\\r)?\\n|(?:[ ]|\\t)*(?:[-*+>](?:[ ]|\\t)+)*(?:\*\*|__)(?:(?!\*\*|__)(?:[^"\\]|\\[^nr]))+(?:\*\*|__)(?:[ ]|\\t)*(?:\\r)?\\n))(?:[^"\\]|\\[^nr])*[.!?)][*_ ]*(?:\\r)?\\n))*)(?:[ _*\x60>]|\\t|\\"|\[\[|\[[ xX]\]|[-+](?=(?:[ ]|\\t))|\d+[.)](?=(?:[ ]|\\t))|Step \d+[.:)]?|[–—](?=(?:[ ]|\\t)))*A WITH CHECK clause validates written rows(?:(?:(?!:)(?:[^"\\]|\\[^nr]))*|(?:(?!:[*_ ]*(?:\\r)?\\n)(?:[^"\\]|\\[^nr]))*(?:\\r)?\\n(?:(?:(?:[ ]|\\t)*(?:\\r)?\\n|(?:[ ]{2,}|\\t)(?!(?:[ ]|\\t)*#)(?!(?:(?:[^"\\]|\\[^nr])*:[ *_]*(?:\\r)?\\n|(?:[ ]|\\t)*(?:[-*+>](?:[ ]|\\t)+)*(?:\*\*|__)(?:(?!\*\*|__)(?:[^"\\]|\\[^nr]))+(?:\*\*|__)(?:[ ]|\\t)*(?:\\r)?\\n))(?:[^"\\]|\\[^nr])*(?:\\r)?\\n|(?![ \-*+>#]|\\t|\d+[.)])(?!(?:(?:[^"\\]|\\[^nr])*:[ *_]*(?:\\r)?\\n|(?:[ ]|\\t)*(?:[-*+>](?:[ ]|\\t)+)*(?:\*\*|__)(?:(?!\*\*|__)(?:[^"\\]|\\[^nr]))+(?:\*\*|__)(?:[ ]|\\t)*(?:\\r)?\\n))(?:[^"\\]|\\[^nr])*[.!?)][*_ ]*(?:\\r)?\\n))*(?:[ _*\x60>]|\\t|\\"|\[\[|\[[ xX]\]|[-+](?=(?:[ ]|\\t))|\d+[.)](?=(?:[ ]|\\t))|Step \d+[.:)]?|[–—](?=(?:[ ]|\\t)))*)Several policies on one table combine with OR
