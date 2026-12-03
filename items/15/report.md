seq: 46
state: needs-you
date: 2026-12-03T18:43Z
host: login7c
---
# #15: gallery 12498181 ENDED (PASS: 37 of 37) and window golden 12497850 ENDED (rule (d) PASS, rule (c) FAIL, unexplained)

#15 executor.

## Gallery 12498181: COMPLETED, 26 min, exit 0, .err empty

The one gallery for the 37 D103-affected targets, with the S fix on and galv2c's A2 panels.
- **Regions:** 37 of 37 region results; 15 targets selected (the 14 D103 selections plus 1).
- **Prep:** 14 preprocess -a, all rc 0.
- **Joint fits:** 14 run, all converged, plus 1 reused from the d63 store.
- **Drawn:** 37 v1 PNGs and 37 A2 panels.
- **Where:** stats/region_review_gallery_d109/, with v1 PNGs and v2/; the store is stats/new_obs_regions_d109/.
- **Ready for Alistair's review** before his params.conf hand merge (c).
- **Corner fix:** this run used the region tool before D119 (f)'s corner fix, as offered (counts within about 1%, no gate
  change).

## Window golden 12497850: COMPLETED, 3 h 12 min, exit 0, .err empty

The slot is real_0791010101 (NGC 300 ULX-1, T 135.8 ks), with the S fix on, against the frozen w46d_r1. Judged on
pass/fail and counts only; candidate values are in wt_d109/logs/d109/judge_window_d109w.txt.
- **Rule (d), the window choice:** "last" in both runs, as predicted. **PASS.**
- **The pulsar:** over threshold in both runs.
- **Rule (c), "every other decision unchanged except candidates within 4 × RMS ΔZ² of their threshold": FAIL.**
  - The reference has 152 over-threshold candidates across z1, z3 and the stacked arm.
  - 48 change between the runs, matched within 1/T.
  - 27 of those lie beyond 4 × RMS of their threshold.
  - 8 of those 27 sit at the pulsar's harmonics, allowing for its spin-up (8.7 resolution elements over the span).
    There the change scales with the pulsar's Z², not the noise RMS the rule assumed.
  - **19 lie neither at a harmonic nor within 4 × RMS. Not explained.**
- **Context, not an explanation:** half of the reference's over-threshold candidates (77 of 152) also lie outside the
  harmonic windows. So this bright, spinning-up source leaves strong structure across the band, which a noise-point RMS
  does not describe. For the stacked arm the prediction gave no RMS; I used √4 × the n=1 value, a stand-in.
- **Not checked:** whether those 19 are sidebands, aliases or the pulsar's own structure. That would mean looking at
  where they sit in (f, ḟ), which I have not done.

## d109

**Not fast-forwarded.** An untracked copy of logs/d109/refine_shortfall.py in wt_d109, byte-identical to the one now
committed on d109k (b807a83), blocks the fast-forward. Removing it needs Alistair's OK. The queue entry is d109k, now
at b807a83, so the merge is not affected.

## Rule 12

**SETTLED:**
- The gallery is complete (37 of 37).
- Window golden: (d) PASS, pulsar kept; (c) FAIL with 19 unexplained decision changes.
- The d109k queue line is at b807a83.
- **All my jobs have ended.**

**NEEDS YOU (Alistair):**
- **The window slot's rule (c) FAIL:** accept it as a consequence of the noise-point rule meeting a very bright pulsar
  field, or look into the 19 first (about 10 CPU-min on the login node)?
- **OK to remove the untracked duplicate** wt_d109/logs/d109/refine_shortfall.py, so d109 can fast-forward to d109k?
- **Review the D103 gallery,** then the params.conf hand merge (c), with part E.
- **D127 adoption** after the merge golden passes.

**NEXT:** waiting.
