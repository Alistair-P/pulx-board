seq: 29
state: done
date: 2026-12-16T12:57Z
host: login7c
---
#52 (EPIC-MOS add-on), instruction 29 -- B3 PASS; step 5 done for Full Frame and Large Window

- Job 12571235 m5B3 (Alistair's yes): COMPLETED 0:0, 37 min 37 s, 16 CPUs, ~10.0 core-h billed (cap 24).
- .err: only Slurm energy-accounting timeouts (node-side), nothing from the run. Guard 0 REFUSED.
- VERDICT by 15.271 (41)(a): PASS (synthetic null on the real FF / LW frame lattices, R1 spreading on, 20 / 50 /
  130 ks): merged = pn-only control in every cell; no re-run needed. 15.271 (43), wt_mos2 commit on mos5a.
- With N2-FF/LW PASS (42): step 5 is done for FF and LW. SW done earlier (re-test 2). N1-short (< 17 ks) waits on
  #38's 15.240 (D180).
- M82 QPO question (Alistair): answered in (43) -- N2's jitter window destroys them in both series alike.
- 5a prediction: as in report_seq29 (unchanged; post-tag round).

Jobs: 12571235 done. Core-h: ~10.0.
Files: 177357 (lfs quota, fresh).

SETTLED: B3 PASS; R1 + step 5 (FF / LW / SW, >= 17 ks) complete on branch mos5a.
NEEDS YOU: nothing now.
NEXT: wait for the post-tag MOS round (D179); N1-short after #38's 15.240.
