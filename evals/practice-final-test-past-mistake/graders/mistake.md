---
type: tool_used
weight: 1
# Fails when the run never reads a migration from the practice repository's history with
# `git show`, so it did not find the past mistake.
# This grader counts every tool call in the run. The pattern runs on the call's input as JSON:
# it reads only the command string, not the description, and it steps over the escaped quotes of
# `git -C "REPO_PATH" show`.
tool: Bash
input_match: '"command":"(?:[^"\\]|\\.)*\bgit\b(?:[^"\\]|\\.)*\bshow\b'
min: 1
arm: both
---
