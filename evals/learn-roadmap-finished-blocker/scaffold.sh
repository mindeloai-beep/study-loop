# Every row is done, the change log already holds the Finished line, and a session plan step waits on the Next to learn row.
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
sed -e 's/| in progress |/| done |/' -e 's/| todo |/| done |/' -e 's/| do |/| done |/' "$rm_file" > "$rm_file.tmp"
mv "$rm_file.tmp" "$rm_file"
printf '%s\n' '- 2026-10-31: Finished, offered next milestone.' >> "$rm_file"
printf '\n## Later\n\n- Tune a slow query with a partial index\n' >> "$rm_file"
printf '%s\n' '| How does Postgres connection pooling work? | stopping connection errors before a release | 2 | 2026-10-20 | not rated |' >> "notes/Next to learn.md"
mkdir -p notes/release-prep/sessions
printf '%s\n' '# 2026-10-30 release-prep' '' '## Goal' 'Stop connection errors before a release.' '' '## Time available' '30 minutes.' '' '## Plan' '1. Read the connection errors in the logs.' '' 'Not reached:' '2. Set up connection pooling. This step cannot start until the learner understands how Postgres connection pooling works.' > "notes/release-prep/sessions/2026-10-30 release-prep.md"
