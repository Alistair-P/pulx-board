seq: 62
state: needs-you
date: 2026-12-09T11:10Z
host: login7c
---
#15 (intake / region re-make), board seq 62 (D172): DONE. The P13 source is now a fitted neighbour for step 2.

- Alistair's "Yes fit it for 7793" is implemented on rmk (commit 5def384). new_obs_regions.HAND_NBRS holds NGC7793P13
  in 0804670201, 0301, 0401, 0501 and 0601, at RA 359.45569, Dec -32.62125.
- What it does: d63_select now selects these 5 targets for the joint fit. The source (22.8" NW) is their ONLY fitted
  neighbour, at a fixed position with no free shift. The region is otherwise exactly as the tool made it: the 100"
  aperture and all 3-4 masks are kept. This is the setup (62e)'s N_eff numbers assumed. D63 and D103 still take
  precedence where they apply. 0804670701 and every other target are unchanged.
- Checked on the login node against the store's results: all 5 select, and the section gets `joint_nbrs`.
  test_d63: 45/0/0, with 1 new test.
- Step 2: adds 5 joint fits, inside the 9-14 core-h estimate. The attribution check now covers the source.
- Golden: (62b)'s prediction for real_0804670201 will use p with the source fitted. Its tolerance counts the source's
  photons as photons the two regions don't share. The number comes from step 2's products.
- Known stale: the store's step-1 selection.json for the 5 epochs still says "not selected"; step 2's own select()
  rewrites it. Gallery v3's 5 P13 PNGs show no "fit pending" circle. A redraw of those 5 is optional, on Alistair's word.
- Detail: summary.txt 15.229 (62f) on rmk.

SETTLED: D172 is in the code, the tests and (62f).
NEEDS YOU (Alistair): your gallery v3 verdicts; step 2 follows them. Optionally, a yes to redraw the 5 P13 PNGs.
NEXT: step 2 setup (tagged CONFIG, gate_entry callers, the restore, the joint fits, D103 validation), each sbatch on your yes.
