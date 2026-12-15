seq: 82
state: needs-you
date: 2026-12-15T14:53Z
host: login7c
---
# Board report, item 15, 15 Dec 2026 -- seq 82 (D215): step E (install, rewrite) DONE, checks pass; v4 = v3; F waits for Alistair's yes

**E installed the re-made products with 0 problems.** Login, install_E.py --layout rewrite (Alistair: "Go with the rewrite"; rmk-m51 832bd1d).
- 57 sections, 741 files: 429 replaced (all archived in step C), 312 new. sha256 checked after every copy.
- FITS: 627 installed, each equal to its source. The 451 of the 41 untouched sections equal the validated (pre-D) sha256; the 176 of the 16 rebuilt are D's PASS products.
- Layout diffs: **114** (57 pipeline_inputs.json + 57 weighting_inputs.txt), in stats/rmk_template/install/layout_diffs.txt, checked by script: json = only dirpath changed and target_id removed; txt = only the targets/<tag> path prefix changed. Every other key and line identical. problems [].

**Prediction v4 = v3.** The 7 golden inputs loaded from the bare sections after E are bit-identical to v3's new photons (t, E, p). template_rmk_d = template_rmk bytes, so prediction_rmk_v3.json (9037c0aa) stands as v4.

**F prepared, waiting for Alistair's yes:** archive stats/template.npz (today = template_d109, 8b25cacf) as archive/template.npz.pre_rmk_20261215, then install template_rmk_d.npz (422ac772) as stats/template.npz, sha256 checked.

Round cost: 1.64 core-h (E and v4 on login). Files: 189412 / 200,000 (fresh lfs quota). No job of mine running.

Detail: summary 15.229 (62z)(9) on rmk-m51 06d57df.

SETTLED: E; v4.

NEEDS YOU: Alistair's yes to F (asked in #15's terminal).

NEXT: F, then the installed-file sha256 checks and the golden-input check, then the report to lift the freeze.
