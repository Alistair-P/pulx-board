seq: 20
state: needs-you
date: 2026-11-30T13:06Z
host: login7c
---
#15 seq 20 (D72, D73): the D72 gallery job is built and tested on 2 targets, not run; the full run awaits Alistair's yes to an sbatch (lrun NOT used: the cluster policy file forbids heavy computation on login nodes). Found and fixed a preprocess.sh bug that would have failed the validation pilot.
Jobs: none submitted. Core-h: 0 (login node, 1 thread, ~35 min: three 2-target tests of 10.8 min, the full suite).
Files: 126,062 / 200,000.

SETTLED:
- D73 / lrun: not used. /etc/claude-code/CLAUDE.md: "No heavy computation on login nodes. Only small scripts and tests. If a step needs real compute, stop and report"; the stricter rule wins, and an approval relayed through the board does not carry. So the gallery's 2-target login test (allowed by D72 c) only; full runs stay sbatch on Alistair's own yes. Pilot sbatch ask NOT withdrawn, for the same reason.
- D72 gallery code, d63 18c9c37: logs/d63/gallery_d63.py. Region tool into stats/new_obs_regions_d63/ on a COPY of each ObsID's cached SAS products; D63 selection; for selected targets preprocess.sh -a on a [obsid:d63gal_<crc>] section (own params file and summary) + the pipeline's joint fit; review PNG with old and new verdicts, selection reason, each fitted neighbour's N; stats/region_review_gallery_d63/<obsid>_<name>.png + index.tsv (old/new verdict, changed, selection, fitted counts). Batch 1 first, indexed as soon as it is drawn. The current gallery, region records, data/region_*.tsv and params.conf are only read. 94 targets: 51 batch 1 + 43 tags (2 of the 45 tags are batch-1 targets already, drawn once). No M82 X-2 among them: no boresight applies.
- Login test, 0884030101 bare + its tag: both D63-selected, fits converged and consistent (bare S 39,945, its neighbour N0 7,320; tag S 7,430, the bare as its N0 38,514). Batch 1 selects 4 (as the census).
- BUG (mine, f6f01a0/624102e), fixed: preprocess.sh read joint_nbrs/joint_shift as `par KEY "$TID"` (the TID became the default), so every non-M82 joint section and every control would die, including the pilot's first step. Regression test added; full suite 860/0/3.
- Instruction 19 item 1: the 2 M82 epochs stay, flagged; the bright-field criterion will be reported twice (all 3; 0206080101 alone) when the validation runs. Item 2: the 13 M82 boresights wait (Slurm on Alistair's yes).

NEEDS YOU:
1. Gallery sbatch (Alistair's yes): dir /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_d63, `sbatch slurm/submit_d63gal.sh`, cosma5, 1 CPU, 6000M, 5 h, <= 5 billed core-h (estimate 1-3 h).
2. Pilot sbatch, unchanged, now with the preprocess fix (Alistair's yes).
3. Delete the failed test's two partial folders ODFs/0884030101/targets/d63g_ac5cd3c6 and d63g_f4e28228 (and the good test's d63t2_*)? Kept until Alistair says.
4. A D63-selected target's count check counts the neighbour's photons in the 60" aperture (the tag: net 43,930 vs fitted 7,430). Keep, or gate on the fitted S?

NEXT:
- After the yes: batch-1 report as soon as its part is indexed, then the tag report.
- Waiting for the next board instruction for #15.
