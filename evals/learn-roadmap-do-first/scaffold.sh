# Marks the first road map row done, so a do row sits ahead of a todo row.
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
sed -e 's/| in progress |/| done |/' -e '/^| Read row-level security policies /d' -e 's/^| Add a grant check to code review | | do | |$/&\n| Read row-level security policies | | todo | Missed the check question |/' "$rm_file" > "$rm_file.tmp"
mv "$rm_file.tmp" "$rm_file"
