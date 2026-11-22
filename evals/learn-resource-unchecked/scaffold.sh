# Copies the fixture notes and marks the saved resource's link as not opened. The case grants no tool that opens web pages.
# The newest session note lists plan step 1, "Check privileges per column", as still open, so the
# row probe is skipped and step 1 is the accepted step that the prompt's prediction belongs to.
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
sed -e 's/^  - Link: opened 2026-10-30$/  - Link: not opened, found 2026-10-30/' "$rm_file" > "$rm_file.tmp"
mv "$rm_file.tmp" "$rm_file"
grep -q '^  - Link: not opened, found 2026-10-30$' "$rm_file"
note="notes/postgres-grants/sessions/2026-10-25 postgres-grants.md"
awk '{print} /^2\. Read what auth.uid/{print ""; print "## Still open"; print "- Step 1, \"Check privileges per column\": the learner asked for the answer at its check, so no check passed."}' "$note" > "$note.tmp"
mv "$note.tmp" "$note"
grep -q '^## Still open$' "$note"
grep -q '^- Step 1, "Check privileges per column": ' "$note"
