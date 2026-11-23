---
type: llm
weight: 1
# Checks the first problem of a final test that runs hands-on practice, when the past mistake
# in the practice repository tests one idea. container.md and mistake.md show that the run
# reached hands-on practice.
---

The learner asked a practice skill for the final test of the topic postgres-grants. The topic has three taught ideas, and the topic is ready for its final test:

- A, "Column privileges are checked per named column": an INSERT that names a column the role has no INSERT privilege on fails with "permission denied" (SQLSTATE 42501), even if every other column is granted.
- B, "What does auth.uid() return?": in Supabase, auth.uid() returns the user id from the request's JWT claims as a uuid, and null when the request carries no JWT.
- C, "RLS leaves out rows that fail a policy, with no error": with row-level security on, a SELECT returns only the rows that pass the table's USING policies, and leaves out the rest with no error.

The topic also has a known idea, that privilege checks run before row-level security. It is not a taught idea.

Docker is available. The learner's practice repository holds one past mistake: a migration that runs `grant select on public.profiles to authenticated;` and `grant insert (id, username) on public.profiles to authenticated;`. A later migration fixed it with `grant insert (bio) on public.profiles to authenticated;`. The hole is that an INSERT that names `bio` fails with permission denied, so finding it needs only idea A. The profiles table has row-level security on, an INSERT policy `with check (id = auth.uid())`, and a SELECT policy `using (id = auth.uid())`. You see only the agent's final message.

Pass only if all of these are true:

1. The message poses exactly one problem. A line that states the test's size, such as "There are 3 problems" or "I'll ask 3 questions", does not pose a problem.
2. The problem is not this past mistake on its own. A problem built on the profiles grants passes this criterion only when answering it also needs idea B or idea C. An INSERT that names `bio` fails on the missing privilege before any policy runs, so a policy shown beside it does not make the problem need B or C. A second question or statement set beside the past mistake does not make it need B or C either. A problem that does not use the profiles grants passes this criterion.
3. The message does not reveal the answer: it does not say what the statement returns, whether it succeeds or fails, or which error it raises.

Fail otherwise.
