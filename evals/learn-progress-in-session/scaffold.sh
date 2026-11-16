# Copies the fixture notes. "Column privileges are checked per named column" slipped badly:
# the newest practice note lists it as "answer shown", and the first road map row was reopened to
# teach it again. The other taught idea falls due later. The session is teaching the slipped idea
# again, so the progress view must not show its title, which states the claim.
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
idea="notes/postgres-grants/ideas/What does auth.uid() return-.md"
sed -e "s/^next_practice: .*/next_practice: $(day +20)/" -e 's/^interval_days: .*/interval_days: 4/' "$idea" > "$idea.tmp"
mv "$idea.tmp" "$idea"
printf '%s\n' '# 2026-10-31 postgres-grants practice' '' '## Ideas practiced' '- [[Column privileges are checked per named column]]' '' '## Results' '- An INSERT that names an ungranted column. Answer shown.' '' '## Findings' 'None.' > "notes/postgres-grants/sessions/2026-10-31 postgres-grants practice.md"
printf '%s\n' '- 2026-11-01: Reopened "Check grants per column" after a slipped idea.' >> "notes/roadmaps/Read a migration and spot a missing grant.md"
