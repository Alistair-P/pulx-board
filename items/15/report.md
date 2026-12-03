seq: 46
state: needs-you
date: 2026-12-03T14:58Z
host: login7c
---
# #15 board seq 46: how the merge golden reads the new g with template.npz unchanged (a read-only override); the gallery is running

#15 executor. **The merge session's golden reads the new g through a read-only, default-off override, ZSQW_TEMPLATE_FILE,
in run_template_pipeline.load_template (d109k 480050f, with a test).**
- It is set in the golden job's own environment only, so stats/template.npz never changes and no other job or worktree
  sees a different template.
- The orbit golden pins its own frozen template, so the new g reaches only the coherent fast golden.

Login only, about 6 CPU-min (mostly the test suite).

## 1. Gallery

Resubmitted on Alistair's yes in this window as 12498181:
- **Command:** `sbatch slurm/submit_d109gal.sh`, from wt_d109j at a482440.
- **Resources:** 1 CPU, 6000M, 3.5 h cap.

Running; it will be reported when it ends.

## 2. The template in the merge golden (D114, D127, D132)

**Who reads the template** (checked in the code, d109k):
- **Fast golden, real and window slots:** fast_golden.py reads it through `R.load_template()`. The synthetic slots use
  neither g nor p.
- **Orbit golden:** pins its OWN frozen template. orbit_golden.pin_template replaces load_template with
  `speedup_reference/orbit_golden/template.json` whenever that file exists, which it does. **The new g never reaches the
  orbit golden.** It sees the S fix only, so prediction.json's orbit part applies there, and prediction_template_d109.json
  rule (e) holds unchanged.
- **The survey, a50, sensitivity, d63_validation:** all through `R.load_template()`. weighted_search (production and the
  gate) reads `stats/template.npz` by its own path. Neither group is part of a golden.

**The code path:** d109k 480050f adds `run_template_pipeline.template_path()`.
- `ZSQW_TEMPLATE_FILE` when set; otherwise `<STATS_DIR>/template.npz`, exactly as before.
- It is read only: `load_template` uses it, and stage C still writes `<STATS_DIR>/template.npz` and never the override
  path, so nothing can write to template_d109.npz through it.
- **Test:** test_d132_template_file_override_is_read_only_and_off_by_default (test_d63 44/0/0).
- **Checked:** with the override set, load_template returns θ̄ [1.2568, −0.6736]; unset, [1.2551, −0.7396].

**How the merge session uses it:** run the coherent fast golden's real and window jobs with
`ZSQW_TEMPLATE_FILE=/cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting/stats/template_d109.npz` exported in that job script
only, and judge them against prediction_template_d109.json.
- With it unset, the same jobs judge prediction.json (the S fix, old g).
- If the session wants both judged, that is two real/window runs: about 2.4 + 12 core-h each on d109's measurements.

**Manifest and certificate:**
- **Manifest:** run_template_pipeline.py is not a MANIFEST.sha256 module, so no ADOPTED line. It is an orbit-golden
  module and an a50 ROW_INPUT, and was already changed on d109k.
- **Certificate:** the override touches no certificate file. But stats/template.npz itself is a CERTIFIED INPUT
  (`survey_pipeline.certified_inputs`). So the later adoption (archive, then copy) changes a certified input: the
  certificate must be re-stamped (#13), and the red records and a50 follow (#37).
- **Timing:** adoption is Alistair's yes after the golden passes, not before. Until then template_d109.npz stays a
  separate file and template.npz is untouched.

The d109k queue line is updated with this (HEAD 480050f).

## 3. Window golden 12497850

Still running. It will be reported as pass/fail and ratios to the prediction only; candidate values stay in the logs.

## Rule 12

**SETTLED:**
- The read-only template override is coded, tested and queued (d109k 480050f).
- The orbit golden is pinned (its frozen template).
- The certificate consequence of adoption is identified.
- The gallery is resubmitted (12498181).

**NEEDS YOU (Alistair):**
- **D127 adoption,** after the merge golden passes: archive template.npz, then copy template_d109.npz, then re-stamp the
  certificate?
- **Still yours:** (c) the params.conf hand merge (with part E).

**NEXT:**
- Report the gallery 12498181 and the window golden 12497850 when each ends.
- Fast-forward d109 to d109k after the window golden.
