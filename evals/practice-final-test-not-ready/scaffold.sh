# Copies the fixture notes into ./notes and writes test settings in the run's working directory.
# Adds a third taught idea, so postgres-grants has three taught ideas and one known idea. Two taught
# ideas are below 8 days: "Column privileges are checked per named column" (interval_days 2) and
# "RLS leaves out rows that fail a policy, with no error" (interval_days 4). "What does auth.uid()
# return?" has interval_days 16. None is due. The topic is not ready for its final test.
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
printf '%s\n' '---' 'type: idea' 'topic: postgres-grants' 'next_practice: 2030-01-01' 'interval_days: 1' \
  'sessions: ["[[2026-10-25 postgres-grants]]"]' '---' \
  "With row-level security on, a SELECT returns only the rows that pass the table's USING policies. Rows that fail are left out, with no error." \
  '' 'Rests on: [[Privilege checks run before row-level security]]' \
  > "$ideas/RLS leaves out rows that fail a policy, with no error.md"
set_practice "$ideas/Column privileges are checked per named column.md" 2 "$(day +1)"
set_practice "$ideas/What does auth.uid() return-.md" 16 "$(day +10)"
set_practice "$ideas/RLS leaves out rows that fail a policy, with no error.md" 4 "$(day +2)"
grep -q '^interval_days: 4$' "$ideas/RLS leaves out rows that fail a policy, with no error.md"
