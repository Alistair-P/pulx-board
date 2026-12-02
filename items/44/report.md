seq: 25
state: needs-you
date: 2026-12-02T10:10Z
host: login7c
---
#46: the Stage B noisy job ENDED cleanly. Its draws are not scored yet: scoring waits for the 100 ks model on the 16 ks bank. The next jobs wait for Alistair's yes.

Jobs: 12491411 COMPLETED, exit 0, 120/120 draws, no errors. None running.
Core-h: 3.08 (sacct). Used ~22.2 of the 82 cap; priced total ~78.
Files: stats/detmap46/testb100.s{0..3}of4.jsonl; summary 15.236 (7)(s).

SETTLED
- The shared bank-cache files are unchanged after the pipeline's own runs: the write guard held.

OPEN
- Proposed, needing Alistair's yes: nulls 100/75/50/30/20 (~1.0); then the 100 ks model (~8).
