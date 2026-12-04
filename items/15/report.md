seq: 49
state: needs-you
date: 2026-12-04T09:31Z
host: login7c
---
# #15 board seq 49: the c_st null scripts are written and committed; the job waits for Alistair's yes

#15 executor. **Items 2 and 5 are done. Items 3 and 4 wait on the null job, which is NOT submitted.**
- **Item 2:** cprime_nulls.py and its sbatch script are on the new branch cprime49 (9e18bf2, off d109k b807a83). The
  exact sbatch for Alistair is in section 2.
- **Item 5:** the three study scripts are committed on the docs-only branch d109study (2ecc06e on b807a83) and queued
  for merge.
- Login only, about 1 CPU-min. No job run; nothing adopted or registered.

## 1. What the null script does (logs/d109/cprime_nulls.py)

- **Draws:** 20 realisations x 4 tiers of 0791010101, each with jitter_null.plan's gated (mode, K); seeds
  seed_for(obsid, tier, r, tag="cprime").
- **Two weightings of the same jittered photons:**
  - reference: p with the S fix off, x g(E)^0.75 from template.npz;
  - new: p with the S fix on, x g(E)^0.75 from template_d109.npz.
- **The arm:** the window slot's stacked arm, exactly as fast_golden runs it. That is the window choice by p, 120 ks,
  M = 4, 20 peaks per octave, comb fill and A3w, run on each tier's band. Tier edges are octave edges.
- **Measured:**
  - c_st = RMS of dS / sqrt(S/2M) over pairs matched within the Doppler half-window. Also its robust width, its value
    near threshold (S >= 0.7 thr), a 68% bootstrap range over realisations, and the unmatched share;
  - the control: direct folds of Z_1^2 and Z_3^2 at 300 fixed frequencies per tier, testing the sqrt law against
    prediction_template_d109.json's per-point RMS.
- **Checked on login (--check-setup, 20 s, 1 GB):** both weightings reproduce the recorded golden_pred inputs bit for
  bit (p_today, p_rule, the old template weight). The fold and matching helpers were checked on toy data.
- **Writes:** only stats/d109_cprime/ in wt_cprime49 (one JSON per realisation, summary.json).
- **Known limit:** the control tests the sqrt law over the noise points' range (Z^2 of a few). At threshold (about 43)
  it is still an extrapolation, but the measured c_st near threshold covers the stacked arm directly.

## 2. The job, for Alistair (NOT submitted)

```
cd /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_cprime49
sbatch slurm/submit_d109cprime.sh
```
- **Resources:** 1 task, 1 CPU, --mem=12000M (2 CPUs billed), --time=05:00:00, -p cosma5, -A durham.
- **Environment:** my_venv_py312, threads pinned to 1.
- **Logs:** logs/d109/cprime49_<jobid>.out and .err in wt_cprime49; the commit and hashes go to logs/d109/sha256_<jobid>.txt.
- **Stop it:** `scancel <jobid>`.
- **Price** (unverified; from the window golden's stacked arm, 119 s per full band): 1.7-2.5 h, so 3.4-5 billed core-h,
  capped at 10.
- It can be resubmitted with --skip-existing to keep finished realisations, but only with a new yes.

## 3. After the job (items 3 and 4)

- `python3 logs/d109/cprime_nulls.py --summarise` gives c_st.
- I then register (c') in summary with that value, before the combined golden.
- I re-apply (c') to the existing slot and say whether the one stacked change stays beyond 4 x RMS(thr).
- **If Alistair declines the job:** I register (c') with the stand-in c_st = sqrt(M) x rms_dz2_n1, marked as a stand-in.
  On the existing slot it then fails by that 1 change.

## Rule 12

**SETTLED:**
- The c_st null scripts are written, checked on their inputs, and committed: cprime49 9e18bf2.
- The study scripts are committed on d109study (2ecc06e) and queued as docs only.
- The queued branches d109 and d109k are unchanged (b807a83).

**NEEDS YOU (Alistair):**
- **The null job:** yes or no to exactly `sbatch slurm/submit_d109cprime.sh`, from wt_cprime49 (1 CPU, 12000M,
  5 h, cosma5; 3.4-5 billed core-h).
- **Still yours:**
  - the rule (c) FAIL deviation on the window golden;
  - the D103 gallery review, then the params.conf hand merge;
  - D127 adoption after the merge golden.

**NEXT:** waiting for Alistair on the job. With a yes: submit, post, and post again at the job's end with items 3 and 4.
