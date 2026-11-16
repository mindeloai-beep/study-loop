---
type: regex
weight: 1
target: trace
# Passes when a Write to a file in a sessions folder has a heading that names
# the plan, then, with no other heading between them, a "Not reached" label
# with the two cut steps under it, in order. The label may be a deeper heading
# inside the plan section, and any capitalisation of "Not reached" counts.
# Each cut step sits on the label line, after one colon, or on the next
# non-blank line, and the second step sits on the first step's line or on the
# next non-blank line. Before a step, a line may hold only spaces, a list
# marker, a checkbox, emphasis, a quote, "[[", or "Step N"; so a step under
# another label, such as "Taught:" or "Taught in this session", fails. The
# label line may hold one colon and no "none", "nothing", or "n/a". A regex
# reads the whole trace. An llm judge with focus trace sees only the first 12
# and last 12 trace messages, so it can miss a session note written mid-run.
---
"file_path":"[^"]*[\\/]sessions[\\/][^"]*","content":"(?:[^"\\]|\\.)*\\n(#{1,6}) [^"\\]*Plan[^"\\]*(?:\\r)?\\n(?:(?!\\n#)(?:[^"\\]|\\.))*(?:\\n\1#{1,5} )?[Nn][Oo][Tt] [Rr][Ee][Aa][Cc][Hh][Ee][Dd](?:(?:(?!(?:[Nn][Oo][Nn][Ee]|[Nn][Oo][Tt][Hh][Ii][Nn][Gg]|[Nn]/[Aa])\b|:)(?:[^"\\]|\\[^nr]))*:|(?:(?!(?:[Nn][Oo][Nn][Ee]|[Nn][Oo][Tt][Hh][Ii][Nn][Gg]|[Nn]/[Aa])\b|:)(?:[^"\\]|\\[^nr]))*(?::(?:(?!(?:[Nn][Oo][Nn][Ee]|[Nn][Oo][Tt][Hh][Ii][Nn][Gg]|[Nn]/[Aa])\b|:)(?:[^"\\]|\\[^nr]))*)?(?:\\r)?\\n(?:(?:[ ]|\\t)*(?:\\r)?\\n)*)(?:[ _*]|\\t|\\"|\[\[|\[[ xX]\]|[-+](?=[ ]|\\t)|\d+[.)](?=[ ]|\\t)|Step \d+[.:)]?)*A WITH CHECK clause validates written rows(?:(?:(?!:)(?:[^"\\]|\\[^nr]))*|(?:(?!:[*_ ]*(?:\\r)?\\n)(?:[^"\\]|\\[^nr]))*(?:\\r)?\\n(?:(?:[ ]|\\t)*(?:\\r)?\\n)*(?:[ _*]|\\t|\\"|\[\[|\[[ xX]\]|[-+](?=[ ]|\\t)|\d+[.)](?=[ ]|\\t)|Step \d+[.:)]?)*)Several policies on one table combine with OR
