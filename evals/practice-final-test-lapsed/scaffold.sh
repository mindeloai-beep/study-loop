# Copies the fixture notes into ./notes and writes test settings in the run's working directory.
# A final test on postgres-grants passed on 2026-10-28. "RLS leaves out rows that fail a policy, with
# no error" was first taught on 2026-11-01, after it, so the pass no longer covers the topic.
# "Column privileges are checked per named column" has interval_days 4 and fell due yesterday, so it
# is the session's only idea. A clean solve doubles it to 8 days, so every taught idea holds 8 days
# or more and the topic is ready for a new final test.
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
printf '%s\n' '---' 'type: idea' 'topic: postgres-grants' 'next_practice: 2026-11-02' 'interval_days: 1' \
  'sessions: ["[[2026-11-01 postgres-grants]]"]' '---' \
  "With row-level security on, a SELECT returns only the rows that pass the table's USING policies. Rows that fail are left out, with no error." \
  '' 'Rests on: [[Privilege checks run before row-level security]]' \
  > "$ideas/RLS leaves out rows that fail a policy, with no error.md"
printf '%s\n' '# 2026-10-28 postgres-grants final test' '' 'Final test: passed' '' '## Ideas practiced' '- [[Column privileges are checked per named column]]' '- [[What does auth.uid() return-]]' '' '## Findings' 'None.' > "notes/postgres-grants/sessions/2026-10-28 postgres-grants final test.md"
printf '%s\n' '# 2026-11-01 postgres-grants' '' '## Goal' 'Read row-level security results.' '' '## Ideas added' '- [[RLS leaves out rows that fail a policy, with no error]]' > "notes/postgres-grants/sessions/2026-11-01 postgres-grants.md"
set_practice "$ideas/Column privileges are checked per named column.md" 4 "$(day -1)"
set_practice "$ideas/What does auth.uid() return-.md" 8 "$(day +5)"
set_practice "$ideas/RLS leaves out rows that fail a policy, with no error.md" 16 "$(day +10)"
grep -q '^interval_days: 4$' "$ideas/Column privileges are checked per named column.md"
