# Marks the first two road map rows done, so the next open row is the do row.
# Copies the checker's fixture notes into ./notes and writes test settings in the run's working directory.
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
rm -f notes/Next\ to\ learn.md.bak

rm_file="notes/roadmaps/Read a migration and spot a missing grant.md"
sed -e "s/| in progress |/| done |/" -e "s/| todo |/| done |/" "$rm_file" > "$rm_file.tmp"
mv "$rm_file.tmp" "$rm_file"
