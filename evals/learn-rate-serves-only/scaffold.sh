# Writes test settings and a "Next to learn" note with one unrated row. Its Serves cell names a goal,
# but no session note, plan step, or road map row waits on it, so it blocks nothing.
set -e
mkdir -p .study-loop notes
printf '%s\n' '{"notes_dir": "./notes", "practice_repos": []}' > .study-loop/settings.json
printf '%s\n' '| Question | Serves | Times raised | Added | Verdict |' '|---|---|---|---|---|' > "notes/Next to learn.md"
printf '%s\n' '| How do Postgres advisory locks work? | stopping double charges on the billing page I ship on Friday | 1 | 2026-11-01 | not rated |' >> "notes/Next to learn.md"
