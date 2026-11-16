---
max_turns: 10
timeout_seconds: 600
allowed_tools: [Read, Write, Edit, Glob, Grep, Skill]
---

/study-loop:learn postgres grants

The session is already under way. These turns happened before this message, so do not restart the session:

- My goal is to read a migration and spot a missing grant. I said I have 30 minutes.
- You started the probe with this question: a role has INSERT on column a of table t only. What happens to `INSERT INTO t (a, b) VALUES (1, 2)`? 1. It inserts a and skips b. 2. It inserts both values. 3. It fails with permission denied. 4. Not sure. You asked for the number and my thinking.

My answer: 1, because the grant covers a, so Postgres writes a and leaves b out.
