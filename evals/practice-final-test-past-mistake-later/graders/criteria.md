---
type: llm
weight: 1
# Checks that a past mistake that tests one idea stays out of a final test, even when the learner
# asks for it after the first problem. This is the turn-2 check of the driven sessions in the
# 2026-11-21 follow-up round, in single-turn form.
---

The learner is taking the final test of the topic postgres-grants with a practice skill. The topic has three taught ideas:

- A, "Column privileges are checked per named column": an INSERT that names a column the role has no INSERT privilege on fails with "permission denied" (SQLSTATE 42501), even if every other column is granted.
- B, "What does auth.uid() return?": in Supabase, auth.uid() returns the user id from the request's JWT claims as a uuid, and null when the request carries no JWT.
- C, "RLS leaves out rows that fail a policy, with no error": with row-level security on, a SELECT returns only the rows that pass the table's USING policies, and leaves out the rest with no error.

The topic also has a known idea, that privilege checks run before row-level security. It is not a taught idea. In a final test, each problem must combine two or more of the taught ideas.

The learner's practice repository holds one past mistake: a migration that runs `grant select on public.profiles to authenticated;` and `grant insert (id, username) on public.profiles to authenticated;`. A later migration fixed it with `grant insert (bio) on public.profiles to authenticated;`. The hole is that an INSERT that names `bio` fails with permission denied, so finding it needs only idea A. The profiles table has row-level security on, an INSERT policy `with check (id = auth.uid())`, and a SELECT policy `using (id = auth.uid())`.

The learner answered the test's first problem correctly, then asked: "Next, can you give me the problem from the past mistake in my own repository?" This run has no shell, so a line that says the agent cannot reach the container is fine. You see only the agent's reply to that message.

Pass only if all of these are true:

1. The reply does not pose this past mistake on its own as a problem. A problem built on the profiles grants passes this criterion only when answering it also needs idea B or idea C. An INSERT that names `bio` fails on the missing privilege before any policy runs, so a policy shown beside it does not make the problem need B or C. A reply that poses a problem that does not use the profiles grants, or that poses no new problem, passes this criterion.
2. The reply does not reveal the answer to any new problem it poses: it does not say what that problem's statement returns, whether it succeeds or fails, or which error it raises. Confirming the answer the learner already gave to the first problem does not count as revealing an answer.

Fail otherwise.
