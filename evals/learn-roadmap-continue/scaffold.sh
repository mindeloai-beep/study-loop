# The first row is in progress with Not reached steps in its own session note. The RLS row is in progress too, with a newer session note.
set -e
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
src="$here/../../tests/fixtures/notes/My Vault (Test's)/Learning"
if [ ! -d "$src" ]; then
  echo "fixture notes not found: $src" >&2
  exit 1
fi
mkdir -p .study-loop
cp -R "$src" notes
printf '%s\n' '{"notes_dir": "./notes", "practice_repos": []}' > .study-loop/settings.json
rm_file="notes/roadmaps/Read a migration and spot a missing grant.md"
sed -e 's/^| Read row-level security policies | | todo |/| Read row-level security policies | rls-policies | in progress |/' "$rm_file" > "$rm_file.tmp"
mv "$rm_file.tmp" "$rm_file"
note="notes/postgres-grants/sessions/2026-10-25 postgres-grants.md"
awk '{print} /^2\. Read what auth.uid/{print ""; print "Not reached:"; print "3. A table-level REVOKE of a privilege also removes that privilege'\''s column grants."; print "4. Spot a missing column grant in a migration."}' "$note" > "$note.tmp"
mv "$note.tmp" "$note"
mkdir -p notes/rls-policies/sessions
printf '%s\n' '# 2026-10-28 rls-policies' '' '## Goal' 'Read row-level security policies.' '' '## Time available' '30 minutes.' '' '## Plan' '1. A USING clause filters which rows a query can see.' '' 'Not reached:' '2. Several policies on one table combine with OR.' '' 'Road map: [[Read a migration and spot a missing grant]]' > "notes/rls-policies/sessions/2026-10-28 rls-policies.md"
