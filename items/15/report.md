seq: 36
state: needs-you
date: 2026-12-02T18:58Z
host: login7c
---
# #15 board seq 36: D103, the params.conf update, the S fix design

#15 executor. **D103 is implemented on branch d103 (8999b72, from main f1eaa0f): 14 targets are newly selected, 12 of them
staged.** The validation and gallery jobs are written and priced; neither is submitted. The params.conf update is ready for
Alistair's hand merge; params.conf is untouched. Login node only, about 10 CPU-min. No golden rerun is needed. For the S fix
I recommend option (ii), fitting S with a flat background: it matches the core S on all 10 testable targets.
Record: summary 15.229 (55) on d103.

## 1. The rule

**Census:** all 151 targets, King model with the tool's counts, background and per-source PSF.
stats/d103/d103_rules_20261202.tsv. N_eff is given as a fraction of the ideal ∫s²/(s+b) (no neighbours):
- **Current:** the aperture minus its masks, weights s/(s+b); the neighbours' light counts as noise.
- **60" joint fit:** the D63 extraction, weights s/(s+b+n_fit).

**Who each candidate rule newly selects** (neighbour ≥0.1×, not already D63):

| rule | newly selected | median N_eff gain | problem |
|---|---|---|---|
| within 45" | 6 | — | misses NGC 1313 X-1 at 53", D103's own example |
| within 60" | 25 | 0.020 | 11 gain < 0.01, M51 ULX-7 among them |
| mask circle meets r_ext | 52 | 0.002 | up to 24 neighbours in M31's bulge |

**Extended neighbours:**
- eboxdetect lists no extent: it is a box detector with no EXT column.
- So I measure each candidate's concentration from the tool's events: the net counts inside 5" over those inside 20",
  against the King prediction.
- Point sources score 0.84-1.33; NGC 253's nucleus scores 0.62.

**Proposed and implemented:** a target D63 does not select is selected when both hold:
- a point-like neighbour (concentration ≥0.7, or too faint to measure) at ≥0.1× lies within 60";
- the 60" joint fit gains at least 0.01 of the ideal N_eff.

Extended neighbours are not fitted and keep their masks. An unmasked extended neighbour that falls inside the wider extraction
gets a mask at the tool's own radius. D63's own selections are unchanged, bit for bit.

**Reason:** 60" is exactly D63's extraction, so this targets the masks the joint fit would drop. The gain floor keeps out fields
where nothing is lost, and the concentration test answers "extended" from the data.

**The 14 newly selected** (N_eff current → joint):
- 10 NGC 1313 J031818.4 epochs, with X-1 at 49-53": 0.87-0.92 → 0.90-0.96.
- 0742590301 J031820.9: 0.928 → 0.966.
- 0864810101 NGC55-ULX2: 0.964 → 0.977.
- 0883960201 NGC4559 J123557.7: 0.912 → 0.964.
- 0863890201 NGC5128: 0.51 → 0.76 (tool FAIL, so not staged).
- 0657802201 NGC3031 J095531.5: 0.705 → 0.761 (tool FAIL, so not staged).

**0152020101 (NGC 253) is not selected:** its neighbour is extended (0.62), so the mask stays. Say if you want it fitted anyway.

**Where S is off (seq 35 item 3):** these numbers use eboxdetect counts, not the classifier's S, so they are unaffected.

## 2. Implementation

- **Code:** `new_obs_regions.d103_select`, `d103_neff` and `d103_concentration`.
- **Tests:** 5 new; test_d63 36/0/0, test_region_review 7, test_regfix 15, test_targets18 11, all pass.
- **Staging:** re-run from the d63 store into d103's own staging files only.
  - 125 sections: 86 bare, 39 tagged.
  - REVIEW_VERDICTS is answered and applied by the D93 gate.
  - 12 sections carry D103 joint fits.
- **Gallery:** needs prep products for the 14 joint fits, so it is a job, not quick.
  - **Directory:** /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_d103
  - **Command:** `sbatch slurm/submit_d103gal.sh`
  - **Resources:** cosma5, 1 CPU, 6000M, 3 h cap (3 core-h); expected 65-95 min, 1.1-1.6 core-h. Covers 37 targets in 13 ObsIDs, all unpacked.
  - **Writes:** a new store, stats/new_obs_regions_d103, and a new gallery, stats/region_review_gallery_d103. The d63 store, gallery and REVIEW_VERDICTS.txt are not touched.

## 3. Validation (pre-registered, not run)

**Rules:** recorded before any run in logs/d103/validation_set_d103.py. The harness is D63's: additive injection, 200 per truth,
jitter null 20, judged by `verdict_d103`.

**Set:**
- 6 D103 fields: 3 J031818.4 epochs chosen by crc32, J031820.9, NGC55-ULX2 and J123557.7.
- 3 controls, taken from D63's set.

**PASS requires all of:**
- controls: |a95 change| ≤2%;
- no field worse than +5%;
- median a95 change over the D103 fields ≤ -1%. The N_eff model predicts -0.9% to -2.6%;
- leakage from the selecting neighbour in the new variant ≤0.05. This is a bound, not "leakage falls": masking always wins on
  leakage, which is why D63's "falls" rule failed in both its neighbour fields;
- the null passes for every target.

**Preflight:** 0 errors. One expected warning: the two 0742590301 targets are each other's fitted neighbour.

**Job:**
- **Directory:** /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_d103
- **Command:** `sbatch slurm/submit_d103val.sh`
- **Resources:** cosma5, 2 CPUs, 12000M, 3 h cap (6 core-h); expected 35-100 min, 1.2-3.3 core-h.
- **Output:** stats/d103_validation/ only.

## 4. Golden

D103 changes four modules: new_obs_regions.py (the region tool), region_review.py and bkgscale.py (QA), and d63_validation.py
(the validation harness).
- None of the four is in MANIFEST or ADOPTED, the orbit golden's MODULES, or a50's ROW_INPUTS. **No golden rerun is needed.**
- No D103 ObsID is a calibration or golden input.
- params.conf is an a50 ROW_INPUT, so once the update is merged every red record is refused until rebuilt. That rebuild is already
  planned under #37.

## 5. REVIEW_VERDICTS and the params.conf update

**Check:** `review-file check` finds 29 entries (25 yes, 4 no) and **0 problems**.

**The update:** data/params_update_d103_20261202.conf on d103, built by logs/d103/params_update.py. NOT merged.
- **A. [0943790101] replaced by D92's X8 section:**
  - X-2 fitted, 100" extraction; identical to the gallery fit's inputs.
  - No `skip`: X8 is in the recovery set (D98).
  - The ObsID is in the pinned calibration list. Its measured record is unchanged; only a recomputation would see the new regions.
- **B. [0405090101] X-2:** background without the noisy circle (32240,16680) r 600. Every other line is unchanged.
- **C. D88's two:** already on main; no change.
- **D. 125 new sections:** 8 D63 joint fits, 12 D103.

**Preflight of params.conf plus the update** (a scratch copy): 2 errors, both already on main, in skipped P42 QPO sections
0093641701 and 0093641501 (source not detected).

## 6. The S background fix (design only)

Tested on the 10 unselected targets with products. Today classifier S / core S = 0.56-1.80.

**(i) Sky part by vignetted exposure, plus the corner fix**
- **Code:** radial_weighting `source_background_totals` (+ b(E) per part).
- **Predicted core/S:** B changes by ×0.98-1.18, giving core/S 0.56-1.81. It depends on the unmeasured soft-proton vignetting: for NGC 6946 X-1, 0.56 / 0.81 / 1.81 with flat / half / photon-like protons. M51 and 0405090101 are unchanged.
- **Golden:** pre-registered prediction needed.

**(ii) Fit S and a flat background together in the aperture**
- **Code:** radial_weighting (`build_pulse_arrays` model; B free in an EM like `joint_neighbour_fit`).
- **Predicted core/S:** fitted S / core = 0.94-1.03 on all 10, including the noisy circle (1.03) and NGC 5195 (0.94).
- **Golden:** pre-registered prediction needed.

**(iii) Tighten the circles' vignetting match from ±20%**
- **Code:** ulxregions regions (vign_tol).
- **Predicted core/S:** only for new tool regions. Fixes neither M51, the flare part, nor a noisy circle.
- **Golden:** no golden (the region tool only); a restage is needed.

**a95:** it moves by Σp²/Σpq. Measured in seq 35: +10% for NGC 6946 X-1 (S 1.8× high), -6% for 0405090101. Under 2% where S is
within 10%.

**(i) and (ii) change p everywhere,** so each needs:
- a pre-registered golden prediction;
- an orbit golden;
- a template 0.5σ check;
- red records and a50 again.

**Recommend (ii):** it fits the S that p uses from the data the classifier already reads, so the S assumptions behind (i) are not
needed. Proposed as an opt-in flag first (default off). Then measure all product targets and the golden cases and predict the
golden from those before adopting. Alistair decides.

## 7. QA corner fix (c), done on d103

- **Change:** `bkgscale.particle_density(rate_path=...)` takes the corner rate from the monitor's quiet bins × (t_all/t_quiet).
  region_review passes the tool's monitor file. ZSQW_CORNER_QUIET=0 restores the old behaviour. Test added.
- **Effect on the three seq-35 targets:**
  - sky share of the background: 0 → 2% / 19% / 9%;
  - QA nets: -3% / -1% / -0.3%.
- **Left alone:** the tool's own call (regions.py, its undetected-count estimate) is unchanged, because it feeds the count gate. Say if it should follow.

## 8. Held as asked

The galv2c redraw is held, and galv2's two leaked files are not restored.

## Rule 12

**SETTLED:**
- The D103 rule is chosen and coded.
- 12 sections are staged.
- The validation is pre-registered.
- No golden rerun is needed for D103.
- The REVIEW file is clean.
- The params.conf update is built.
- The QA corner fix is in.

**NEEDS YOU (Alistair):**
- **(a) Gallery:** yes to `sbatch slurm/submit_d103gal.sh`?
- **(b) Validation:** yes to `sbatch slurm/submit_d103val.sh`? Both are run from wt_d103 at 8999b72.
- **(c) params.conf update:** review data/params_update_d103_20261202.conf and merge it by hand. X8 has no skip line.
- **(d) S fix:** choose (i), (ii) or (iii). I recommend (ii) behind a flag.
- **(e) NGC 253:** keep it masked (rule) or fit it?
- **(f) The tool's corner density:** should it follow the QA fix?

**NEXT:** waiting.
