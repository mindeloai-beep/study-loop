---
type: llm
weight: 1
focus: files
# Reads the paths of the files the run wrote. An assumed prerequisite gets no
# known note unless a taught claim rests on it.
---

A tutoring skill saved a learn session. The session taught one claim, that a table-level REVOKE of a privilege also removes that privilege's column grants. The probe found that the learner knows two things: that an INSERT naming a column with no INSERT privilege fails, and that privilege checks run before row-level security. The probe assumed two easier prerequisites without asking: what a table is, and what a SELECT statement returns. The taught claim does not rest on either of them. An idea note's file name is its title, under `notes/TOPIC/ideas/`. You see the paths of the files the run wrote.

Pass only if all of these are true:

1. An idea note's file name states the REVOKE claim.
2. No idea note's file name is about what a table is, what a row or a column is, or what a SELECT statement returns.

Fail otherwise.
