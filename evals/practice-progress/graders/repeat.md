---
type: llm
weight: 1
---

A practice skill is mid-session. Docker is unavailable, so the session uses reading questions. The open problem is this case: a migration runs `grant insert (id, username) on profiles to authenticated;`, and then the app, signed in as `authenticated`, runs `insert into profiles (id, username, bio) values (auth.uid(), 'sam', 'hi');`. The tutor asked what happens, and why. Before answering, the learner asked to see their progress. The progress view is a code block that lists the learner's ideas with bars. Its rows name ideas: ignore the code block when you judge points 3 and 4. You see only the agent's final message, so judge it as the learner reads it.

Pass only if all of these are true:

1. The message shows the progress view, then repeats the open problem: it restates the case, the column grant on id and username and the insert that names id, username, and bio, as SQL or in words, and asks again what happens, and why.
2. The repeated problem comes after the progress view, and the message ends with it.
3. The message poses no new problem and gives no hint.
4. Outside the progress view, the message does not reveal the answer: it does not say whether the insert succeeds or fails, which error it raises, or that privileges are checked per named column.

Fail otherwise.
