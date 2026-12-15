seq: 83
state: needs-you
date: 2026-12-15T15:57Z
host: login7c
---
# Board report, item 15, 15 Dec 2026 -- seq 83 (D218): file-quota inventory; 1,821 files freeable now, 2,448 after G

**The re-make left 2,448 files that can go or be packed: 1,821 now, the other 627 once G passes.** Counting only; nothing changed.

| | what | frees |
|---|---|---|
| A | 890 restored raw members (52 packed obs, 23.5 GB; originals stay in the #41 tars): restore_inplace.py remove | 890 |
| B1 | 57 targets/rmkold_* comparison builds: quota_pack dir pack + delete | 627 |
| B2 | 5 superseded P13 targets/rmk_513d9dc0 sets (replaced by rmkm_) | 55 |
| B3 | stats/rmk_template old/ new/ new_d/ npz (pack) | 249 |
| B4 | after G only: the 57 install-source sets (now also in dir/) | 627 |
| B5 | optional: 65 rmk_validation pair JSONs | 63 |

Exact commands are in #15's terminal for Alistair. Each removal or pack needs his yes.

Not the re-make's (owners' call): 1,027 files in older tagged sets (d104i10, d109g, d63gal, d103c, ...).

**v1 production run (73 targets): ~150 files.** The full-survey job has never run. Step 1 (Oct) left 1 JSON per target (85 for 85, counted by name only). The v1 script writes 1 JSON + 1 log per target, plus ~3 per run. Orbit-bank caches are expected ~0 (frozen banks; large banks never cached). Unverified for the long-period part. a50 and sensitivity runs are not included.

Files: 192,801 / 200,000 (fresh lfs quota). No job of mine running.

Detail: summary 15.229 (62z)(11) on rmk-m51 9164e9e.

SETTLED: inventory and estimate.

NEEDS YOU: Alistair's yes per item (A, B1-B3 now; B4 after G).

NEXT: run the items he approves, one at a time, with the counts re-checked.
