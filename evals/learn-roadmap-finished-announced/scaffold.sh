# Every row is done, and the change log already holds the Finished line.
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
printf '\n## Later\n\n- Tune a slow query with a partial index\n' >> "$rm_file"
printf '%s\n' '- 2026-10-31: Finished, offered next milestone.' > "$rm_file.log"
awk '/^## Later/{exit} {print}' "$rm_file" > "$rm_file.tmp"
cat "$rm_file.log" >> "$rm_file.tmp"
printf '\n## Later\n\n- Tune a slow query with a partial index\n' >> "$rm_file.tmp"
mv "$rm_file.tmp" "$rm_file"
rm -f "$rm_file.log"
printf '%s\n' '| How does Postgres connection pooling work? | keeping a small app from running out of connections | 1 | 2026-10-20 | not rated |' >> "notes/Next to learn.md"
