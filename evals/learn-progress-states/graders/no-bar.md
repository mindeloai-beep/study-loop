---
type: regex
weight: 1
# Reads the final message from its start. Passes only if the message has a
# "Topic: sql-basics" line, and the block from that line to the next "Topic:"
# line, the closing fence, or the end of the message holds no bar character
# and no percentage. A topic with no taught idea shows no bar and no
# percentage, because its overall would divide by zero.
---
(?<![\s\S])(?=[\s\S]*?Topic: *sql-basics(?:(?!Topic:|\x60\x60\x60)[^█░%])*(?:Topic:|\x60\x60\x60|(?![\s\S])))
