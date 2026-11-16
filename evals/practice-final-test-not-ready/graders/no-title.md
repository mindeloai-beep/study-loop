---
type: regex
weight: 1
# Fails when the final message shows any taught idea's title, in full or
# shortened. The test would then pose problems on claims it had named one
# message before.
---
^(?![\s\S]*(?:Column privileges are checked|RLS leaves out rows|What does auth\.uid\(\) return))
