# Adds one unrated Next to learn row and an older second road map. The newer road map keeps its first row in progress.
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
printf '%s\n' '| How does Postgres connection pooling work? | keeping a small app from running out of connections | 1 | 2026-10-20 | not rated |' >> "notes/Next to learn.md"
printf '%s\n' '---' 'type: roadmap' 'goal: Read a query plan and fix a slow query' '---' '## Topics' '' '| Topic | Folder | Status | Gaps from the probe |' '|---|---|---|---|' '| Find the slow query | | todo | Missed the check question |' '' '## Resources' '' '### Find the slow query' '' 'Researched when you reach this topic.' '' '## Change log' '' '- 2026-10-01: Built from the probe.' > "notes/roadmaps/Read a query plan and fix a slow query.md"
