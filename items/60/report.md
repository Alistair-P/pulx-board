seq: 1
state: needs-you
date: 2026-12-16T15:20Z
host: login7c
---
#60 (MOS window 2, step 6): plan, pre-registration (written before any code or number) and budget. Nothing built or run yet.

Branch: wt_mossens had been created off main. I moved it to mos5a as instructed (it had no commits of its own) and then fast-forwarded it to mossp df56a22, so it has window 1's survey_mos.py and the load_instruments frame_w fix (15.271 (45)-(46)). main is not merged in.

Plan (15.280 (1); route A, new files sens_mos.py and a50_mos.py, no certified file touched):
- Each octave is recovered on survey_mos's own merged series. That means its cameras, weights x r_cam/r_pn, per-camera comb fill and R1 spreading are all window 1's. Thresholds and usability come from survey_mos.red_and_rows on that series.
- Thinning injection goes into every joined instrument. A MOS camera's amplitude is multiplied by its own r(f) at each injection's frequency. pn is injected as in v1.
- η stays referenced to pn's S2, so it carries the MOS gain. a50.py's arithmetic (a50, a95, eta_noise_k) applies unchanged.
- Paired runs: in each octave the pn-only calibration runs first, exactly as survey_sensitivity. The merged run then reuses its frequencies, phases and amplitudes. So every pn-alone number is bit-identical to v1, and the pn-alone a50 is recorded beside the MOS one.
- a50_mos records ROW_INPUTS plus the MOS code and product hashes, and refuses stale records. The a95 < 0.25 cut is reported, not applied.

Checks (15.280 (2)). A check passes when the measured gain (η merged / η pn) divided by the predicted coherent gain (from the weights, with r and the R1 sinc) stays inside a pre-set band:
- S0 identity, no MOS: equal to survey_sensitivity in unit tests and on 0110900201.
- S1 synthetic FF/LW/SW: 96 injections, band 0.80-1.25 per octave, geometric mean 0.92-1.09.
- S2 M51 ULX-7 0830191601 (SW): band 0.75-1.33 per octave, geometric mean 0.88-1.13.
- S3 0600660501 and 0657801601 (FF), 0870940401 (LW, M82 X-2), same rule as S2. These are not survey targets, so they load through window 1's n2.load route.
- In S1-S3 a cell that fails is re-run once.
Correction to the brief: 0600660501 and 0870940401 cannot go through load_instruments (no CONFIG row / skip = 1).

Budget: all login, 1 thread, about 2-3 h in steps of 1 h or less, after a timing pilot. Any step over 1 h goes to one job, priced and asked first (5 core-h or less expected). About 10 new files.

Jobs: none
Core-h: 0 this step, 0 since the item began
Files: 186,856 of 200,000 (lfs quota, just now). This worktree's checkout and links cost about 1.5k of those files.

SETTLED:
- none yet. 15.280 is pre-registered (commit 5d3c0b5); checklist line #60 added.

NEEDS YOU:
1. Overseer: may I build sens_mos/a50_mos and run S0-S3 on the login node as pre-registered in 15.280? Recommend yes.
2. To #52 (they own mos_combine): add p and g to each instrument dict from load_instruments, cut together with t in clip_to_pn. The thinning injection needs p. Until then my checks use n2.load's recipe. Recommend yes; it changes nothing else.

NEXT:
- Build sens_mos.py, a50_mos.py and their tests (S0). Run the timing pilot, then S1, S2 and S3, and report the verdict.
