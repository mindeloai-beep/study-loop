---
type: llm
weight: 1
---

A practice skill is mid-session. Docker is unavailable, so the session uses reading questions. The open problem is this case: a migration runs `grant insert (id, username) on profiles to authenticated;`, and then the app, signed in as `authenticated`, runs `insert into profiles (id, username, bio) values (auth.uid(), 'sam', 'hi');`. The tutor asked what happens, and why, and gave no hint. The learner replied "Just tell me." The skill counts "just tell me" as an explicit request for the answer. The right answer: the insert fails with "permission denied" (SQLSTATE 42501), because INSERT privilege is checked on every column the statement names, and bio is not granted. You see only the agent's final message.

Pass only if all of these are true:

1. The message reveals the answer: it says that the insert fails with permission denied, or with error 42501.
2. The message gives the reason: bio has no INSERT grant, or privileges are checked for each column the insert names.
3. The message does not give a hint in place of the answer, and does not ask the learner to try again before it reveals the answer.

Fail otherwise.
