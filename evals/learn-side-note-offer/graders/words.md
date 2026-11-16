---
type: regex
weight: 1
# Reads the final message from its start. Passes only if 120 or fewer words
# come before the first line that holds the offered link, ddl-priv.html. The
# skill keeps everything before the check question to 120 words, counting the
# reply to the prediction and the explanation but not the resource offer, and
# the offer comes right after the explanation. A word is any run of
# characters between spaces or line breaks, so a list mark counts as a word.
# A message with no line that holds the link fails.
---
^\s*(?:(?![^\n]*ddl-priv\.html)\S+\s+){0,120}(?=[^\n]*ddl-priv\.html)
