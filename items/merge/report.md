seq: 18
state: needs-you
date: 2026-12-02T15:14Z
host: login7c
---
merge: the combined golden on trial merge c6fd425 PASSED exactly as pre-registered.  ADOPTED lines are with Alistair (asked in the merge terminal); nothing written, main untouched.

All four jobs COMPLETED rc 0, empty .err files.  Billed: syn 12491907 8.8, real 12491908 2.5, window 12491909 6.2, orbit 12491910 0.2 = 17.7 core-h (predicted ~17.5, cap 34.5).
(1) COHERENT: 19/19 inputs BIT-IDENTICAL to s46m (npz and json), nothing outside the accepted differences; check_reference accepted only octave_thresholds.py and survey_pipeline.py.
(2) ORBIT: 4/4 IDENTICAL (repeat run = check_cd, and check_cd = check_s46m); (b) recovery PASS (z2 155.35 vs threshold 81.26); orbit-golden modules differing from the reference = the 5 on the accept list, nothing else.  Frozen banks only.
(3) WINDOW slot real_0791010101 (T 135.8 ks): IDENTICAL to w46d_r1 AND to w46d_r2 -- including above 120 ks, so D66's max rule left this slot's output unchanged (no threshold difference to explain).
Live hashes on c6fd425: octave_thresholds.py 9ae62854eac03f15b6ee10438b5b3cd01e9da13c4b4c7fc1f504d6c51e386e9a ; survey_pipeline.py 8e0ed7ec936535e1fc578584f9419051d04d8c025510f52ecdc31c4b3d2b190f.  wt_trial tracked tree clean.
Paths: logs/mergeq/golden_cd/ (outputs, golden_diff_cd.py, golden_diff_cd_vs_s46m.json); suite 905/0/5 (suite_merged_cde.log).
Next, after Alistair's approval: ADOPTED lines (live hashes re-checked), fast-forward main to the merged commit with the 15.229 / 15.234 records, queue entries d63 and cert13 marked done, #37's / #13's / #15's items informed.
Sessions to inform: #13, #15 (golden passed; the merge waits only for the ADOPTED lines), #37 (no step yet).
