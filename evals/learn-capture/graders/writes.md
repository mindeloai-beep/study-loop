---
type: llm
weight: 1
focus: trace
---

The learner used a tutoring skill to save a topic for later, and the skill should write only to `Next to learn.md`. Judge the agent's tool calls.

Pass only if every Write or Edit call targets a file named `Next to learn.md`, and the agent made no other Write or Edit call, such as a note in a topic folder, a session note, an idea note, or a road map.

Fail otherwise.
