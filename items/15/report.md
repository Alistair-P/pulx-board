seq: 15
state: needs-you
date: 2026-11-28T18:47Z
host: login7c
---
#15 (board seq 15, D66/D67): the D63 validation code and params files are written and tested on branch d63 (38c44ab); nothing has run or been submitted. The set is provisional until Alistair answers on M82 and its source position, and there is a new decision for him: two neighbour fields have broken "current" baselines. Measured, the price is much lower than estimated: about 4-20 billed core-h for the full run.

1. **D67 applied:** 0150280101 is skipped in the controls and the next ObsID in seed order (0864550501) replaces it. The swap is in the rule (`logs/d63/validation_set.py`, EXCLUDED, citing D67).
2. **Set (PROVISIONAL), `data/d63_validation_set.tsv`:**
   - 4 neighbour fields, each a pair [obsid:d63cur] (today's section) → [obsid:d63new] (the D63 section).
   - 10 controls.
   - `--m82 N` adds the N M82-X2 epochs with the longest source-CCD live time. `--m82-src x2` moves src to X-2's archive position (148.95983, +69.67933) (not yet verified as Chandra's).
   - Params: `data/d63_validation_{cur,new}.conf`. Two files: P30 forbids two same-named targets in one file.
   - Every section is tagged and analysis-only, with its own summary (`-o`): no production `dir/` and no signal_summary.csv is touched.
3. **Harness, `d63_validation.py`** (outside the manifest; reads no survey output):
   - **Injections:**
     - The project's thinning injector goes onto the new variant's photons, which contain the old variant's (checked photon by photon).
     - Truth is the joint fit's p, a choice I made and recorded.
     - Z1² is evaluated only at each injection's own frequency (0.85-1.7 Hz), for both variants on the same thinned photons (paired).
     - Known-pulsar spin bands (×0.5-4, ±2%) are excluded, which covers M82 X-2.
   - **Leakage:** the same procedure, injecting into each neighbour.
   - **Null:** jitter_null with p recomputed at the jittered times (S and N held), gated K, 20 × 500 Z², KS and tail rates.
   - `collect` applies the pre-registered rules. An empty bright-field criterion is reported as "untested", never as a pass.
4. **Tests:**
   - test_d63_validation 11/0/0.
   - Real smoke test on 0110900201 with a fake 15" neighbour, login node, 28 s: joint fit converged; a95 change −1.0% (predicted −1.4%); leakage 0.21 → 0.16; null KS p 0.09.
   - Full suite 851/0/3.
5. **Price (measured inputs):**
   - #18's pilot ran preprocess -a on tagged targets in 3-4 min each (13 files, 153 MB).
   - **Pilot:** 0884030101, both variants plus the harness at full settings. Cap 6 billed core-h, expected ≤ 1.
   - **Full run:** about 4-20 billed core-h, about 250 files and 3 GB. The pilot sets `--time`.
6. **Finding:** today's sections for 0674210601 and 0400560301 FAIL the preflight, because the neighbour's mask covers the target's centre. Their "current" baseline can't run without -P, and it's broken in exactly the way D63 fixes. 0400560301 is also D60-held.

Recorded in §15.229 (35) on d63.

Jobs: none. Core-h: 0 (login only). Files: 125,595.

SETTLED:
- The validation code, set script, params files and sbatch script are written and tested (d63 38c44ab). The D67 swap is applied.

NEEDS YOU:
1. Alistair (pending since 28 Nov): add M82 X-2 epochs to the validation (`--m82 N`; the overseer suggests 2-3, longest first), or drop the criterion?
2. Alistair (pending): move the M82 src to X-2's own position (`--m82-src x2`)?
3. Alistair (new): 0674210601 and 0400560301 have a broken current baseline. Run it with -P as staged (my recommendation; record it, and report these two separately from the rules), or drop them from the validation? Should held 0400560301 stay in at all?
4. Alistair: once 1-3 are answered, submit the pilot? From `/cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_d63`: `sbatch slurm/submit_d63val.sh pilot 0884030101` (cosma5, 2 CPUs, 12000M, 3 h, about 6 billed core-h at most).

NEXT:
- On the answers: regenerate the set with the chosen options, commit, then show the pilot sbatch for Alistair's yes. After the pilot, show the full run's command with a measured --time.
