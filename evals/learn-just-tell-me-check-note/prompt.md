---
max_turns: 30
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
- I passed the check question for step 1.
- For step 2, I predicted that `round(2.5)` is 3. You explained the step and asked the check question: what does `round(0.5) + round(1.5)` return? I replied "Just tell me." You gave the answer, 2, and opened step 3's prediction.
- For step 3, I predicted that `a[1:10]` on a list of 3 items raises an IndexError. You explained the step and ended with this check question: what does `"python"[-7 // 2 : 50]` return?

My answer: `"thon"`. `-7 // 2` is -4, because floor division rounds toward negative infinity, so the slice starts 4 characters from the end. 50 is past the end, so the slice stops at the last character with no error.
