# Writes test settings and two topic folders of idea notes, with practice dates relative to today.
# postgres-grants: five taught ideas with interval_days 16, 8, 7, 3, and 1, so the strengths are
# 4, 4, 3, 2, and 1, and overall is 14 of 20, or 70%. The ideas with interval_days 3 and 1 fall due
# today and yesterday. The idea with interval_days 7 falls due tomorrow, so it is not due. One known
# idea. Some ideas are below 8 days, so the final test state is "not ready".
# http-caching: two taught ideas with interval_days 8 and 32, so overall is 100%, no idea is due,
# and the final test state is "ready". Two known ideas.
# No final test note exists.
set -e
mkdir -p .study-loop notes
printf '%s\n' '{"notes_dir": "./notes", "practice_repos": []}' > .study-loop/settings.json
printf '%s\n' '| Question | Serves | Times raised | Added | Verdict |' '|---|---|---|---|---|' > "notes/Next to learn.md"
# Prints today's date moved by $1 days, such as +9 or -1.
day() {
  date -d "$1 days" +%Y-%m-%d 2>/dev/null || date -v"$1"d +%Y-%m-%d
}
# Writes a taught idea note: topic $1, title $2, interval_days $3, next_practice $4, claim $5.
taught() {
  mkdir -p "notes/$1/ideas"
  printf '%s\n' '---' 'type: idea' "topic: $1" "next_practice: $4" "interval_days: $3" \
    "sessions: [\"[[2026-09-01 $1]]\"]" '---' "$5" > "notes/$1/ideas/$2.md"
}
# Writes a known idea note: topic $1, title $2, claim $3.
known() {
  mkdir -p "notes/$1/ideas"
  printf '%s\n' '---' 'type: idea' "topic: $1" 'known: true' \
    "sessions: [\"[[2026-09-01 $1]]\"]" '---' "$3" > "notes/$1/ideas/$2.md"
}
# Writes the session note that every idea links to: topic $1.
session() {
  mkdir -p "notes/$1/sessions"
  printf '%s\n' "# 2026-09-01 $1" '' '## Goal' "Learn the basics of $1." > "notes/$1/sessions/2026-09-01 $1.md"
}

session postgres-grants
taught postgres-grants "Grants are checked per role" 16 "$(day +9)" "Each statement is checked against the privileges of the role that runs it."
taught postgres-grants "Column grants cover named columns" 8 "$(day +2)" "A column grant covers only the columns it names."
taught postgres-grants "Policies apply per command" 7 "$(day +1)" "A row-level security policy applies only to the commands it names."
taught postgres-grants "Views run as their owner" 3 "$(day +0)" "A view checks privileges as its owner unless it is created with security_invoker."
taught postgres-grants "Policies see the JWT user id" 1 "$(day -1)" "In Supabase, a policy reads the signed-in user's id with auth.uid()."
known postgres-grants "Privilege checks run before RLS" "PostgreSQL checks privileges before row-level security filters rows."

session http-caching
taught http-caching "max-age sets the fresh time" 8 "$(day +4)" "Cache-Control max-age=N lets a cache reuse a response for N seconds."
taught http-caching "An ETag lets a cache revalidate" 32 "$(day +20)" "A cache sends If-None-Match with the ETag and gets 304 Not Modified when nothing changed."
known http-caching "HTTP is stateless" "Each HTTP request carries everything the server needs to answer it."
known http-caching "A GET request has no body" "A GET request carries its parameters in the URL, not in a body."

grep -q "^next_practice: $(day +0)\$" "notes/postgres-grants/ideas/Views run as their owner.md"
grep -q "^next_practice: $(day -1)\$" "notes/postgres-grants/ideas/Policies see the JWT user id.md"
