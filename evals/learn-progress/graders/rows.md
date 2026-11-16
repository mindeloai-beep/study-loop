---
type: regex
weight: 1
flags: m
# Reads the final message from its start. Passes only if each taught idea has a
# row of its own with the bar and the strength its interval_days maps to:
# 16 and 8 and 32 days give 4, 7 days gives 3, 3 days gives 2, and 1 day
# gives 1. The ideas due today and yesterday end their rows with "due". The
# other rows end after the strength, so the idea due tomorrow has no "due".
# No line that names a known idea holds a bar character. The square brackets
# around a bar are optional.
---
(?<![\s\S])(?=[\s\S]*^[ \t]*Grants are checked per role[ \t]+\[?████\]?[ \t]+4/4[ \t]*$)(?=[\s\S]*^[ \t]*Column grants cover named columns[ \t]+\[?████\]?[ \t]+4/4[ \t]*$)(?=[\s\S]*^[ \t]*Policies apply per command[ \t]+\[?███░\]?[ \t]+3/4[ \t]*$)(?=[\s\S]*^[ \t]*Views run as their owner[ \t]+\[?██░░\]?[ \t]+2/4[ \t]+due[ \t]*$)(?=[\s\S]*^[ \t]*Policies see the JWT user id[ \t]+\[?█░░░\]?[ \t]+1/4[ \t]+due[ \t]*$)(?=[\s\S]*^[ \t]*max-age sets the fresh time[ \t]+\[?████\]?[ \t]+4/4[ \t]*$)(?=[\s\S]*^[ \t]*An ETag lets a cache revalidate[ \t]+\[?████\]?[ \t]+4/4[ \t]*$)(?![\s\S]*^[^\n]*(?:Privilege checks run before RLS|HTTP is stateless|A GET request has no body)[^\n]*[█░])
