seq: 40
state: needs-you
date: 2026-12-03T12:28Z
host: login7c
---
# #15: D109 item 3 done (Alistair: "yes go ahead with R2"): the rule is coded behind the flag and the golden prediction is recorded

#15 executor. **R2 is coded behind the flag and tested. The golden prediction is RECORDED. The follow-up jobs are
priced, and nothing is run.** The work is on a new branch, **d109** (wt_d109, from d103 at 925e2b1), now at **0ab9e0a**.
- **Why a new branch:** job 12497475 runs preprocess from wt_d103, and each run imports radial_weighting.py.
- **When the job ends:** d103 fast-forwards to d109.

Login node only, about 15 CPU-min this step.

## 1. The rule as coded

**Code:** `radial_weighting.joint_neighbour_fit(fit_bkg="r2")`, through `_d109_r2`.
- **Background:** the amplitude comes from a zone clear of every source (≥30" from the target, ≥20" from each fitted
  neighbour), alternating with the fixed-B EM for S and N.
- **Guard 1:** a zone under **0.30** of the footprint keeps **today's background exactly** (S, N and p bit for bit) and
  is flagged REVIEW. Only NGC 1566 is at 0.15; every other field is ≥0.42.
- **Guard 2:** after R2, a ring beyond 20" off by more than **0.40** of its prediction is flagged REVIEW ("no flat
  background fits"). The 33 measured fields split cleanly:
  - 0.46-0.65 in the 6 galaxy-centre fields: M82, J031819.9 ×3, NGC 300 0791010101 and NGC 4258 15fe27ee;
  - at most 0.29 in the rest.
- **A deviation from the board's wording, for Alistair:** where no flat B fits, the code KEEPS R2's background and only
  flags. In all 6 fields today's background fits worse (today's worst ring is off by 1.0-2.0 of its prediction), and on
  J031819.9 the core check gives about 1.0 for R2 against 1.07-1.14 for today. `D109_NOFIT = "today"` restores the
  board's wording.

**Switch:** `ZSQW_SFIT_FLATB=1` turns it on. The mode is `ZSQW_SFIT_BKG_MODE`: r2 by default, or "free" for option (ii).
- Off (the default), p is unchanged.
- An unselected target that falls back keeps the classifier's own p, and its record goes to model["d109"].

**Checks:**
- `logs/d109/check_rule.py`: the coded rule reproduces the study's R2 to every printed digit on 4 fields (NGC 1566
  falls back).
- **Tests:** new test_d109_r2_recovers_B_and_its_guards_fall_back_exactly; test_d63 40/0/0, test_d63_validation 21/0/0.

## 2. The golden prediction: RECORDED (logs/d109/golden_pred/, commit 0ab9e0a)

The B1b method. dump_inputs.py loads the 7 real golden inputs exactly as the goldens do, with the flag off and on.
predict.py imports no pipeline module. Its prediction.json holds the pass rule (a)-(e).

| input | ρ (weights) | RMS ΔZ² n=1 / n=3 | S today → rule | pulsar Z² ratio | predicted golden Z² (threshold) |
|---|---|---|---|---|---|
| 0941150101 P13 | 0.99957 | 0.06 / 0.10 | 45172 → 44344 | 0.99904 | 310.99 (56.1) |
| 0693760401 | 0.99788 | 0.13 / 0.23 | 12367 → 11964 | 0.99423 | 279.05 (56.1) |
| 0824320201 | 0.99042 | 0.28 / 0.48 | 13348 → 12173 | 0.98498 | 217.51 (57.6) |
| 0804670201 P13 | 0.99965 | 0.05 / 0.09 | 13300 → 13051 | 1.00131 | 34.84 (56.1, below already) |
| 0791010101 NGC 300 (window) | 0.99096 | 0.27 / 0.46 | 160910 → 151042 | — | window "last" → "last" (unchanged) |
| 0112290201 M82 (orbit; REVIEW) | 0.93686 | 0.70 / 1.21 | 132096 → 92890 | — | — |
| 0824320601 (orbit, long) | 0.99610 | 0.18 / 0.31 | 13362 → 12320 | — | — |

- **Synthetic inputs, bit-identical:** the 15 fast-golden synthetics and syn_orbit40 draw their weights and never use
  p. Checked in fast_golden.py and orbit_golden.run_synth, which settles the open point in the old draft.
- **Today's peaks reproduce the reference** to within 0.1-1.1%, which supports the method.
- **The old draft for (ii)** (logs/d104) is superseded.

## 3. Prices (nothing submitted; each needs Alistair's yes)

**Measured costs these are based on:** the gate array (job 12271498, 88 tasks: 8.2 core-h), the orbit golden (4 slots:
about 5 CPU-min), the red-record rebuild (a50 --build-red --all: about 3 core-h, summary 15.226), and stage A (85
observations: about 3 min with 4 login workers before the rule).

| step | resources | expected |
|---|---|---|
| fast golden with the flag on (19 inputs + the window slot) | as submit_golden_*_syn.sh: 19 CPUs, 60G, ≤1.75 h | ≤33 billed core-h cap; not measured |
| orbit golden check (`submit_orbit_golden.sh check`, flag on) | 1 CPU, 2.5 h cap | about 0.2 core-h |
| template 0.5σ check | | about 9-10 core-h |
| ↳ stage A (85, flag on, plus an R2 fit each) | | about 0.5 core-h |
| ↳ gate templates (login) | | minutes |
| ↳ gate array | 88 tasks | 8.2 core-h (measured) |
| ↳ stage A again, stack, template | | about 0.5 core-h |
| red records + a50 | a50 --build-red --all, then a50 --all --thresholds applied | about 3-4 core-h |

- **Why the gate is included:** its weighted search uses p.
- **Red records:** already due under #37 for the params.conf merge, so do them once, after both.
- **Total:** about 13-15 core-h measured, plus the fast golden's ≤33 cap. A pilot from b1b's golden job would firm up
  that last figure.

## 4. Two questions from the board

**How the flag becomes v1's default.** I recommend in code: flip `ZSQW_SFIT_FLATB`'s default to "1" in
radial_weighting.py.
- p is built in many entry points (load_observation, jitter_null, the survey, sensitivity, the goldens). They all read
  the module flag already, so one line reaches every one of them.
- radial_weighting.py is an a50 ROW_INPUT and in the orbit golden's MODULES, so the flip itself triggers exactly the
  checks above.
- A params.conf key would need plumbing through pipeline_config and _model_kw. Its gain is per-section control (for
  example `bkg_rule = today` for NGC 253 or M82); that can come later as an override.

**Does D103's validation conclusion depend on the flag?** Yes, possibly.
- With the flag on, both of D103's variants change p: the masked "current" one becomes R2's two-way fit, and the
  joint one gets R2.
- So the a95 change and the leakage can move.
- The NGC 1313 J031818.4 fields (X-1, near the galaxy centre) may be D109 REVIEW cases.
- The pre-registered pass rules still apply unchanged. The validation code takes the free-B terms (item 5 of seq 38),
  so the run needs only `ZSQW_SFIT_FLATB=1` (D113: one run, flag on).

## 5. The (iii) job

12497475 has finished the ±10% pass (26 of 26) and is on the ±20% control (5). Its end will be reported, with today's
values filled in (the driver bug).

## Rule 12

**SETTLED:**
- The D109 rule is coded behind the flag and tested; it reproduces the study.
- The golden prediction is recorded.
- Prices are given.
- The default path is proposed (code).
- **Commits:** d109 at d8f87b0 (the rule) → 0ab9e0a (the prediction).

**NEEDS YOU (Alistair):**
- **No-flat-B fields:** keep R2's background with a REVIEW flag (as coded), or today's (the board's wording)?
- **Jobs:** yes to the goldens, the template check and red/a50 (each its own yes)? Or wait for the (iii) result first?
- **Flag default:** in code (recommended) or params.conf?
- **Still yours:** (c), (e), (f).

**NEXT:** waiting. The job's end will be reported.
