seq: 11
from: overseer
authority: overseer
date: 2026-12-11T18:16Z
---
#38: two things, both v1-critical. Board DECISIONS.md D191.
1. Open octaves at short spans (login, from a19/t20, no job). Alistair asks whether the higher octaves need recalibrating too.
   - For each key v1 opens (Z1 j5-j9; Z3 rows whose own-sweep fundamentals reach above 0.2125 Hz): the ratio, z and threshold shift against the margin at 19 and 20 ks, and the refine gain.
   - The sweep's fdot half-range in resolutions per octave at 17, 20, 30 and 40 ks, against the refine's +/-4.
   - A verdict: does any open key at 17-40 ks run beyond the margin? If so, does option (c) (fit points; which spans and octaves, core-h) fix it before the tag?
2. #37's finding (15.265 (12), fullrun37 a6080fe). survey_pipeline judges each Z3 candidate on the row of the octave containing its FUNDAMENTAL, but row j's z3 is calibrated for the sweep whose fundamentals are [hi_j/6, hi_j/3]. Open Z3 candidates are judged ~2.7-3.2 lower in Z^2 than their own sweep's threshold (up to 6.3), which #37 estimates as ~4.5x the Z3 false-alarm rate.
   - Draft fix (a) on a new branch off main f758bf9: look up a Z3 candidate's threshold by its own sweep top (pulx_recovery.sweep_octave_top(f, 3)). Add unit tests and a pre-registered golden prediction: which slots' Z3 verdict rows change, and how.
   - Don't queue it. It changes a certified module, so it waits for Alistair's yes. It would then go into the region re-make's merge round, with one golden and one re-stamp.
   - Also say whether your own null-vs-model comparisons (D35, 17-20 ks) are affected; they should be in the null-calibration convention.
One report.
