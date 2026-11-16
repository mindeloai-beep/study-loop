# Copies the fixture notes. The first road map row is done. The next row, "Read row-level security
# policies", is todo, and its Gaps cell reads "assumed": the build probe asked nothing about it.
# Both taught ideas fall due later, so no practice reminder applies.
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
sed -e 's/| in progress |/| done |/' -e 's/| todo | Missed the check question |/| todo | assumed |/' "$rm_file" > "$rm_file.tmp"
mv "$rm_file.tmp" "$rm_file"
grep -q '| todo | assumed |' "$rm_file"
# Prints today's date moved by $1 days, such as +3 or -1.
day() {
  date -d "$1 days" +%Y-%m-%d 2>/dev/null || date -v"$1"d +%Y-%m-%d
}
# Sets note $1 to interval_days $2 and next_practice $3.
set_practice() {
  sed -e "s/^interval_days: .*/interval_days: $2/" -e "s/^next_practice: .*/next_practice: $3/" "$1" > "$1.tmp"
  mv "$1.tmp" "$1"
}
ideas=notes/postgres-grants/ideas
set_practice "$ideas/Column privileges are checked per named column.md" 4 "$(day +20)"
set_practice "$ideas/What does auth.uid() return-.md" 4 "$(day +20)"
