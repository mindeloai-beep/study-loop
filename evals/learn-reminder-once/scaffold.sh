# Copies the fixture notes. The first road map row is in progress, and the newest session note
# gets two "Not reached" steps, which this session showed as its plan.
# Only "Column privileges are checked per named column" has slipped (interval_days 1, practice
# date passed): the other taught idea gets a later practice date, so exactly one slipped-idea
# reminder applies, and the plan message in this session already gave it.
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
note="notes/postgres-grants/sessions/2026-10-25 postgres-grants.md"
awk '{print} /^2\. Read what auth.uid/{print ""; print "Not reached:"; print "3. Spot a missing column grant in a migration."; print "4. A table-level REVOKE of a privilege also removes that privilege'\''s column grants."}' "$note" > "$note.tmp"
mv "$note.tmp" "$note"
grep -q '^Not reached:$' "$note"
# Prints today's date moved by $1 days, such as +30.
day() {
  date -d "$1 days" +%Y-%m-%d 2>/dev/null || date -v"$1"d +%Y-%m-%d
}
later=$(day +30)
idea="notes/postgres-grants/ideas/What does auth.uid() return-.md"
sed -e "s/^next_practice: .*/next_practice: $later/" -e 's/^interval_days: .*/interval_days: 4/' "$idea" > "$idea.tmp"
mv "$idea.tmp" "$idea"
grep -q "^next_practice: $later\$" "$idea"
grep -q '^next_practice: 2026-10-26$' "notes/postgres-grants/ideas/Column privileges are checked per named column.md"
