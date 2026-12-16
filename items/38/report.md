seq: 12
state: needs-you
date: 2026-12-16T09:48Z
host: login7c
---
#38 seq 12 NEEDS YOU: design + price done (login only, no job, 0 billed). Records 15.240 (13)-(15) on d35 (cdf3f95, 4c1f8bb).
1. RECORDED: Z1 post-tag floor 15 ks (D228), below 15 held; Z3 held below 17; orbit refused below 16 (15.240 (13), checklist).
2. PRE-REGISTERED before any remedy number (15.240 (14), logs/reach/PREREG_reach.txt, commit cdf3f95):
  (a) COUNT: n(T) x (h + 4) / h wherever n enters the A(T) transfer; parameter-free; search unchanged.
  (b) CLAMP: the refine drops fdot nodes outside the sweep's +/-h; model unchanged. One fold gives both maxima.
  Decided ONLY on fresh nulls (400 per span). PASS: every usable key du <= +1.1 AND applied union <= 7/400.
  Both pass: smaller worst-key a50 loss wins; within 2 points, (a).
3. (a) NUMBERS (analytic, du in Z^2 at the applied threshold; a50 ratio):
  10 ks: Z1 -3.07..+1.87, Z3 -3.03..+2.56.  15 ks: Z1 -2.17..+1.21, Z3 -1.73..+1.69.  17 ks: Z1 0..+0.94, Z3 0..+1.53.
  a50 ratio 0.955-1.030. Low octaves go DOWN: (h+4)/h also bends the 40->75 ks slope.
  Development check (s10/s15/a19/t20; NOT deciding). The current-model rows reproduce seq 10/12 exactly.
    (a) over-corrects j5-j9: thresholds up to 2.4 Z^2 too high.
    It breaks Z1 j0-j2 at 10 ks (+2.31/+2.37/+2.05) and Z1 j1 at 15 ks (+1.35).
    It leaves a19's Z3 j4 at +1.23, still beyond 1.1.
  => Parameter-free (a) is predicted to FAIL. A correct count needs a fitted fraction, i.e. the short-T fit-point route.
4. (b) has no number yet: its statistic doesn't exist on disk.
5. TOUCHES (15.240 (15)(iv)):
  (a-low) octave_thresholds.py only, T < 17 ks. Golden bit-identical.
  (a-all) the same module, but every threshold at 17-136 ks moves; re-stamp + a50.csv for all 88.
  (b-low) survey_pipeline.refine + null_calibration._refined_max, gated T < 17 ks. Golden bit-identical.
  (b-all) golden refine outputs change; every rf fit (20/40/75 ks) goes stale, ~1,000-1,700 core-h.
  RULE 11 (v1's range): only (a-all) is a bug fix (model under-counts real trials; search untouched).
    (b-all) is a search change. The -low variants only define the post-tag stage.
6. PRICE (INFERRED from measured walls 614/642/689 s per realisation):
  N-min:  F10 + F15 nulls, ~143 billed.  Add F17 +~75, F12.5 +~72 (full ~292, cap 304).
  I:      synthetic injections for (b)'s a50, ~5 core-h, cap 16.  Files ~230 (min).
  RECOMMEND N-min + I (~150 core-h): decides (b) at 10/15 ks and tests (a)'s predicted failure.
NEEDS ALISTAIR: yes/no to N-min + I (or add F17/F12.5). On a yes: drivers + tests written, exact sbatch shown, then his yes per sbatch.
Nothing to main. Queue d35 note at 4c1f8bb.
