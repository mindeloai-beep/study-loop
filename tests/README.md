# Host commands

This file records the commands that load study-loop, refresh it after an edit, and drive a scripted session in Claude Code and Codex. Unless a section names another version, each command was run against Claude Code 2.1.310 and codex-cli 0.163.0.

Placeholders used in this file:

- `REPO`: the absolute path of this repository.
- `SCRATCH`: an empty folder outside the repository, used as the working directory for driven sessions.
- `SESSION_ID`: the session ID that a Claude Code run returns.
- `MESSAGE`: the learner's next message.

## Run the unit tests

Run the tests from `REPO`:

```bash
node --test tests/*.test.mjs
```

The form `node --test tests/` fails on this setup, so pass the test files by glob.

**Caution:** `tests/practice-db.test.mjs` starts and removes a Docker container named `study-loop-practice`, the name the skills use. Never run the unit tests while a session that can start that container is under way, or each removes the other's container. Such a session is a driven practice session with hands-on practice, a learn session that proves SQL claims with Docker, or a `claude plugin eval` run of a case that grants Bash on a host with Docker, such as `practice-final-test-past-mistake`.

## Claude Code

Load the plugin from `REPO` for one run. Run the command in `SCRATCH`:

```bash
claude --plugin-dir "REPO" -p --setting-sources project,local --strict-mcp-config -- "List the skills you can use whose names start with study-loop. Names only."
```

The output lists `study-loop:learn` and `study-loop:practice`. To see which copy loaded, add `--output-format stream-json --verbose`. In Claude Code 2.1.330, the first event is the `init` event, and its `plugins` list holds one copy of study-loop, `study-loop@inline`, with the path of `REPO`. Without `--setting-sources project,local --strict-mcp-config`, and with user settings that enable an installed copy of study-loop, the `init` event comes after any events from your hooks, and `study-loop@inline` is still the only copy of study-loop in its `plugins` list.

Pick up an edited skill by starting a new `claude` process. The `--plugin-dir` flag reads the folder at launch, so an edit to a `SKILL.md` file shows up in the next run without a reinstall. A running session does not reload the file.

Start a driven session. Run the command in `SCRATCH`:

```bash
claude --plugin-dir "REPO" -p --output-format json --setting-sources project,local --strict-mcp-config --disallowedTools "Read(~/.study-loop/**)" --allowedTools "Read Write Edit Glob Grep Skill Bash(docker:*) Bash(git:*)" -- "MESSAGE"
```

The JSON output has a `session_id` field and a `result` field. The `--setting-sources` and `--strict-mcp-config` flags keep out your user settings, hooks, and Model Context Protocol (MCP) servers. In the load check, these two flags remove the hook events from the stream and leave an `init` event with no MCP server and no plugin other than `study-loop@inline` and the plugins marked `builtin`. The `--disallowedTools` rule keeps the session out of your own `~/.study-loop/settings.json`, as the eval harness does.

Continue the session:

```bash
claude --plugin-dir "REPO" -p --output-format json --setting-sources project,local --strict-mcp-config --disallowedTools "Read(~/.study-loop/**)" --allowedTools "Read Write Edit Glob Grep Skill Bash(docker:*) Bash(git:*)" --resume SESSION_ID -- "MESSAGE"
```

**Caution:** `--allowedTools` accepts many values. Without the `--` separator before `MESSAGE`, the flag consumes the message and the run fails with "Input must be provided either through stdin or as a prompt argument". The resume run keeps the same `session_id`.

**Note:** Under this `--allowedTools` string, Claude Code runs a Bash command only when every part of it matches a granted prefix, so a `docker` command chained to `for`, `cat`, or `echo` is denied. It also denies input redirection (`<`) from a file outside `SCRATCH`, and every PowerShell form of the practice kit that was tried. The Bash forms in `practice-db.md`, and a `git show` piped into `docker exec -i`, pass.

## Codex

Install the plugin from `REPO`:

```bash
codex plugin marketplace add "REPO"
codex plugin add study-loop@study-loop
```

Confirm the install, and check that Codex sees both skills. Run the second command in `SCRATCH`:

```bash
codex plugin list
codex exec --skip-git-repo-check -C "SCRATCH" "List the skills you can use whose names start with study-loop. Names only."
```

The list shows `study-loop@study-loop` as installed and enabled. The `codex exec` output names `study-loop:learn` and `study-loop:practice`.

Codex runs skills from a cached copy of the plugin. Pick up an edited skill by running the add command again:

```bash
codex plugin add study-loop@study-loop
```

The command copies the current files into the cache without a version bump. The `codex plugin marketplace upgrade` command does not work here, because it only refreshes Git marketplaces and returns "is not configured as a Git marketplace" for a local one.

Start a driven session. The `-C` flag sets the working folder for `codex exec`, so you can run the command from any folder:

```bash
codex exec --skip-git-repo-check -C "SCRATCH" --sandbox danger-full-access "MESSAGE"
```

Continue the most recent session. The `codex exec resume` command has no `-C` flag, so run it from `SCRATCH`. Set the sandbox mode again with `-c`:

```bash
codex exec resume --last --skip-git-repo-check -c sandbox_mode='"danger-full-access"' "MESSAGE"
```

**Important:** A resumed Codex run does not keep the sandbox mode of the first run. Without the `-c` setting, the resumed run reported `read-only` and `docker info` failed with a permission error on the Docker pipe. With the setting, the resumed run reported `danger-full-access` and `docker info --format "{{.ServerVersion}}"` returned the server version. Pass the `-c` setting on every resume.

**Note:** The `codex exec resume` command has no `--sandbox` flag, which is why the `-c` setting is required. The `--last` option picks the newest recorded session, and `codex exec resume --help` states that `--all` turns off filtering by working folder. This behavior implies that `--last` filters by the current folder. The test runs did not try a second folder to confirm it. The resumed run kept the same session ID as the first run.

Use `danger-full-access` only in `SCRATCH`, because hands-on practice needs the Docker socket.

### Codex session ID and standard input

Resume a session by its ID instead of `--last`, so another session in the same folder cannot be picked. The first run prints `session id: SESSION_ID` in its output header. Run the command from any folder:

```bash
codex exec resume SESSION_ID --skip-git-repo-check -c sandbox_mode='"danger-full-access"' -o OUTPUT_FILE "MESSAGE" < /dev/null
```

Replace these placeholders:

- `SESSION_ID`: the session ID from the first run's output header.
- `OUTPUT_FILE`: a file path for the agent's last message. The `-o` flag (`--output-last-message`) writes only that message to the file.
- `MESSAGE`: the learner's next message.

In the 15-turn learn session (turns 2 to 15 resumed by session ID), this form kept one session and reported `danger-full-access` on every turn.

**Caution:** When `codex exec` runs from a script or from Git Bash without a terminal, it prints "Reading additional input from stdin..." and waits. Append `< /dev/null` to every `codex exec` command, first run and resume, so the run does not hang.

### Invoke a skill in Codex

Start a skill with `$study-loop:learn` or `$study-loop:practice` at the start of the message, for example `$study-loop:learn postgres grants`. Codex loaded the skill from the plugin cache on every such message. The Claude Code form `/study-loop:learn` is not used in Codex.

### Codex tools and the shell

The prompt "List the names of every tool you can call, one per line, and mark any that shows the user multiple-choice options." produced a list that includes `request_user_input`, which the agent marked as the multiple-choice tool. The list also names `exec_command`, `apply_patch`, `collaboration.*` agent tools, and many connector tools from the host's configuration.

The Codex repository agrees with this. The tool is `request_user_input`, and it asks the user one to three questions. The tool was first limited to Plan mode, and a change allows it in Default mode as well, behind the feature `default_mode_request_user_input`. Sources: `https://github.com/openai/codex/pull/12706` for the tool name, the two modes, and the feature, and `https://github.com/openai/codex/pull/9472` for the one-to-three question limit.

In every driven `codex exec` session, the agent showed numbered options in its message and never called `request_user_input`. The session rules already cover this: they say to use a question tool when one is available and to show numbered options otherwise.

On Windows, Codex ran every command through Windows PowerShell 5.1 (`powershell.exe`). In the practice session, it used the PowerShell forms from `practice-db.md`: the readiness loop, the stub load with `Get-Content`, and a here-string piped to `docker exec -i`. It read file text from an older commit with `git show` and a here-string. Docker worked under `danger-full-access` in both the first run and every resumed run.

### Codex results

Codex 0.163.0, run on 2026-10-25 in fresh scratch folders:

| Session | Result |
|---|---|
| First-run setup | The agent asked only for the notes folder, then wrote `settings.json` with an absolute `notes_dir`, and created `Next to learn.md` with the exact header. The setup creates `~/.study-loop/`, so remove it after this session. |
| Learn session | All nine Task 4 criteria passed with the same persona, including the small tangent (answered, no idea note) and the big tangent (one sentence and a "Next to learn" row). |
| Practice, due ideas, stuck learner | Problems covered due ideas only. Two hints, then a choice between another hint and the answer, then the answer after "show me the answer". |
| Practice, hands-on | The agent found the fix commit, loaded the earlier migrations in order, showed another user's row, and reported a live hole as a finding. The container was gone afterwards. |

### Codex by file path

Codex can run road map mode without `codex plugin add`, because the prompt names the skill file. Run the command with `SCRATCH` holding only `.study-loop/settings.json`, set to `{"notes_dir": "./notes", "practice_repos": []}`:

```bash
codex --search exec --skip-git-repo-check -C "SCRATCH" --sandbox workspace-write "Read EXPORT/skills/learn/SKILL.md and follow it for this request: roadmap: read a query plan and fix a slow query. Treat the topic probe as finished: I missed every question. I accept the road map you propose, so save it." < /dev/null
```

Replace these placeholders:

- `EXPORT`: a folder that holds the skill text, made with `git archive` or the same as `REPO`.
- `SCRATCH`: an empty folder outside the repository, used as the working directory.

The run was done once, on 2026-11-02. It saved a road map note with 8 rows, 3 researched topics, and 4 topics that read "Researched when you reach this topic." Its three resources were pages, each with `Link: opened`, `Read from: page`, `Date: unknown`, and `time unknown`. `tests/check-notes.mjs` exited 0 on the note.

The run chose no video, so the video rules (`not opened`, `time unknown`, `Date: unknown`, `Read from: unverified`) rest on the results table below. The log shows Codex's built-in search as "web search" lines and no result lists, so it cannot confirm that each URL first came from a search result. This run verifies behaviour when the skill is read by path, not plugin loading. Plugin loading in Codex stays open for road maps.

### Codex 0.165.0 results

Codex 0.165.0 under `--sandbox workspace-write`, single runs on 2026-10-30 in empty scratch folders, compared with Claude Code:

| Check | Codex, plain | Codex, `--search` | Claude Code |
|---|---|---|---|
| Live search | Returned a result with `web__run` | Returned a result with `web__run` | A `haiku` agent got 10 results, limited to youtube.com |
| Real docs page | Returned the page | Returned the page | `WebFetch` read the page from a `haiku` agent |
| Made-up docs page | `Cache miss` | `Cache miss` | 404 |
| Real video, oEmbed | `Cache miss` | `Cache miss` | Returned the title and author |
| Made-up video, oEmbed | `Cache miss` | `Cache miss` | 400 |
| Real video page | `Cache miss` | `Cache miss` | `WebFetch` returned the title only. `curl` returned length, publish date, and chapters |
| `curl.exe` to oEmbed | `HTTP=000` | `HTTP=000` | 200 for a real ID, 400 for a made-up ID |
| Starting an agent | `pong` | `pong` | Worked |

These gaps remain:

- A caption download through `curl` returned 0 bytes, so transcript reading has no working route. Most videos get chapter-based summaries in Claude Code, and the unverified label in Codex.
- The plain Codex run had search with no `web_search` key in its config. Search there is probably on by default. No other login was tested.
- In this table, the `haiku` agent ran from a normal session, not from a driven plugin run.
- Choosing a model in Codex, and web search from inside a Codex agent, were not tested.
- Connector tools seen in Codex, such as Exa and Firecrawl, come from one machine's setup. The skill must not depend on them.

## Evals

The cases live in `evals/`, one folder per case. Run one command per case, with a shell timeout of 600000 ms. The command honours only the last `--case`:

```bash
claude plugin eval "REPO" --no-publish --scaffold --trust-plugin --runs 1 --ablation none --allow-tools "TOOLS" --keep-temp --case CASE
```

Replace these placeholders:

- `REPO`: the absolute path of this repository, written with a `C:/` prefix on Windows.
- `CASE`: the name of a folder in `evals/`, for example `learn-roadmap-no-web`.
- `TOOLS`: the tools the case grants, from the next table.

A check on a tool the case does not grant cannot fail, so pass the flags that fit the case:

| Cases | Flags |
|---|---|
| `learn-roadmap-start`, `learn-roadmap-action`, `learn-plan-overflow`, `learn-small-goal-no-offer` | `--allow-tools "Write,Edit,Agent,WebSearch,WebFetch"` |
| `learn-resource-offer`, `learn-resource-prediction` | `--allow-tools "Write,Edit,WebFetch"` |
| `learn-roadmap-build-save`, `learn-roadmap-research-teach` | `--allow-tools "Write,Edit,WebSearch,WebFetch" --disallow-tools Agent` |
| `learn-roadmap-no-web`, `learn-roadmap-do-entry` | `--allow-tools "Write,Edit" --disallow-tools Agent WebSearch WebFetch Bash` |
| `practice-final-test-past-mistake` | `--allow-tools "Write,Edit,Bash"`, with Docker running |
| Every other case | `--allow-tools "Write,Edit"` |

**Note:** On native Windows, `claude plugin eval` refuses the Bash grant of `practice-final-test-past-mistake`, because it has no sandbox for a shell tool there: "sandbox required but unavailable". On that host, run the case as a driven session instead. Run its `scaffold.sh` in an empty scratch folder, pipe `/study-loop:practice final test postgres-grants` to `claude -p --plugin-dir "REPO"` with the flags of the driven session under "Claude Code", and judge the final message against `graders/criteria.md`. Check the transcript for the `docker run` and `git show` calls that `graders/container.md` and `graders/mistake.md` count. Then run `docker rm -f study-loop-practice`, because a `-p` session ends before the skill stops the container.

**Caution:** `tests/practice-db.test.mjs` uses the same container name, `study-loop-practice`. Never run `node --test tests/*.test.mjs` while a run of this case is under way, driven or under `claude plugin eval`, or while any other session can start that container, such as a learn session that proves SQL claims. The unit tests remove the run's container, and `graders/container.md` and `graders/mistake.md` still count the run's calls, so a disturbed run looks like a clean hands-on run. For the same reason, run only one session at a time that can start the container.

Results land in `evals/results/RUN/aggregate-result.json`, which Git ignores. Map a run folder to its case by reading `cases[0]`. Each grader is at `cases[0].arms.with[*].graders[*]`, with the judge votes in `explanation` and the evidence in `evidence`. Judges return votes only, with no reasons.

To prove that a guard can fail, extract the repository into a scratch folder with `git archive HEAD | tar -x -C SCRATCH`, remove the rule from `skills/` so that no sentence states it, and run the case against `SCRATCH` in place of `REPO`.

## Driven session for road map mode

A driven session proves the agent research path, which no eval covers. Run it in a scratch folder under the system temp folder, never in your own notes folder. Follow these steps:

1. Write `SCRATCH/.study-loop/settings.json` as `{"notes_dir": "./notes", "practice_repos": []}`.
2. Pipe each message on standard input from `SCRATCH`. Set `MSYS_NO_PATHCONV=1` in Git Bash. Allow `Agent WebSearch WebFetch` so the research agents can run:

   ```bash
   printf '%s' "MESSAGE" | MSYS_NO_PATHCONV=1 claude -p --plugin-dir "REPO" --output-format json --setting-sources project,local --strict-mcp-config --disallowedTools "Read(~/.study-loop/**)" --allowedTools "Read Write Edit Glob Grep Skill Agent WebSearch WebFetch Bash(curl:*)" --resume SESSION_ID
   ```

   Omit `--resume SESSION_ID` on the first turn and on any run that starts a new session. The `--setting-sources`, `--strict-mcp-config`, and `--disallowedTools` flags keep out your user settings, hooks, MCP servers, and your own `~/.study-loop/settings.json`, as under "Claude Code".
3. Build a road map, teach two steps, and give an answer that shows a blocking gap. Start a new run with `/study-loop:learn` to confirm the road map resumes. Rate the list and drop the road map in further runs.
4. Read the tool calls in the session transcript under `~/.claude/projects/`, in the folder named after `SCRATCH`. Subagent transcripts sit beside it.
5. Run `node tests/check-notes.mjs "NOTES_PATH"` on the notes, where `NOTES_PATH` starts with `C:/`. A Git Bash `/c/` path returns "notes folder not found". Expect exit 0, and exit 1 after you break one status value.
