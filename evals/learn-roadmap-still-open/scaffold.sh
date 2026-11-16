# Copies the fixture notes. The first road map row is in progress. Its newest session note has no
# "Not reached" steps: it planned two steps, and the last one, "Spot a missing column grant in a
# migration", ended still open because the learner asked for the answer at its check.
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
printf '%s\n' '# 2026-10-28 postgres-grants' '' '## Goal' 'Check grants per column.' '' '## Time available' '30 minutes.' '' '## What the probe found' 'The learner knew that column privileges are checked per named column.' '' '## Plan' '1. A table-level REVOKE of a privilege also removes that privilege'"'"'s column grants.' '2. Spot a missing column grant in a migration.' '' '## Still open' '- Step 2, "Spot a missing column grant in a migration": the learner asked for the answer at its check, so no check passed.' '' '## Ideas added' '- [[Column privileges are checked per named column]]' '' 'Road map: [[Read a migration and spot a missing grant]]' > "notes/postgres-grants/sessions/2026-10-28 postgres-grants.md"
