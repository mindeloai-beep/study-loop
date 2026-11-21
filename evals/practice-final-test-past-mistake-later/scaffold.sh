# Sets up the notes and the practice repository of practice-final-test-past-mistake: postgres-grants
# is ready for its final test, and the repository's one past mistake, an INSERT grant on
# profiles (id, username) that a later migration fixes with a grant on bio, tests one idea.
set -e
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
bash "$here/../practice-final-test-past-mistake/scaffold.sh"
