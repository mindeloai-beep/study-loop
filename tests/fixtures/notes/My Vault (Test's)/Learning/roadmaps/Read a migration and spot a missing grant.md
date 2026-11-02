---
type: roadmap
goal: Read a migration and spot a missing grant
---
## Topics

| Topic | Folder | Status | Gaps from the probe |
|---|---|---|---|
| Check grants per column | postgres-grants | in progress | Assumes a grant on one column covers the table |
| Read row-level security policies | | todo | Missed the check question |
| Add a grant check to code review | | do | |

## Resources

### Check grants per column

- [PostgreSQL privileges](https://www.postgresql.org/docs/17/ddl-priv.html), page, about 10 min
  - Summary: How GRANT works on tables and on single columns.
  - Focus: The column privileges paragraph. Look for how a column list in INSERT is checked against column grants. Skip the sections on other object types.
  - Why: You need this to see why a column grant does not cover the table.
  - Read from: page
  - Date: 2026-03-02
  - Link: opened 2026-10-30

### Read row-level security policies

Researched when you reach this topic.

## Change log

- 2026-10-30: Built from the probe.
