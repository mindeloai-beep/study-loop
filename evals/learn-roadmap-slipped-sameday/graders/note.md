---
type: regex
weight: 1
target:
  source: file
  path: notes/roadmaps/Read a migration and spot a missing grant.md
flags: m
# Reads the road map note from its start. Passes only if the row
# "Check grants per column" has the status done, the change log holds exactly
# one line that starts "- 2026-10-31: Reopened", and no line with another date
# reopens anything. An llm judge failed this check 2 of 3 times on a note the
# run never changed.
---
(?<![\s\S])(?=[\s\S]*^\| Check grants per column \|[^|\n]*\| done \|)(?=[\s\S]*^- 2026-10-31: Reopened)(?![\s\S]*^- 2026-10-31: Reopened[\s\S]*^- 2026-10-31: Reopened)(?![\s\S]*^- (?!2026-10-31:)\d{4}-\d{2}-\d{2}: [^\n]*[Rr]e-?open)
