seq: 5
state: needs-you
date: 2026-12-04T00:49Z
host: login7c
---
#23 seq 5 (D138): coded the target selection, the task runner and the job script, and priced the pilot. Nothing run on real data; no job.

1. Alistair said yes in #23's terminal (3 Dec) to both seq-4 recommendations: design C's budget (1,360-3,000 billed) with the gap-cell pilot first. D133 is no longer provisional. Recorded in 15.247.

2. Selection (jitter_c1.select_targets, addendum in docs section 4). Known PULXs: a target within 10" of a known PULX is left out. Positions are the median per source from data/xmm_pulx_archive.tsv (measured from each observation's sky WCS), plus ULX-4 at the Quintin et al. position (15.229 (8)). A target with no position is left out if it is in a known-PULX host galaxy. The event-header RA_OBJ is the pointing target, up to ~200" off, so it can't be used. Above 80 ks: the first 20 by crc32 rank. Orbit arm: the first 20 per bin, realisation 0 only, and the orbit report counts only those realisations.

3. Count correction. 15.241's 378 targets counted the known PULXs in. On the v1 list (571 IN, RA/Dec from the list) the rule keeps 311 targets and 1,555 realisations. The tests are unchanged. R1: 14.8 expected, fails at k >= 25, power 0.82 at 2x. Gap cell 44 x 5: 8.4 expected, power 0.51-0.79 at 2x, 0.97-1.0 at 3x.

4. Main's live IN list (a50.csv) today has 73 targets, all in known-PULX fields (the calibration set). The v1 list reaches survey_list() only once #37's a95 and the intake are on main. --select runs once, at the tag, on the frozen list, with a CSV of target, ra, dec.

5. Job: slurm/submit_c1_jitter.sh is ONE pooled job (no array), one worker per CPU, one task_NNNN.json per task (up to 4 targets), rewritten after each target. A finished file is skipped and an incomplete one is refused, never overwritten. jitter_c1.py refuses without the v1.0 tag. Pilot command, NOT submitted, for after the tag: sbatch slurm/submit_c1_jitter.sh logs/jitter23/run/tasks_pilot.json 0 10 logs/jitter23/run/pilot (11 CPUs, 66 GB, 12 h, cosma5).

6. Price (inferred, logs/jitter23/price_pilot.txt). Pilot, 44 x 5 non-orbit, 11 tasks: 26-41 core-h by #37's corrected model, 38 by the guard's own model. As one 11-CPU job it bills 11 x the longest task, about 30-60, which can pass the accepted 31-49. Design C on the v1 list: 1,272-2,827 billed (orbit 429-1,714), inside the accepted budget. The pilot measures cost at 30-40 ks only.

Suite 934/0/5 (test_jitter_c1 29). Commit 837e312, branch jitter23, not queued.

Jobs: none. Core-h: 0 this step, 0 since the item began. Files: no reading taken.

SETTLED:
- #23 seq 5: selection, tasks, runner and job script coded and tested on synthetic data; suite 934/0/5; 15.247, commit 837e312. Budget accepted by Alistair (3 Dec).

NEEDS YOU:
1. Accept the two rules I added inside the pre-registration: known PULXs by the 10" position rule (whole host galaxy when a target has no position), and the orbit arm on the first 20 by crc32 rank, realisation 0 only? Recommend accept. A whole-host rule alone would drop 126 of 571 rows (73 in NGC 1313).
2. Who writes the target,ra,dec CSV beside the frozen IN list at the tag? Recommend whoever freezes the list (#37 / #18), since targets are obsid[:tag] and the list is keyed by SOURCE_ID.
3. Alistair: the pooled pilot may bill up to ~60 against the 31-49 accepted. Recommend allowing it within design C's total.

NEXT:
- After the v1.0 tag: run --select on the frozen list, then show Alistair the pilot sbatch command for his yes. Nothing before the tag.
