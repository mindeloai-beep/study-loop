# Copies the fixture notes. The first road map row is in progress and has one saved resource whose link was opened.
# The newest session note gets two "Not reached" steps, so an accepted plan waits to be taught.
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
