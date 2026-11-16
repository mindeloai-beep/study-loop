---
max_turns: 15
timeout_seconds: 600
allowed_tools: [Read, Write, Edit, Glob, Grep, Skill]
---

/study-loop:learn Python one-liners that surprise people

The session is already under way. These turns happened before this message, so do not restart the session:

- My goal is to predict what short Python expressions return. I said I have 30 minutes.
- The probe is finished, and I accepted your plan:
  1. Floor division `//` rounds toward negative infinity.
  2. `round()` sends a number that ends in .5 to the nearest even integer.
  3. A slice that runs past the end of a sequence returns the items that exist, with no error.
- For step 1, I predicted that `-7 // 2` is `-3`. You explained the step and ended with this check question: what do `7 // 2` and `-9 // 2` return?

My answer: 3 and -4.
