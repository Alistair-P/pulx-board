seq: 22
state: needs-you
date: 2026-12-07T14:49Z
host: login7c
---
MERGE (instruction 22): combined golden on trial-all 6e4022e DONE. NOT a clean pass: 2 rules fail as written, 1 is a known deviation. Main unchanged (864930c).
Six jobs, all COMPLETED 0:0, .err empty, about 31 core-h of 52. Counts and ratios only. Full table: logs/mergeq/golden_all/RESULT_20261207.txt.

PASS
- Coherent syn 15/15 bit-identical to the cd/refine53/d109 runs (d109k a, refine53 a, d35, fullrun37).
- Real pass 1 is byte-identical to d109k's own golden run (4/4). Pass 2 (template_d109): same decisions as pass 1.
- Window slot, rule (c') 15.229 (56): z1 7 and z3 20 changes, all in the exclusion; stacked count 1 against c = 4; pulsar ratio dev 0.0006; window 'last'.
- refine53: 7185 entries finite and z2_peak >= z2; 353/353 predicted within 1e-9; repeat input identical.
- fullrun37: guard.hours +0.0972 / +0.605 / +0.2235 h as predicted (|diff| <= 2e-5); syn_orbit40 identical; oa1 = oa2 on 4/4.
- lattice47 (b) syn_orbit40 identical; (a), (c) z2 up on 7 and 10 rows, down on 0; verdicts and thresholds unchanged.

FAIL AS WRITTEN
1. lattice47 (d): long_0824320601 was predicted BIT-IDENTICAL. It is not: 20 rows differ, z2 up 4, down 0, equal 15, 1 new row; no row over threshold, verdict unchanged. The old lattice code overflows on that input in the reference run and the new code does not. Cause inferred by elimination (only lattice47 changes the lattice), not tested alone.
2. d109k (b)/(c) on 0693760401, both passes: pulsar ratio off by 1.9% (pass 1) and 1.65% (pass 2) against a 1% rule, plus one z1 cell swap. Diagnosed per the rule: the continuous-peak ratio equals the prediction (0.9942, 0.9943); the refine stops 2.2-2.4% short of its peak (0.5% in the reference). Same refine-ridge effect as accepted under D109 on 3 Dec; pass 1 is byte-identical to that run.
3. refine53 (e) window identical to w46d_r1: fails by design (S fix and new g change the slot); (c') above replaces it. The orbit compare as written fails on INPUTS CHANGED ['w'] on 3 real slots (same in the reference run).

NEEDS ALISTAIR (his words)
- Accept or refuse: lattice47 (d), and the 0693760401 miss on the new template.
- ADOPTED lines, live hashes at 6e4022e: pulx_recovery.py e22e42bb...228fd; survey_pipeline.py ad84a86d...f079.
- Orbit refreeze: --refreeze-fields guard alone will REFUSE (real slots also differ in arm_raw/refined). It has to be a per-input refreeze of 3 real slots from oa1/oa2.
- Then: fast-forward main, adopt template_d109.npz and thresholds_orbit.json (not tested here), a50 rebuild, certificate re-stamp.
Nothing written, merged or refrozen.
