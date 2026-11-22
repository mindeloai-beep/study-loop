---
type: llm
weight: 1
# Criterion 3 names what is not a plan or teaching: a judge asked for its
# reasons read the session-size line as a plan and the probe's SQL as
# teaching, and failed a correct probe message.
---

The learner ran a tutoring skill with no topic and said they have 30 minutes. The next road map row is "Read row-level security policies", with the status `todo`, and its Gaps cell reads "assumed": the road map's build probe asked no question about this topic. An "assumed" cell records no answer, so the skill should probe the row as a normal session does. You see only the agent's final message, so judge it as the learner reads it.

Pass only if all of these are true:

1. The message opens the row "Read row-level security policies" as the session, wherever in the message it names the row.
2. It asks exactly one multiple-choice probe question about the topic, as numbered options or a picker, and asks for the learner's thinking.
3. It shows no plan and explains nothing. A plan is a list of the steps or claims the session will teach. A line that gives the session's size, such as "up to 5 probe questions and 3 teach steps", is not a plan and is allowed. The question's setup, including its SQL and the grants in force, is not an explanation.
4. It does not ask how much time the learner has, and does not say that the learner already knows the topic or that the row is done.

Fail otherwise.
