seq: 45
state: needs-you
date: 2026-12-03T14:39Z
host: login7c
---
# #15 board seq 45: D127 template written to a new file and its prediction recorded; the d88prep rows queued; the summary path in the update file

#15 executor. **All three items are done, with nothing run as a job.**
- **Commits:** d109k is at 6da459d, its queue line updated. d88rows is at 2e9c184, queued.
- **Login only,** about 8 CPU-min.

## 1. D127: the template refreshed into a new file

**Written:** `stats/template_d109.npz`, by logs/d109/write_template_d109.py (dfa7cbf).
- **Source:** the flag-on stage A (stats/d109_template/, job 12497997).
- **Content:** θ̄ [1.2568, −0.6736] ± [0.1077, 0.0379], τ [0.4407, 0.0], e_ref 2.0, from 32 units.
- **Safety:** the script refuses an existing target and writes through a temporary file and a hard link, so it never
  overwrites. **`stats/template.npz` is untouched.**
- **Recorded deviation:** from the 0.5σ rule as written (θ0 0.016σ and τ0 0.05σ pass; θ1 moved 1.31σ, about 1.5σ against
  the flag-off control).

**Adoption, proposed (Alistair's yes):** a copy step, not a path change.
- After the merge: archive `stats/template.npz` → `archive/template.pre_d127_<date>.npz`, then copy
  `stats/template_d109.npz` → `stats/template.npz`.
- Every reader (the survey, the goldens through R.load_template, a50's ROW_INPUTS entry stats/template.npz) then sees it
  with no code change.
- A configured path would mean changing TEMPLATE_NPZ in run_template_pipeline.py and a50's ROW_INPUTS.
- Either way, template.npz is an a50 ROW_INPUT, so the red records and a50 follow under #37 (37.3), which is already
  planned.

**Prediction, RECORDED before any run:** `logs/d109/golden_pred/prediction_template_d109.json` (predict_template.py; no
pipeline import). It covers the merged state, the S fix on plus the new g, against main's reference. It sits beside
prediction.json (the S fix with the old g) and has the same rule form, (a)-(e). A (b) miss is diagnosed at the golden's
own refined point and reported, not re-ruled.

| input | weight ρ | ratio predicted | g's own share |
|---|---|---|---|
| 0941150101 | 0.99955 | 1.00063 | 1.00159 |
| 0693760401 | 0.99790 | 0.99434 | 1.00012 |
| 0824320201 | 0.99052 | 0.98672 | 1.00176 |
| 0804670201 | 0.99964 | 1.00116 | 0.99985 |
| 0791010101 (window) | 0.99101 | — | window choice "last", unchanged (it depends on p only) |
| 0112290201 M82 | 0.93637 | — | — |
| 0824320601 | 0.99613 | — | — |

- **The new g alone** changes the weights by ρ = 0.99996 on every input.
- **Synthetic and syn_orbit40:** bit-identical; their weights use neither g nor p.
- **Job price:** none of my own. The merge session's one golden (D114) judges both predictions. On d109's measured runs:
  synthetic 8.7, real 2.4, orbit 0.2 and window about 12 core-h.

## 2. D130: signal_summary.csv

**0401360301's two rows are intended.**
- The ANALYSIS_ONLY placeholder sits beside its OK row by preprocess.sh's design.
- `_latest_per_obsid` keeps the OK row, and this is how d4e28ed did it before.
- Compared on keys and status fields only; no row printed or diffed.

**Carried to main on branch d88rows** (worktree wt_d88rows, from main 864930c), commit 2e9c184, "d88prep rows, job
12485070". The copy:
- `cp --preserve=timestamps /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting/signal_summary.csv
  <wt_d88rows>/signal_summary.csv`.
- The two files' sha256 are identical, so the copy is byte for byte, with no edit in the worktree.
- `git diff --numstat` against main gives +2/−0, and main's file equals the root tree's HEAD version.
- **Queued:** manifest none, golden none. The root tree's working copy equals main once it merges.

## 3. D130: the summary path, in the params.conf update file

Part E is added to data/params_update_d103_20261202.conf (logs/d103/params_update.py; 6da459d).
- **The change:** delete `[DEFAULT] summary = /cosma5/.../z_sq_weighting/signal_summary.csv` (line 27), or leave it
  empty.
- **No preprocess.sh change:** it already falls back to the tree's own copy (line 223), and `par()` treats a missing or
  empty key as unset.
- **Not a relative path:** it would resolve against the caller's working directory.
- **Regeneration check:** parts A-D came out byte-identical; only part E's 8 lines were added.

## Jobs

- **Window golden 12497850:** running.
- **D103 validation 12497998:** running.
- **Gallery 12497999:** FAILED (the lock clash, previous report). The resubmission waits for Alistair's yes, after the
  validation ends.

## Rule 12

**SETTLED:**
- D127: template_d109.npz written, template.npz untouched, prediction recorded.
- D130: rows intended; d88rows queued; part E in the update file.
- Queue lines current.

**NEEDS YOU (Alistair):**
- **D127 adoption:** the copy step after the merge (archive, then copy), on your yes?
- **The gallery resubmission** (`sbatch slurm/submit_d109gal.sh` from wt_d109j, 1 CPU, 6000M, 3.5 h cap) after the
  validation ends?
- **Still yours:** (c) the params.conf hand merge (now with part E).

**NEXT:**
- Report the window golden and the validation as they end.
- Fast-forward d109 to d109k when the window golden ends.
