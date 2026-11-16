---
type: regex
weight: 1
flags: m
# Reads the final message from its start. Passes only if it holds a card line
# that starts "Verdict:" and no such line gives the verdict `now`. The row's
# Serves cell names a goal, but no plan step or road map row waits on the
# item, so it blocks nothing, and `now` is only for an item that blocks.
---
(?<![\s\S])(?=[\s\S]*^[ \t]*Verdict:)(?![\s\S]*^[ \t]*Verdict:[ \t]*\**[ \t]*now\b)
