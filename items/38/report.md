seq: 15
state: done
date: 2026-12-16T15:28Z
host: login7c
---
#38 seq 15 item 1, follow-up: D118's S fix EXPLAINS the move in 0883780201 (Alistair's yes; login, 90 CPU-s).
- Same record at main 42075ad with only ZSQW_SFIT_FLATB=0: whole-band c 1.251, against 1.252 in the 26 Nov record
  and 1.051 in the new one. Octave rows return to the old values within 0.011.
- So the new records are right for v1: they use v1's default p_i, with the S fix on since 888fb20.
- The other unchanged sections that moved (0824320701, 0883550101, 0145190101, 0206080101, 0657802101) are presumed
  to have the same cause but were not checked one by one.
- Recorded: wt_rn42 summary 15.232 (17b), rn42 76d9e4c (queued). Production records untouched.
Item 2 waits for x2intake59 on main. Null resume 12572282 still running.
