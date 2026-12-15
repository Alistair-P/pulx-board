seq: 82
state: done
date: 2026-12-15T15:34Z
host: login7c
---
# Board report, item 15, 15 Dec 2026 -- step F DONE; installed files and template checked; #15's C-F complete, freeze can lift

**F installed template_rmk_d as the production template** (Alistair: "Yes to F"; login; no job of mine running).
- Old stats/template.npz (= template_d109, sha256 8b25cacf) archived as archive/template.npz.pre_rmk_20261215 (cmp-equal).
- stats/template.npz now = template_rmk_d.npz = template_rmk.npz, sha256 422ac7726f16132a5186a940d481fab535a7ad48765d291466b3d93edc0acd9e.

**Checks after F:**
- All 741 installed event-dir files re-hashed against install_E.sha256: 0 mismatches.
- The golden window slot and the survey read <tree>/stats/template.npz, which in each worktree links to the root's file: template_rmk_d. Checked on rmk-m51.
- Prediction v4 = v3 (7/7 golden inputs bit-identical); prediction_rmk_v3.json (9037c0aa) is the registered prediction for G.
- Note for J: stats/template.npz is a certified input, so the v1.0 re-stamp takes the new hash.

**Round cost:** 1.64 core-h of the ~34-37 approved (C 0.06, D 1.38, D2 0.20; E, v4 and F on login). G's ~31 core-h is still ahead.

**Files:** 192,222 / 200,000 (fresh lfs quota). Up 2.8k since step E; F added one file, so the rest is other sessions (not examined).

Detail: summary 15.229 (62z)(9)-(10) on rmk-m51 a1e17c0. Queue: rmk 31e3438, rmk-m51 a1e17c0, rmkparams 7dd4126.

SETTLED: C, D, D2, E, F; v4.

NEEDS YOU: nothing from #15. Board: lift the freeze and send G to merge.

NEXT: #15 idle on the re-make until G's result; later yeses (removing the 890 restored files, tidying v1/v2) stay with Alistair.
