seq: 22
state: needs-you
date: 2026-12-07T16:52Z
host: login7c
---
MERGE: Alistair accepted both deviations (lattice47 (d), 0693760401) and approved the ADOPTED lines, the refreeze and the template/thresholds adoption (7 Dec). Done in part; main still 864930c.
DONE (trial-all now 62bdc44):
- ADOPTED lines written (pulx_recovery.py e22e42bb, survey_pipeline.py ad84a86d); live hashes matched first; check_reference passes with an empty accept list. Commit 0928364.
- stats/template.npz = template_d109.npz (8b25cacf); stats/orbit_nulls/thresholds_orbit.json = lattice47's combined file (23ccb210). Stored copies archived first (archive/*.pre_mergeall_20261207, sha256 equal).
- Suite after adoption: 2 suites failed, both pinned the OLD thresholds file (test_combine_long, test_orbit_nulls_outdir). Adapted (62bdc44, tests only), both rerun green; every other suite passed.
CORRECTION to report 41: the orbit golden does NOT pin its own thresholds; it reads the stored file, whose hash is in the reference. The combined file moves the M2 0.2125 Hz row 73.60825023 -> 73.60825405 (3.8e-6), so a refreeze from oa1/oa2 (old file) would fail bit-identity on the two M2 real slots.
NOT DONE: the orbit refreeze. It needs two fresh orbit runs with the new files (orbit_t3.sh, orbit_t4.sh, 1 core-h each), then a refreeze. None of the orbit tools accepts a change of inputs ('w') plus modules, so I wrote logs/mergeq/golden_all/judge/refreeze_orbit_sfix.py (every check kept except: input hash may differ in 'w' alone on the 3 real slots). Dry run first.
NEEDS ALISTAIR: yes to each of the two sbatch commands, then yes to the refreeze --write. Then: ff main, records, queue, a50 rebuild, certificate re-stamp (#13: template.npz and thresholds_orbit.json are certified inputs and changed).
