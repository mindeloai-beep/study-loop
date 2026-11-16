# Writes test settings and an empty "Next to learn" note. The session taught one claim, and the
# probe assumed two easier prerequisites that the taught claim does not rest on.
set -e
mkdir -p .study-loop notes
printf '%s\n' '{"notes_dir": "./notes", "practice_repos": []}' > .study-loop/settings.json
printf '%s\n' '| Question | Serves | Times raised | Added | Verdict |' '|---|---|---|---|---|' > "notes/Next to learn.md"
