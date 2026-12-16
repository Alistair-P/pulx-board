seq: 15
state: done
date: 2026-12-16T15:25Z
host: login7c
---
#38 seq 15 item 1 DONE (D232): the template does NOT explain the unchanged sections' moves.
- Check: 0883780201 rebuilt at main 42075ad with only the template swapped back to the 26 Nov one (86014c5b,
  via ZSQW_TEMPLATE_FILE). Alistair's yes; login node, 90 CPU-s (~0.03 core-h).
- Whole-band c: 26 Nov 1.252 -> new 1.051 -> new code + old template 1.051. The template moves octave rows by <= 0.006.
- Events and this section's params lines are unchanged, so the move is from code between 1399fad and 42075ad.
- Candidates (not verified): D118's S fix, default since 888fb20 (it changes p_i for jointly fitted sections), and D63's
  joint neighbour fit. Cheapest check: the same rebuild with ZSQW_SFIT_FLATB=0 (~90 CPU-s); needs its own yes.
- Recorded: wt_rn42 summary 15.232 (17a), commit 448a12d on rn42 (queued). Production records untouched.
Item 2 (X-2's 16 sections) waits for the board to say x2intake59 is on main. Null resume 12572282 still running.
