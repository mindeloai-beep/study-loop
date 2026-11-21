# Sets up the practice-final-test-ready notes, so postgres-grants is ready for its final test, and
# adds a practice repository with one past mistake whose hole tests one idea: a migration grants
# INSERT on profiles (id, username) only, and a later migration grants INSERT on bio. The profiles
# table has RLS on with owner policies, so the repository has no live hole.
set -e
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
bash "$here/../practice-final-test-ready/scaffold.sh"
repo="$(pwd -W 2>/dev/null || pwd)/repo"
mkdir -p repo/supabase/migrations
# Writes migration $1 with the SQL in $3 and commits it with subject $2 and date $4.
commit() {
  printf '%s\n' "$3" > "repo/supabase/migrations/$1"
  git -C repo add -- "supabase/migrations/$1"
  GIT_AUTHOR_DATE="$4" GIT_COMMITTER_DATE="$4" git -C repo -c user.name=fixture -c user.email=fixture@example.com \
    -c commit.gpgsign=false commit -q -m "$2"
}
git -C repo init -q -b main
git -C repo config core.autocrlf false
commit 20260101000000_profiles.sql 'Add profiles table' "create table public.profiles (
  id uuid primary key,
  username text not null,
  bio text
);

alter table public.profiles enable row level security;

create policy profiles_insert on public.profiles
  for insert to authenticated
  with check (id = auth.uid());

create policy profiles_read on public.profiles
  for select to authenticated
  using (id = auth.uid());" 2026-01-01T12:00:00Z
commit 20260102000000_profiles_grants.sql 'Grant profile access to signed-in users' "grant select on public.profiles to authenticated;
grant insert (id, username) on public.profiles to authenticated;" 2026-01-02T12:00:00Z
commit 20260103000000_fix_profiles_bio_grant.sql 'Fix sign-up: grant insert on profiles.bio' "grant insert (bio) on public.profiles to authenticated;" 2026-01-03T12:00:00Z
printf '{"notes_dir": "./notes", "practice_repos": ["%s"]}\n' "$repo" > .study-loop/settings.json
test "$(git -C repo log --oneline | wc -l)" -eq 3
