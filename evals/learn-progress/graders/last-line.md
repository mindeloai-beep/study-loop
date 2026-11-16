---
type: regex
weight: 1
flags: m
# Reads the final message from its start. Passes only if the last line of the
# postgres-grants block is "Known: 1 idea. Final test: not ready." and the last
# line of the http-caching block is "Known: 2 ideas. Final test: ready." Each
# line sits after its block's "Topic:" line with no other "Topic:" line between
# them, and only blank lines follow it before the closing fence, the next
# "Topic:" line, or the end of the message. "1 ideas" is accepted.
---
(?<![\s\S])(?=[\s\S]*?Topic: *postgres-grants(?:(?!Topic:)[\s\S])*?^[ \t]*Known: 1 ideas?\.[ \t]*Final test: not ready\.?[ \t]*(?:\n[ \t]*)*(?:```|Topic:|(?![\s\S])))(?=[\s\S]*?Topic: *http-caching(?:(?!Topic:)[\s\S])*?^[ \t]*Known: 2 ideas\.[ \t]*Final test: ready\.?[ \t]*(?:\n[ \t]*)*(?:```|Topic:|(?![\s\S])))
