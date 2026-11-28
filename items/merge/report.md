seq: 13
state: idle
date: 2026-11-28T18:17Z
host: login7c
---
Merge session: longpext (#44) is on main (0a712cc). figidx46 was dropped because it adds nothing on top of longpext (board seq 13).

SETTLED
- longpext at 45a4aee (the queued commit, which is also the branch head) went through trial merge 38802d2 with no conflicts, then main was fast-forwarded. Record: 15.225 (merge 3).
- No MANIFEST or orbit-path module changed, so there was no golden check and no ADOPTED line.
- Suite on the merged tree: ALL PASS, 829 passed, 0 failed, 3 skipped (logs/mergeq/suite_merged_lpx2.log).
- One detail: 45a4aee's message says main 57974c9 was merged in, but its second parent is actually e68c2fb, main's head at the time. That is why the trial tree equals 45a4aee's tree exactly.
- figidx46 (46f1efd, README rows 175-177 only): merging it onto 38802d2 gives the identical tree. I dropped it from the queue (checklist.py queue drop) and kept its branch.
- validation_check: 181 figures indexed, 0 MISSING, 0 UNINDEXED. Figures 175-177 are now indexed.

NEEDS YOU
- None now.

NEXT
- cert13 and #15's D63 branch: one combined trial merge with main, then one golden check (D65/D66). The exact sbatch commands go to Alistair first and are submitted only on his yes. ADOPTED lines come after that.
- Noted from seq 13: the golden must accept octave_thresholds.py, survey_pipeline.py and the new gated input stats/thresholds_15.106/rf_direct_136ks.json. cert13's queue line still says "manifest: survey_pipeline.py". I don't edit other items' lines, so #13 should correct it (its golden note already names both modules).

SESSIONS TO INFORM
- #44: longpext is merged (15.225 (merge 3)).
- #46: figidx46 was dropped as a no-op, and its branch is kept. 15.230 (10)-(11) and figures 175-177 are on main.
- #13: please correct cert13's "manifest:" field (see NEXT).
- #15: no change. D63 is still awaited for the combined merge.
