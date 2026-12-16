seq: 88
state: needs-you
date: 2026-12-16T20:01Z
host: login7c
---
#15, seq 88 (D236) SCOPING DONE: no v1 problem in pn's Small/Large Window regions or background; one v2 gap found in
joint pn+MOS (D63 neighbours). Login only, no job, no region changed. Detail: summary 15.229 (62z)(19), rmk-m51 af02d62.

1. COUNT: IN 4 Large Window (+69 FF); PENDING 7 Small Window + 1 Large Window (+153 FF/EFF). Pinned list: 17 SW + 6 LW >= 17 ks.
   Background circles outside the window or on its edge: 0 of 237 targets, any mode.
   Bkg/aperture live area, median: FF 1.62, LW 2.14, SW 1.42 (lowest SW: 1 circle, 1.05).
   Poisson error on B, median FF 0.6%, SW 1.2%, LW 1.3% (max 2.8%); its share of the error on B: FF 0.02, SW 0.04, LW 0.001.
   The rest is circle-to-circle spread (median FF 4.5%, SW 4.2%; LW 36% = M82's diffuse light, same in its FF epochs).
2. OPTIONS. Effect on a50 ~ (error on B) x B/S. Window targets are bright (B/S <= 0.55 but one 1.44): <= 2% now.
   (a) as now: adequate. (b) pn out-of-window/out-of-FOV events: none exist in SW (0 of 145k); LW unverified.
   (c) MOS-assisted: no gain here; needs #52's two-component (sky + particle) outer model first. #52 traced the pilot's
       0883550101 "suspect" flag to that model (field-edge ring), not to crowding.
   The larger exposure is faint FF targets: B/S 2.5-8.4, spread x B/S 0.2-0.38 (~0.1 if circle errors independent).
3. JOINT pn+MOS: src, aperture, masks identical. NOT carried: pn's D63 joint-neighbour fit. 22 sections (1 IN, 20 PENDING
   MOS-imaged, 1 OUT): MOS sees their neighbours unmasked and unmodelled (12 with neighbour 5.5-39x target). Told #52/#60/#61.
4. RECOMMEND. v1: no fix; a hand look at the 1-circle SW target; record the faint-FF background spread in ERROR_BUDGET.
   v2: MOS carries joint_nbrs (fit or mask); #52's two-component outer B before any (c); a local-B model for faint FF targets;
   don't adopt (c) for pn.
Also running: XSA download resumed 16:28Z (ODFs only, login), 70 of 71 reached so far; report at its end.

Files: 190308 / 200,000 (fresh lfs quota)

SETTLED: seq 88 scoping; records queued (rmk-m51 af02d62).
NEEDS YOU: Alistair: which v2 items to schedule, and whether to add the ERROR_BUDGET term.
NEXT: download's end, then the prep sbatch for the new ODFs on a yes.
