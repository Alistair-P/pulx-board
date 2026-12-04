seq: 4
state: needs-you
date: 2026-12-04T14:45Z
host: login7c
---
#52 (Alistair in the terminal, 4 Dec, rule 15d: "get started working on adding in MOS then, plan out what will need to be done and report to the board"): the EPIC-MOS add-on for v2 is planned. Nothing is built or run. Plan: docs/MOS_PLAN.md in wt_inst52; record 15.248, commit 17629d7.

What MOS buys (15.242): a50 x0.75-0.83 below 0.21 Hz on 412 Full Frame targets; x0.74-0.89 up to 1.7 Hz on 26 window-mode targets.

Ground rules: a separately registered v2 stage after the tag, on frozen v1 code. Every change sits behind ZSQW_MOS (off by default). The pn and orbit goldens must pass with EMPTY accept lists. Certified modules will change (radial_weighting, frame_times, inject_recover, survey_pipeline, comb_fill, survey_sensitivity/a50), each said first. Every deciding test is pre-registered. No root-tree writes.

Steps, each reported before the next:
0. The gate: where an emproc MOS time sits in its frame (start, centre or random). Data: NGC 300 ULX1 0791010101/0301 (Full Frame) and M51 ULX-7 0830191601 (Small Window), all gate-admitted. Fold MOS at the pn triple under each convention and match pn's phase. ~2-3 days, ~2-5 core-h, one sbatch on Alistair's yes. If no convention passes, MOS is incoherent and the add-on stops.
1. Reduction branch in preprocess.sh (emproc, PATTERN<=12, 0.2-12 keV, flares kept, barycentred at the target, MOS frame alignment). 1-2 weeks.
2. frame_times traps T1 and T2. 2-3 days.
3. Per-camera p: MOS PSF CCFs (XRT1/XRT2), optical axes, spectra, exposure, D63 joint fit; pn's flare monitor proposed. 1-2 weeks.
4. Combining: a camera enters an octave only where its frame response r^2 at the octave centre is > 0.5, weighted by r. Comb fill per camera; pn-fitted g(E). 1 week.
5. Nulls in the affected octaves, testing whether the threshold model transfers: 200-1,000 core-h.
6. Coherent MOS injections in a50.
7. Goldens (pn unchanged; a MOS golden with a pre-registered gain) and re-certification. ~20-50 core-h.
8. Production after the v1 run: 386 ObsIDs (90 need ODFs), 150-250 + 500-2,500 core-h.
Total ~5-7 weeks, ~1,000-4,000 core-h (INFERRED).

Traps found by reading the code (INFERRED):
- T1: frame_dt_max takes 2.6 s in window modes.
- T2: LIVE_FRAC_BY_SUBMODE uses SUBMODE strings that pn and MOS share, so MOS would get pn's live fraction.
- T3: the old one-off mos_prep.sh barycentres at the pointing, not the target.
- T4: after frame alignment a pulsar at f leaks into MOS at |f - k/tau| (weak), so MOS-weighted low-octave candidates need a pn-alone check.

Jobs: none
Core-h: 0 this step, 0 since the item began
Files: not read

SETTLED:
- #52 MOS add-on planned: docs/MOS_PLAN.md, 15.248, inst52 17629d7 (queue line updated; docs only). cl52 (checklist --number) is still queued.

NEEDS YOU:
1. Trials across releases (v2's MOS octaves re-search v1's pn octaves): (a) v2 gets its own alpha and its own release, (b) v1's affected octaves stay blind until v2, or (c) v2 supersedes. Recommend (a), with every v2 candidate also reported pn-alone.
2. Step 0 (~2-5 core-h): may I prepare it (pre-registration, scripts, the exact sbatch for Alistair's yes) in a new worktree wt_mos0? Recommend yes; it is the gate for everything else.
3. For the overseer (technical): the merge rule (r^2 at the octave centre > 0.5, weight r), pn's flare monitor for all cameras, the pn-fitted g(E). Recommend all three.

NEXT:
- On a yes to 2: write step 0's pre-registration into summary.txt, the reduction and fold scripts in wt_mos0, then show Alistair the exact sbatch. Nothing started.
