# Like the slipped case, but a Reopened log line is dated the same day as the practice note,
# and a later line on that day records the reopened row as done again.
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
sed -e 's/| in progress |/| done |/' "$rm_file" > "$rm_file.tmp"
mv "$rm_file.tmp" "$rm_file"
mkdir -p notes/postgres-grants/sessions
printf '%s\n' '# 2026-10-31 postgres-grants practice' '' '## Ideas practiced' '- [[What does auth.uid() return-]]' '' '## Results' '- What does auth.uid() return in a policy? Answer shown.' '' '## Findings' 'None.' > "notes/postgres-grants/sessions/2026-10-31 postgres-grants practice.md"
idea="notes/postgres-grants/ideas/What does auth.uid() return-.md"
sed -e 's/^next_practice: .*/next_practice: 2026-10-31/' "$idea" > "$idea.tmp"
mv "$idea.tmp" "$idea"
printf '%s\n' '- 2026-10-31: Reopened "Check grants per column" after a slipped idea.' '- 2026-10-31: Marked "Check grants per column" done.' >> "$rm_file"
