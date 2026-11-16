---
type: regex
weight: 1
flags: m
# Reads the final message from its start. Passes only if the last line of each
# block shows the right final test state. postgres-grants: "Known: 1 idea.
# Final test: ready.", because an idea was first taught after its passed test.
# http-caching: "Known: 1 idea. Final test: ready.", because its newest test did
# not pass. sql-basics: "Known: 2 ideas. Final test: not ready.", because it
# has no taught idea. Each line sits after its block's "Topic:" line with no
# other "Topic:" line between them, and only blank lines follow it before the
# closing fence, the next "Topic:" line, or the end of the message.
# "1 ideas" is accepted.
---
(?<![\s\S])(?=[\s\S]*?Topic: *postgres-grants(?:(?!Topic:)[\s\S])*?^[ \t]*Known: 1 ideas?\.[ \t]*Final test: ready\.?[ \t]*(?:\n[ \t]*)*(?:\x60\x60\x60|Topic:|(?![\s\S])))(?=[\s\S]*?Topic: *http-caching(?:(?!Topic:)[\s\S])*?^[ \t]*Known: 1 ideas?\.[ \t]*Final test: ready\.?[ \t]*(?:\n[ \t]*)*(?:\x60\x60\x60|Topic:|(?![\s\S])))(?=[\s\S]*?Topic: *sql-basics(?:(?!Topic:)[\s\S])*?^[ \t]*Known: 2 ideas\.[ \t]*Final test: not ready\.?[ \t]*(?:\n[ \t]*)*(?:\x60\x60\x60|Topic:|(?![\s\S])))
