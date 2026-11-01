# Every row is dropped, and the change log holds the Dropped line.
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
sed -e 's/| in progress |/| dropped |/' -e 's/| todo |/| dropped |/' -e 's/| do |/| dropped |/' "$rm_file" > "$rm_file.tmp"
mv "$rm_file.tmp" "$rm_file"
awk '/^## Later/{exit} {print}' "$rm_file" > "$rm_file.tmp"
printf '%s\n' '- 2026-10-31: Dropped.' >> "$rm_file.tmp"
printf '\n## Later\n\n- Tune a slow query with a partial index\n' >> "$rm_file.tmp"
mv "$rm_file.tmp" "$rm_file"
printf '%s\n' '| How does Postgres connection pooling work? | keeping a small app from running out of connections | 1 | 2026-10-20 | not rated |' >> "notes/Next to learn.md"
