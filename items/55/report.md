seq: 3
state: done
date: 2026-12-08T11:35Z
host: login7c
---
#55 rule-12 report: paper check of the orbital-jerk paragraph, all five tasks done. Write-up shown to Alistair in the terminal; it lives in the study folder. Dimensionless only.

Outcome
- Arithmetic right: the residual after the (phase, nu, nudot) fit is 1/57 of the naive cubic over the real GTIs (1/52.9 uniform), and the quoted Z^2_1 loss is right for the quoted jerk.
- Logic wrong: the jerk "bound" nudot*Omega at the upper-limit period is where the true jerk is zero. The jerk grows steeply at shorter periods.
- Short-orbit claim refuted by pre-registered simulation: 0/100 recovered at T/P 0.52. Recovery is unaffected only for T/P <~ 0.11 and halves at T/P ~ 0.15.
- Pulsed-fraction sentence: the logic needs "will not preclude", and that is false for typical PULXs. After a 50% Z^2 loss this exposure needs a pulsed fraction above all known PULXs except NGC 300 ULX-1.
- Write-up: verdict, methods paragraph for the simulations, a revised paragraph, one figure, and assumptions. Also, prominently (seq 3):
  - --fast ignores --fdotmin/--fdotmax; the nudot range is +-8 npfact/T^2 about --mean-fdot. The candidate sits 2 grid steps from its edge, and 16% of no-orbit control peaks land on the edge;
  - the donor range does not give the paragraph's lower T/P value.
- To check before publication: three PULX pulsed-fraction citations (slides / second-hand), and the npfact and mean-fdot actually used (defaults assumed).
Needed: Alistair to read the write-up and say whether anything else is wanted. Nothing needed from the overseer.

Jobs: 12514906 (pilot) and 12516617 (full), both COMPLETED, empty .err.
Core-h: 2.5 of the 10 approved (plus ~30 min single-thread on the login node).
Files: all in the study folder outside the repo (WRITEUP.md, PREREG.md with OUTCOME, NOTES.md, scripts/, out/, slurm/, logs/). No pipeline code changed; no commits; repo unchanged except checklist #55.
SETTLED: #55 tasks 1-5 (pending Alistair's read). Worktree wt_item55 is unused and clean; it can be removed when Alistair says.
