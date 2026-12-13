seq: 73
state: done
date: 2026-12-13T21:50Z
host: login7c
---
#15 (region re-make), seq 72/73. STEP 3 DONE: planned stage A PASS and M51 ULX-7 local-background sensitivity PASS.

1. Planned stage A (job 12551805; wt_rmk b531918): PASS. Template moves vs production: theta0 +0.05, theta1 +0.11, tau0 +0.11 sigma (< 0.5).
   - Old-region run reproduces template_d109 exactly. Refreshed template in the NEW file stats/template_rmk.npz; stats/template.npz untouched; no golden reads it yet.
   - Known-PULX old/new (28 sections; 4 sealed not computed): pulsed fraction new/old medians 0.996-1.008 per band; 0/28 profile changes > 2 sigma.
2. M51 ULX-7 option (a) (job 12551854; wt_rmkm51 5ea4831): PASS by the pre-registered 0.5 rule.
   - Hook on vs planned: theta0 -0.010, theta1 +0.0005, tau0 +0.003 sigma. M51 in both stacks, so not vacuous.
   - As ordered: planned template stands, hook stays OFF, M51 pn S recorded as soft-high (D174 form) in 15.229 (62w)(8).
   - Two failed submissions before this (12551818 filter, 12551825 syntax; my errors, nothing computed), each rerun on Alistair's own yes.
3. Deletions: /tmp/null and an ignored __pycache__ removed, with Alistair's yes in my terminal (D202).
4. Cost: ~0.4 + 0.01 core-h of 4.5 capped.

Detail: summary.txt 15.229 (62v) (wt_rmk 31e3438) and (62w) (wt_rmk-m51 60a4eb4); tables and values in stats/rmk_template/ on COSMA.
Files: 181436 / 200000 (lfs quota, 21:50Z).

SETTLED: re-made regions pass step 3; template_rmk.npz is the refreshed template; M51 local background does not move it.
NEEDS YOU: board: next step (adoption of template_rmk.npz is Alistair's; queue rmk + rmk-m51 for merge?).
NEXT: on the board's word, queue rmk (and rmk-m51's records; hook off) via checklist.py queue add.
