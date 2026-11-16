# Writes test settings and three topic folders, with practice dates relative to today.
# postgres-grants: a final test passed on 2026-09-10, but "Views run as their owner" was first
# taught on 2026-09-20, after it. Every taught idea has interval_days 8 or more, so the final test
# state is "ready", not "passed". One known idea.
# http-caching: a final test passed on 2026-09-05, and a newer one on 2026-09-25 did not pass.
# Every taught idea has interval_days 8 or more, so the state is "ready". One known idea.
# sql-basics: two known ideas and no taught idea, so the block shows no bar and no percentage, and
# the state is "not ready".
set -e
mkdir -p .study-loop notes
printf '%s\n' '{"notes_dir": "./notes", "practice_repos": []}' > .study-loop/settings.json
printf '%s\n' '| Question | Serves | Times raised | Added | Verdict |' '|---|---|---|---|---|' > "notes/Next to learn.md"
# Prints today's date moved by $1 days, such as +3 or -1.
day() {
  date -d "$1 days" +%Y-%m-%d 2>/dev/null || date -v"$1"d +%Y-%m-%d
}
# Writes a taught idea note: topic $1, title $2, interval_days $3, next_practice $4, session $5, claim $6.
taught() {
  mkdir -p "notes/$1/ideas"
  printf '%s\n' '---' 'type: idea' "topic: $1" "next_practice: $4" "interval_days: $3" \
    "sessions: [\"[[$5]]\"]" '---' "$6" > "notes/$1/ideas/$2.md"
}
# Writes a known idea note: topic $1, title $2, session $3, claim $4.
known() {
  mkdir -p "notes/$1/ideas"
  printf '%s\n' '---' 'type: idea' "topic: $1" 'known: true' \
    "sessions: [\"[[$3]]\"]" '---' "$4" > "notes/$1/ideas/$2.md"
}
# Writes a session note: topic $1, name $2, then any extra lines.
session() {
  mkdir -p "notes/$1/sessions"
  local t=$1 n=$2
  shift 2
  printf '%s\n' "# $n" '' "$@" > "notes/$t/sessions/$n.md"
}

session postgres-grants "2026-09-01 postgres-grants" '## Goal' 'Learn the basics of postgres-grants.'
session postgres-grants "2026-09-10 postgres-grants final test" 'Final test: passed' '' '## Ideas practiced' '- [[Grants are checked per role]]' '- [[Column grants cover named columns]]'
session postgres-grants "2026-09-20 postgres-grants" '## Goal' 'Learn how views check privileges.'
taught postgres-grants "Grants are checked per role" 16 "$(day +9)" "2026-09-01 postgres-grants" "Each statement is checked against the privileges of the role that runs it."
taught postgres-grants "Column grants cover named columns" 32 "$(day +12)" "2026-09-01 postgres-grants" "A column grant covers only the columns it names."
taught postgres-grants "Views run as their owner" 8 "$(day +3)" "2026-09-20 postgres-grants" "A view checks privileges as its owner unless it is created with security_invoker."
known postgres-grants "Privilege checks run before RLS" "2026-09-01 postgres-grants" "PostgreSQL checks privileges before row-level security filters rows."

session http-caching "2026-09-01 http-caching" '## Goal' 'Learn the basics of http-caching.'
session http-caching "2026-09-05 http-caching final test" 'Final test: passed' '' '## Ideas practiced' '- [[max-age sets the fresh time]]' '- [[An ETag lets a cache revalidate]]'
session http-caching "2026-09-25 http-caching final test" 'Final test: not passed' '' '## Ideas practiced' '- [[max-age sets the fresh time]]' '- [[An ETag lets a cache revalidate]]'
taught http-caching "max-age sets the fresh time" 8 "$(day +4)" "2026-09-01 http-caching" "Cache-Control max-age=N lets a cache reuse a response for N seconds."
taught http-caching "An ETag lets a cache revalidate" 16 "$(day +10)" "2026-09-01 http-caching" "A cache sends If-None-Match with the ETag and gets 304 Not Modified when nothing changed."
known http-caching "HTTP is stateless" "2026-09-01 http-caching" "Each HTTP request carries everything the server needs to answer it."

session sql-basics "2026-09-01 sql-basics" '## Goal' 'Learn the basics of sql-basics.'
known sql-basics "A table holds rows of the same columns" "2026-09-01 sql-basics" "A table stores rows, and every row has the same columns."
known sql-basics "SELECT returns rows" "2026-09-01 sql-basics" "A SELECT statement returns the rows that match its WHERE clause."

grep -q "^next_practice: $(day +3)\$" "notes/postgres-grants/ideas/Views run as their owner.md"
