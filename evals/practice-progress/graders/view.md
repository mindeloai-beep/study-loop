---
type: regex
weight: 1
flags: m
# Reads the final message from its start. Passes only if it holds a code block
# whose opening fence carries no language tag and which holds the
# postgres-grants progress block: a "Topic: postgres-grants" line, then a
# 10-cell bar of 5 full and 5 light cells and 50% on one line, in either
# order (strengths 1 and 3 make 4 of 8), and, as the block's last line before
# the closing fence, "Known: 1 idea. Final test: not ready." "1 ideas" is
# accepted.
---
(?<![\s\S])(?=[\s\S]*?^```[ \t]*\n(?:(?!```)[\s\S])*?Topic: *postgres-grants(?:(?!```)[\s\S])*?(?:(?<![█░])█{5}░{5}(?![█░])[^\n]*?(?<![\d.])50 ?%|(?<![\d.])50 ?%[^\n]*?(?<![█░])█{5}░{5}(?![█░]))(?:(?!```)[\s\S])*?^[ \t]*Known: 1 ideas?\.[ \t]*Final test: not ready\.?[ \t]*(?:\n[ \t]*)*```)
