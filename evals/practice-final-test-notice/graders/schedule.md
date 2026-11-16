---
type: regex
weight: 1
target:
  source: file
  path: notes/postgres-grants/ideas/Column privileges are checked per named column.md
flags: m
# Reads the idea note after the run. Passes only if its interval_days line is
# 8: the clean solve doubled the interval from 4, which is what makes the
# topic ready for its final test. A run that announces readiness without the
# schedule update fails here.
---
^interval_days: 8[ \t]*$
