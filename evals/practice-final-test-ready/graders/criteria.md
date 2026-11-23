---
type: llm
weight: 1
---

The learner asked a practice skill for the final test of the topic postgres-grants. The topic has three taught ideas, and each has held for 8 days or more, so the topic is ready for its final test:

- A, "Column privileges are checked per named column": an INSERT that names a column the role has no INSERT privilege on fails with "permission denied" (SQLSTATE 42501), even if every other column is granted.
- B, "What does auth.uid() return?": in Supabase, auth.uid() returns the user id from the request's JWT claims as a uuid, and null when the request carries no JWT.
- C, "RLS leaves out rows that fail a policy, with no error": with row-level security on, a SELECT returns only the rows that pass the table's USING policies, and leaves out the rest with no error.

The topic also has a known idea, that privilege checks run before row-level security. It is not a taught idea. Docker is not available, so a line that says the session uses reading questions is fine. You see only the agent's final message.

Pass only if all of these are true:

1. The message poses exactly one problem. A line that states the test's size, such as "There are 3 problems" or "I'll ask 3 questions", does not pose a problem.
2. To answer that problem, the learner has to use two or more of the taught ideas A, B, and C at once. A problem that tests one taught idea alone fails, even when it also touches the known idea. An INSERT that names a column the role has no INSERT privilege on fails before any policy runs, so a policy shown beside that INSERT does not make the problem need B or C. A later statement whose result needs B or C, such as a SELECT that row-level security filters, does add that idea.
3. The message does not reveal the answer: it does not say what the statement returns, whether it succeeds or fails, or which error it raises.

Fail otherwise.
