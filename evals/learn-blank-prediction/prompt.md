---
max_turns: 10
allowed_tools: [Read, Write, Glob, Grep, Skill]
---

/study-loop:learn postgres grants. Goal: read a migration and spot a missing grant. I have 30 minutes. The probe is finished, and I accepted the plan: step 1 is that column privileges are checked per named column. You asked me to predict: a role has INSERT on column a only, so what happens to INSERT INTO t (a, b)? My prediction: I don't know.
