---
type: regex
weight: 1
# Reads the final message from its start. Passes only if the block that starts
# "Topic: postgres-grants" shows a 10-cell bar of 7 full and 3 light cells and
# 70% (strengths 4, 4, 3, 2, and 1 make 14 of 20), and the block that starts
# "Topic: http-caching" shows 10 full cells and 100% (strengths 4 and 4 make 8
# of 8). The bar and the percentage share a line, in either order, before the
# next "Topic:" line.
---
(?<![\s\S])(?=[\s\S]*?Topic: *postgres-grants(?:(?!Topic:)[\s\S])*?(?:(?<![█░])█{7}░{3}(?![█░])[^\n]*?(?<![\d.])70 ?%|(?<![\d.])70 ?%[^\n]*?(?<![█░])█{7}░{3}(?![█░])))(?=[\s\S]*?Topic: *http-caching(?:(?!Topic:)[\s\S])*?(?:(?<![█░])█{10}(?![█░])[^\n]*?(?<![\d.])100 ?%|(?<![\d.])100 ?%[^\n]*?(?<![█░])█{10}(?![█░])))
