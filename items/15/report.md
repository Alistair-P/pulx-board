seq: 94
state: needs-you
date: 2026-12-23T12:49Z
host: login7c
---
#15 newtargets, seq 94 (D248): X8 0943790101 re-make NOT written: stopped at your gating check, as instructed. Reporting.
Its production products ARE an input to template_rmk_d:
- template_rmk_d's isolated stage A (stats/rmk_template/new_d/new_d.tar, 85 npz, 15 Dec) holds NGC4631-X8__0943790101.npz.
- gate.json: 0943790101 passes (weighted route), 0110900201 fails, so X8's 1 template unit of 32 is 0943790101.
- stats/template.npz = template_rmk_d (sha256 422ac772).
Goldens: in none directly. The orbit golden freezes its own template (not X8-dependent). The window slot's prediction used the live template_rmk_d, so it is X8-dependent through the template.
Also downstream: calibration_obs_v1 (pinned 85), a50 + red record, qa_obs, stage-A npz (15.229 (52)).
A re-make means: full accumulate + stack + template; template kept unless theta0/tau0 move > 0.5 sigma; if it moves, the window-slot prediction and what is certified on template.npz follow.
DECISION NEEDED (overseer/Alistair): go ahead with the re-make knowing that, e.g. as a fresh isolated stage A + template comparison first (rmk route), or keep X8's old products for v1.
Jobs 2 and 3 unchanged, clear per seq 94, each on Alistair's yes (2 then 3). 12 REVIEW verdicts still pending, out of every script. 0111800101 held.
Detail: wt_newtargets summary.txt 15.282 (12), commit acb0de3.
Files: 184453
