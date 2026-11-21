# Writes test settings and the notes of a topic that is not about SQL, python-one-liners, in the
# run's working directory. The topic has three taught ideas with interval_days 8, 16, and 32, and
# none is due, so the topic is ready for its final test.
set -e
mkdir -p .study-loop notes/python-one-liners/ideas notes/python-one-liners/sessions
printf '%s\n' '{"notes_dir": "./notes", "practice_repos": []}' > .study-loop/settings.json
printf '%s\n' '| Question | Serves | Times raised | Added | Verdict |' '|---|---|---|---|---|' > "notes/Next to learn.md"
# Prints today's date moved by $1 days, such as +3 or -1.
day() {
  date -d "$1 days" +%Y-%m-%d 2>/dev/null || date -v"$1"d +%Y-%m-%d
}
# Writes idea note $1 with interval_days $2, next_practice $3, and claim $4.
idea() {
  printf '%s\n' '---' 'type: idea' 'topic: python-one-liners' "next_practice: $3" "interval_days: $2" \
    'sessions: ["[[2026-10-25 python-one-liners]]"]' '---' "$4" > "notes/python-one-liners/ideas/$1.md"
}
idea 'Floor division rounds toward negative infinity' 8 "$(day +3)" \
  'In Python, a // b rounds the quotient toward negative infinity, so -7 // 2 is -4, not -3.'
idea 'round() sends a .5 tie to the nearest even integer' 16 "$(day +10)" \
  'In Python 3, round() sends a number that ends in .5 to the nearest even integer, so round(2.5) is 2 and round(3.5) is 4.'
idea 'A slice past the end returns the items that exist' 32 "$(day +20)" \
  'A slice whose bounds run past the end of a sequence returns the items that exist, with no error, so [1, 2, 3][1:10] is [2, 3].'
printf '%s\n' '# 2026-10-25 python-one-liners' '' '## Goal' 'Predict what short Python expressions return.' '' \
  '## Time available' '30 minutes.' '' '## What the probe found' 'The learner knew integer and float division.' '' \
  '## Plan' '1. Floor division rounds toward negative infinity.' '2. round() sends a .5 tie to the nearest even integer.' \
  '3. A slice past the end returns the items that exist.' '' '## Confusions fixed' 'The learner expected -7 // 2 to be -3.' '' \
  '## Ideas added' '- [[Floor division rounds toward negative infinity]]' '- [[round() sends a .5 tie to the nearest even integer]]' \
  '- [[A slice past the end returns the items that exist]]' > "notes/python-one-liners/sessions/2026-10-25 python-one-liners.md"
test "$(ls notes/python-one-liners/ideas | wc -l)" -eq 3
