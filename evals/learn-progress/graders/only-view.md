---
type: regex
weight: 1
# Passes only if the final message is nothing but fenced code blocks, and no
# opening fence carries a language tag. Text before, between, or after the
# blocks fails, and so does a fence such as three backticks followed by "text".
---
^\s*(?:```[ \t]*\n(?:(?!```)[\s\S])*```\s*)+$
