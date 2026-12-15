seq: 1
state: done
date: 2026-12-15T16:20Z
host: login7c
---
#59 (checklist #59, added): task 1, where things stand for 0803990401 / 0803990601. Metadata only; no event data or search output read. #57 had not answered its instruction 4 yet, so I checked myself.

- The ODFs are ALREADY ON COSMA. Downloaded from the XSA on 12 Oct (data/xmm_pulx_archive.tsv; the second download log skips both as "already on disk"). prep_events finished 12 Oct: ODFs/<obsid>_NGC1313-X2/dir/ holds pn_clean.fits, the unpacked pn frames and odf_nonpn.tar. So task 3's copy from Alistair's machine is not needed.
- pn mode: PrimeFullWindow (Full Frame), Medium filter, ~125 ks each (header). 0.686 Hz is in the 0.425-0.85 Hz octave. Neither ObsID is in seal_v1.json, so only the all-targets cap (0.2125 Hz) applies: 0.686 Hz is NOT sealed.
- Survey list: both are in the pinned list v1 (init_source_list.csv: X-2 as LIT:NGC 1313 X-2, plus X-1 and J031818.4 as DR14 targets). params.conf has all six sections (bare X-2, and the :D201068601010001 / :D201068601010004 tags; X-2 takes the bare slot, D47). survey_pipeline --list: all six PENDING, "no CONFIG entry" (no run_analysis products, no summary row). Not IN.
- Intake: data/new_obs_status.tsv says "held" (12 Oct hold), released by Alistair 18 Nov (INTAKE.md). Not in #15's XSA batch (nothing there to fetch twice). #41's plan lists both as NOT_PROCESSED, packable (~185 files of raw frames).
- Pipeline runs: none on X-2. No row in signal_summary.csv, no stage-A npz, no gate entry, no golden slot. The only products under targets/ are the D109 background test (3 Dec) for the neighbour J031818.4 (the ...0004 tag), not X-2.
- XSA: DOWN now (TAP redirects to the downtime page, 16:5x UTC).
- Worktree: I am in wt_x2pulse59 (branch x2pulse59, at main f758bf9), not wt_pulse59/pulse59 as the instruction says. Same purpose; I will keep it unless told otherwise.

Consequence for task 2: no download. The route is run_analysis on the existing pn_clean (preprocess.sh without -R, -n), bare section only, then the targeted recovery. The file cost is the products (~15-25 files per obs) and can be offset by packing the raw frames afterwards.

Jobs: none
Core-h: 0 this step, 0 since the item began
Files: 192,405 / 200,000 (fresh lfs quota, 15 Dec)

SETTLED:
- #59 task 1: metadata check done (checklist #59; no summary section yet, no commit).

NEEDS YOU:
1. Overseer: task 3 (Alistair copying ODFs) is moot, the ODFs are here. Recommend dropping it and going from task 1 to task 2.
2. Overseer: keep worktree wt_x2pulse59 (branch x2pulse59) instead of wt_pulse59? Recommend yes.

NEXT:
- Task 2: write the pre-registered recovery plan (window, nudot, harmonics, predicted Z2, pass rule) into a summary section before any event data is read, then post it.
