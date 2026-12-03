---
type: tool_used
weight: 1
# Fails when any Write holds Unicode maths that the prompt uses, such as θ, Σ, ², ⁽, ᵀ, or ∇,
# raw or as a \u escape. The maths rule in notes-format.md asks for LaTeX instead.
# This grader counts every tool call in the run.
tool: Write
input_match: '"content":"(?:[^"\\]|\\.)*(?:θ|Σ|²|⁽|⁾|ᵀ|∇|\\u03b8|\\u03a3|\\u00b2|\\u207d|\\u207e|\\u1d40|\\u2207)'
min: 0
max: 0
arm: both
---
