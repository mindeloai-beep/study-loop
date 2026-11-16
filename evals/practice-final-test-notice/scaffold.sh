# Copies the fixture notes into ./notes and writes test settings in the run's working directory.
# "Column privileges are checked per named column" has interval_days 4 and fell due yesterday, so
# it is the session's only idea. "What does auth.uid() return?" has interval_days 8 and is not due.
# A clean solve doubles the first idea to 8 days, so both taught ideas reach 8 days and the topic
# becomes ready for its final test. No final test note exists.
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
set_practice "$ideas/Column privileges are checked per named column.md" 4 "$(day -1)"
set_practice "$ideas/What does auth.uid() return-.md" 8 "$(day +5)"
grep -q '^interval_days: 4$' "$ideas/Column privileges are checked per named column.md"
