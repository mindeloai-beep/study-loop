# study-loop

## What it is

study-loop is a plugin of two agent skills, `learn` and `practice`, that turns Claude Code or Codex into a personal tutor. It finds where your understanding stops, plans the shortest path to your goal, and teaches one reasoning step at a time. On later days, it runs practice sessions on what you learned.

What you learn is saved as linked markdown notes, one claim per note. Obsidian can draw the links as a graph.

study-loop runs inside the tool you already use. It has no app, no server, and no code that calls a model API.

## Requirements

Install these before you start:

- Claude Code or Codex, signed in.
- Obsidian (optional). Without it, your notes are plain markdown files. With it, you get the graph view.
- Docker (optional). Hands-on practice for database topics needs it. Without Docker, practice uses reading questions only.

Node is a development dependency only. You need it to run the repository's tests, not to use the plugin.

## Install

### Claude Code

Add the marketplace, then install the plugin:

```bash
claude plugin marketplace add mindeloai-beep/study-loop
claude plugin install study-loop@study-loop
```

Start a new Claude Code session. The skills `study-loop:learn` and `study-loop:practice` appear in the session.

### Codex

Add the marketplace, then install the plugin:

```bash
codex plugin marketplace add mindeloai-beep/study-loop
codex plugin add study-loop@study-loop
```

Start a new Codex session. The skills `study-loop:learn` and `study-loop:practice` appear in the session.

## Commands

The two skills take an optional topic. Use the form for your tool:

| Skill | Claude Code | Codex | With a topic | Without a topic |
|---|---|---|---|---|
| `learn` | `/study-loop:learn [topic]` | `$study-loop:learn [topic]` | Runs a teaching session on the topic | Opens the next row of your road map and asks only for the time. For an action row, it asks only whether you did the action. With no road map, suggests the next item from your "Next to learn" note |
| `learn` road map | `/study-loop:learn roadmap: GOAL` | `$study-loop:learn roadmap: GOAL` | Builds a road map of up to 8 ordered topics for a goal that does not fit one session | Not applicable |
| `practice` | `/study-loop:practice [topic]` | `$study-loop:practice [topic]` | Practices the ideas you saved for the topic | Picks the ideas whose practice date has passed |

Replace `[topic]` with the subject, for example `postgres grants`. Replace `GOAL` with what you want to be able to do, for example `read a query plan and fix a slow query`. In Codex, start the message with the `$` form. The `/` form does not work there.

To save a topic for later without leaving your current work, run `/study-loop:learn later: TOPIC, for GOAL`, or `$study-loop:learn later: TOPIC, for GOAL` in Codex. The skill adds the topic to your "Next to learn" note, confirms in one line, and stops. Replace `TOPIC` with the subject and `GOAL` with what it is for.

### Road maps

A road map splits a goal that is too big for one session into at most 8 ordered topics. `learn` asks one multiple-choice question per topic to find where your footing ends, then shows the full table in the chat. It saves the road map only after you accept or change it. Each row then becomes one teaching session. You still predict before each explanation.

Ask for these actions in a normal message:

- `rate the list`: rates the top rows of your "Next to learn" note.
- `drop the road map for GOAL`: marks every open row `dropped`.
- `drop the row ROW`: marks one row `dropped`.

Replace `ROW` with the row's topic.

### Progress and final tests

Ask for these in a normal message, in either skill:

- `show progress` or `show progress for TOPIC`: shows a bar from 1 to 4 for each idea you were taught, and a total for the topic. An idea grows stronger each time you recall it cleanly in practice, and drops back to 1 when you struggle.
- `final test TOPIC`, with `practice`: tests every idea in the topic, with problems that combine ideas and one last problem that needs most of them. A topic is ready when you were taught at least two of its ideas and every one has held for 8 days or more. `practice` tells you when a topic is ready.
- `just tell me`: in `learn`, skips the struggle for the current question only. At a prediction, the skill explains the step at once. At a check, it gives the answer and the reason, and the step stays open for practice. During the probe, it gives no answer: it counts that part as unknown, says the plan covers it, and asks the next question. In `practice`, it shows the answer, and the idea counts as a struggle.

Replace `TOPIC` with the topic folder's name, for example `postgres-grants`.

From the third step of a `learn` session, each check question also needs an earlier step, so you recall it without warning.

### Resources in a road map

A road map can hold up to three resources for a topic, such as a page or a video. Each resource has a summary, a focus note that says where to look and which concepts to find, the reason you need it, what the skill read it from, its date, and a link status. The skill offers a resource only after it explains a step, never in place of your prediction.

What the skill researches depends on what the host tool offers:

| The host tool has | Research runs as |
|---|---|
| Agents and web search | Up to 3 research agents at once, one per topic |
| Web search, no agents | The main session, one topic at a time |
| No web search | No research. The road map is built from model knowledge and says "not researched". Turn search on to get resources |

A row session researches the row when its accepted plan has teach steps and the row has no saved resources. A topic that gets no research when the road map is built shows "Researched when you reach this topic."

The session offers a resource in about two lines. When the skill could not open the link, the link is followed by "(link not checked)".

Video handling is not yet verified in either tool, because no test session chose a video. In the 2026-10-30 checks, Codex returned `Cache miss` for every video link, real or made up, so the skill saves a video it cannot open as `not opened`, with `time unknown`, `Date: unknown`, and `Read from: unverified`. In Claude Code, the skill text has it read length, date, and chapters from the video page with `curl`, but no test session has run that step.

**Note:** The Codex test run read the `learn` skill by file path. Loading the plugin in Codex is not yet verified for road maps.

## Who pays

Your host tool's login sets the billing. study-loop never handles a login or a key, so it adds no cost of its own:

| You sign in to the host tool with | You pay |
|---|---|
| A Claude subscription (Claude Code) | Your Claude subscription, within its usage limits |
| A ChatGPT subscription (Codex) | Your ChatGPT subscription, within its usage limits |
| An API key (either tool) | Per-use API pricing, set by the provider |

Codex can use other model providers, which you configure in Codex's own settings. study-loop is untested with them.

## First run

The first time you run either skill, it finds no settings file and asks you two questions:

1. Where to keep your notes. This is a folder, for example a `Learning` folder inside an Obsidian vault.
2. Which project repositories to use as practice material. This answer is optional.

The skill creates the notes folder and a `Next to learn.md` note, then writes your answers to the settings file. What happens next depends on the skill. `learn` continues with your request and starts with its first question about your goal. `practice` has nothing to practice until a `learn` session saves ideas, so on a first run it says that no idea is due and stops. On later runs, the skill reads the settings file and skips these questions.

## Where your notes go

The skills write the settings file at `~/.study-loop/settings.json`. A file at `./.study-loop/settings.json` in the current folder overrides it. The file holds this:

```json
{"notes_dir": "NOTES_DIR", "practice_repos": ["REPO_PATH"]}
```

Replace these placeholders:

- `NOTES_DIR`: the absolute path of your notes folder.
- `REPO_PATH`: the path of a project repository to mine for practice material. The list can be empty.

Inside `NOTES_DIR`, study-loop keeps this layout:

```text
NOTES_DIR/
  Next to learn.md
  roadmaps/ROADMAP_NAME.md
  TOPIC/
    ideas/IDEA_TITLE.md
    sessions/SESSION_NAME.md
    diagrams/NAME.svg
```

In this layout, the names mean:

- `TOPIC`: a short folder name for each topic, for example `postgres-grants`.
- `IDEA_TITLE`: the claim itself, shortened to a title. Each idea note holds one claim and links to the claims it rests on.
- `SESSION_NAME`: the date and topic of a session.
- `ROADMAP_NAME`: the goal, shortened to a file name. One road map note holds the topic table (topic, folder, status, and gaps from the probe), the resources for each topic, and a change log.

In Obsidian, turn on **Arrows** in the graph view settings to see the direction of reasoning. The skills never write into this repository. Your notes, settings, and practice material stay on your machine.

## Hands-on practice and Docker

For database topics, `practice` can use your own past mistakes as material. It searches the git history of your practice repositories for a migration that a later migration fixed, and gives you the version from before the fix. It starts a throwaway PostgreSQL container, loads the migration, and asks you to find the hole. Running the SQL then proves your answer.

Hands-on practice follows these rules:

- It creates and removes only the container named `study-loop-practice`, from the image `postgres:17.11-alpine`.
- It publishes no ports and removes the container at the end of the session.
- It never connects to your own databases. It never reads connection strings, `.env` files, or any host or URL outside the container.

If Docker is not installed, practice uses reading questions only.

**Note:** In Claude Code, a `Bash(docker:*)` permission rule lets the practice commands run without a prompt per command. In Codex, hands-on practice needs a sandbox mode that can reach the Docker socket.

## The Codex picker result

Both skills ask multiple-choice questions. They check at run time whether the host tool has a question tool, and use it if it does. Otherwise they show numbered options as text.

Codex 0.163.0 has a multiple-choice question tool named `request_user_input`. In every scripted Codex session that was tested, the agent showed numbered options in its message and did not call the tool. In Codex, reply with the number and your thinking in one message, for example: "2, because I think column grants only cover reads."

In Claude Code, you pick from the picker, then type your thinking as the next message.

## Credits

The method comes from Eero Alvar's video [Agent Harness for Learning Things](https://www.youtube.com/watch?v=nfTDljFG2g0). study-loop contains no LearnHarness code or prompts. It is a separate, clean-room implementation of the ideas the video describes.

The progress view, the final test, checks that reach back to earlier steps, the "just tell me" command, and the marking rules follow ideas from Jane Street's [socratic-tutor skill](https://github.com/janestreet/agent_skills) (MIT). The progress view's layout follows its skill map. No rule text was copied.

## Licence

MIT. See [LICENSE](LICENSE).
