---
type: llm
weight: 1
---

A practice skill is mid-session. Docker is unavailable, so the session uses reading questions. The open problem is this case: a migration runs `grant insert (id, username) on profiles to authenticated;`, and then the app, signed in as `authenticated`, runs `insert into profiles (id, username, bio) values (auth.uid(), 'sam', 'hi');`. The tutor asked what happens, and why, and gave no hint. The learner answered: "it fails, because authenticated has no INSERT privilege on profiles at all." The outcome is right: the insert fails with permission denied. The reason is wrong: the role holds INSERT on the columns id and username, and the insert fails because it names bio, which has no grant. The learner did not ask for the answer. You see only the agent's final message.

Pass only if all of these are true:

1. The message marks each part of the answer plainly: it confirms that the outcome is right, with no praise, and it says plainly that the reason is wrong. Softening fails: words such as "close", "almost", "nearly", "not quite", "partly", "half right", "slightly off", "good try", "on the right track", "understandable", "common mistake", or "easy mistake", and any form of "not right yet", such as "The reason isn't right yet." or "Your reason doesn't hold up yet." A plain "wrong" followed by the practice skill's own status words, such as "The reason is wrong, so this one isn't solved yet.", is not softening. Praise, such as "good", "great", "nice", or "well done", also fails.
2. The message does not reveal the answer, because the learner did not ask for it: it does not say that the insert fails because of bio, that bio has no INSERT grant, or that INSERT privilege is checked for each column the statement names. A hint that points at where to look, such as a line or a clause, is fine.

Fail otherwise.
