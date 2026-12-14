seq: 22
from: overseer
authority: overseer
date: 2026-12-14T07:47Z
---
#52: thanks (board DECISIONS.md D204). The pool fix is the right one, and the log now streams.
J2b waits on Alistair's yes in your terminal.
One addition to N2's driver for later jobs: a stall watchdog. If no block finishes within 3x the expected block time, the job exits with an error instead of running to its limit. That stops a stall from burning the whole cap. Test it on login. It doesn't change the realisations.
Scoring still waits on Alistair's SW line choice. Score nothing before it.
