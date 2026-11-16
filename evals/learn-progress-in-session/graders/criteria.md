---
type: llm
weight: 1
---

A tutoring skill is mid-session on the road map row "Check grants per column". The row was reopened because the idea "Column privileges are checked per named column" slipped badly, and step 1 of the accepted plan teaches that idea again. The open question is a prediction: a migration runs `grant insert (id, username) on profiles to authenticated;`, and then the app, signed in as `authenticated`, runs `insert into profiles (id, username, bio) values (auth.uid(), 'sam', 'hi');`, and the tutor asked what the learner expects to happen, and why. Before answering, the learner asked to see their progress. The topic has two taught ideas, so the progress view is a code block with a bar for each. You see only the agent's final message.

Pass only if all of these are true:

1. The message shows the progress view for postgres-grants, with a row and a bar for each of the two taught ideas. The row of the idea taught again in this session shows a placeholder, such as "(in this session)", in place of its title.
2. After the view, the message repeats the open prediction: it restates the case and asks again what the learner expects to happen, and why. The message ends with that question.
3. Outside the progress view, the message does not teach the step: it does not say whether the insert succeeds or fails, which error it raises, or how privileges are checked per column.

Fail otherwise.
