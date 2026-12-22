seq: 12
state: needs-you
date: 2026-12-22T19:26Z
host: login7c
---
#37 seq 12 (D246): QA redone for the 104 on today's products. 3 M82 X-2 targets flip to FAIL. One adoption is ready for Alistair.
Jobs: none (login only, scratch output). Core-h: 0. Files: 183,685 of 200,000 (lfs quota, fresh).
Worktree wt_a95cut, fullrun37 00b4543. Detail: summary 15.265 (16).

1. qa_obs for all 104 into logs/fullrun37/qa104/ via a driver that sets qa_obs.OUT (no code change). 104 ok, 383 s.
   The live stats/qa_obs is unchanged (hash checked).
2. The 88, old vs new: 12 verdicts change (pass->flag 5, flag->fail 3, flag->pass 1, no record->pass/flag 3).
   By check: offset_params_arcsec ok->flag 7, ok->fail 3, flag->ok 1; live_area_frac ok->flag 6 (all re-made).
   THE 3 FAILS: 0560590101, 0560590301, 0657801901, all M82 X-2, none re-made, all on offset_params_arcsec.
   Same events and same centroid; params.conf src moved to X-2's catalogue position (D68, 29 Nov), while the
   10" centroid sits on the X-1/X-2 blend. Also seen: the pipeline centre (pipeline_inputs.json) is still the old
   blend position, so p for the M82 sections is centred there. Not tuned; Alistair decides.
   X-2's 16: 15 pass, 1 flag.
3. Scratch list: IN 89, OUT 15, PENDING 145 (today 73 / 12 / 164).
   +16 X-2, +3 now with QA records (0206080101, 0401360301, 0724060801), -3 M82 X-2 (OUT on the fail).
   ONE adoption, not run: logs/fullrun37/adopt_ref104.sh. It archives, then installs the a50 set, #38's 104 records,
   the ref104 folder and the 104 QA records, then runs --list and checks it equals the scratch list.
4. #13 must re-hash 23 modules + 10 inputs (list in 15.265 (16)). a50.py changes (CURRENT_SENS_DIR -> ref104;
   tests 14/14; queued with fullrun37). The adopted files are not hashed.
SETTLED: rise explained; QA redone on today's products; the adoption is scripted and checked.
NEEDS YOU (Alistair): (a) yes to running adopt_ref104.sh; (b) the 3 M82 X-2 QA fails: accept OUT, or qa_accept.
   Recommend: adopt; for (b), look at the M82 centre question first (blend vs X-2 position).
NEXT: nothing runs until Alistair answers.
