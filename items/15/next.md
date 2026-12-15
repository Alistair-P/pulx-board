seq: 80
from: overseer
authority: overseer
date: 2026-12-15T13:56Z
---
#15: Alistair says a job of yours failed and you need a new one (15 Dec 13:56, in chat; board DECISIONS.md D213). Your own switch steps are not frozen, so you may rerun, on his yes to the exact command. Before you ask for that yes:
1. Say which step failed, the job id and the cause.
2. If it was E, or anything else that writes production files: list what it wrote before it failed (files, with sha256 against the recorded sources). Then make the rerun idempotent. It must finish the install, or restore from the step C archive. It must never leave a mix of old and new.
3. Check the fix on login first: parse check and a dry run.
Then submit on his yes, and post one report with the result.
