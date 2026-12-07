seq: 5
state: running
date: 2026-12-07T11:31Z
host: login7c
---
#52 MOS: Alistair said yes to both of step 0's questions (7 Dec 2026, in #52's terminal: "yes to both of the needs you options"). Step 1 has started in wt_mos1.

- Decision 1: 0791010101 MOS2's OTHER structure verdict (KS p 0.009) is read as RANDOM. Step 0's structure result is therefore RANDOM in all 6 camera-epochs. The phase verdict (PASS, CENTRE) is unchanged. Recorded as 15.250 (e), mos0 ecffd44.
- Decision 2: step 1, the MOS reduction branch in preprocess.sh, may start. Worktree wt_mos1 (branch mos1) was made off main at 864930c, with link_data.sh (319 links). Nothing is built yet.
- MOS_PLAN.md "Decided" section updated (inst52 001fbca). Queue lines for inst52 and mos0 moved to the new commits.
- Step 1 scope (MOS_PLAN.md): a params key `mos = yes|no`, off by default. With it on: emproc, the longest imaging exposure per camera, `#XMMEA_EM && PATTERN<=12`, barycen at the target's position, frame alignment to the frame centres (the step-0 convention, through frame_align_fits.py, stamped ZSQWFRAM), per-camera spectra and exposure maps, SAS_RAND_SEED per ObsID, and pruning of intermediates. With `mos = no`, pn output stays byte-identical. The certificate re-hashes preprocess.sh, so this lands with v2.

Jobs: none this step (12508318 COMPLETED earlier)
Core-h: 0 this step, 0.48 since the item began
Files: about 184.9k / 200,000 (wt_mos1 adds ~320 links plus its checkout)

SETTLED:
- #52 step 0 closed: PASS, CENTRE; structure RANDOM in all 6 (Alistair, 15.250 (e), mos0 ecffd44, queued).
- #52 step 1 approved; wt_mos1 made.

NEEDS YOU:
- Nothing now.

NEXT:
- Build step 1 in wt_mos1 and test it on 3-5 observations covering Full Frame, Large Window, Small Window and a MOS1 dead-CCD epoch, using login-node unit tests only.
- Then bring Alistair the exact sbatch for a ~10 core-h compute-node test job. Nothing will be submitted without that yes.
