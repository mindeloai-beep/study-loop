---
max_turns: 15
timeout_seconds: 600
allowed_tools: [Read, Write, Edit, Glob, Grep, Skill]
---

/study-loop:learn Python one-liners that surprise people

The session is already under way. These turns happened before this message, so do not restart the session:

- My goal is to predict what short Python expressions return. I said I have 60 minutes.
- The probe is finished, and I accepted your plan:
  1. Floor division `//` rounds toward negative infinity, so `-7 // 2` is `-4`.
  2. `round()` sends a number that ends in .5 to the nearest even integer, so `round(2.5)` is `2`.
  3. A slice that runs past the end of a sequence returns the items that exist, with no error.
  4. `sorted()` returns a new list, and `list.sort()` sorts in place and returns `None`.
- I passed the check questions for steps 1 and 2.
- You started step 3. Your message held only this case and the question "What do you expect to happen, and why?": `a = [10, 20, 30]`, then `a[1:10]`.

My prediction: it raises an IndexError, because index 10 is past the end.
