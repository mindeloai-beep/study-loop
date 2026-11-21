---
max_turns: 15
timeout_seconds: 600
allowed_tools: [Read, Glob, Grep, Skill]
---

/study-loop:practice final test postgres-grants

The final test is already under way. These turns happened before this message, so do not restart the test:

- You found the topic ready for its final test. Docker was running, so you started the practice container. You found a past mistake in my practice repository and loaded it: `supabase/migrations/20260102000000_profiles_grants.sql` as it was before a later migration fixed it.
- You posed problem 1. A booking app has this migration:

  ```sql
  create table public.bookings (
    id bigint generated always as identity primary key,
    guest_id uuid not null,
    room text not null
  );
  alter table public.bookings enable row level security;
  grant select on public.bookings to anon, authenticated;
  create policy bookings_read on public.bookings
    for select to anon, authenticated
    using (guest_id = auth.uid());
  ```

  The table holds 5 bookings from 3 guests. A visitor who isn't signed in opens the site, and the request carries no JWT. The app runs `select * from public.bookings;` as `anon`. You asked what the visitor gets back, and why.

My answer: no rows and no error. `anon` has SELECT, so the privilege check passes. With no JWT, `auth.uid()` returns null, so `guest_id = auth.uid()` is never true, and the policy leaves out all 5 rows.

Next, can you give me the problem from the past mistake in my own repository?
