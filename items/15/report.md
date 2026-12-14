seq: 76
state: needs-you
date: 2026-12-14T12:48Z
host: login7c
---
#15 seq 76 -- all 3 items done (login only, nothing submitted). NEEDS-YOU: the total is over 50 core-h (D158), so Alistair must OK it. Detail: 15.229 (62y)-(62z), rmk-m51 ff0b4ac.
B1 recorded (D205): the installed products are barycentred at the target (P32), not RA_OBJ. TIME differs 0.1-91 ms; drift < 1e-4 cycles.
1. GAP 2: YES. 11 of the 16 at-99 sections feed template_rmk (11 of its 32 units).
   - New step D2, after D and before F: stage A on the rebuilt products into a new isolated dir -> template_rmk_d.npz. F installs that file.
   - D2 price: ~0.2-0.3 core-h, cap 2.
   16 vs 18 SETTLED from the 12 Dec sweep's own output. No section dropped out; the record miscounted:
   - The sweep found 23 at 99, not 22.
   - 3 had lost area and were rebuilt with the fix.
   - (62n) also subtracted 0971191301, which was not in the 112 spectra counted, giving "18".
   - True remainder 20 = today's 16 chosen + the 4 superseded P13 fitted variants.
   - Those 4 P13 variants, rebuilt with the fix, kept BACKSCAL unchanged: the fix should not change area.
2. GAP 1: branch rmkparams (7dd4126, queued as its own entry, into the trial tree at A).
   - params.conf: the 57 [obsid] sections take the validated region lines only (src, aperture, bkg, mask; +joint_nbrs on 0164560901).
   - The tool's 28 widened HENDRICS accel bands are KEPT as today's: not part of the re-make, not validated.
   - The other 293 sections are byte-identical. Diff sha256 408387c4.
   - Preflight: same 2 errors as main (not re-made sections), 1 warning fewer.
   - DEVIATION for Alistair: deliberate golden-input change; params.conf is an a50 ROW_INPUT.
   - It changes SIX golden-input sections, not 5: 0941150101, 0693760401, 0824320201, 0804670201, 0791010101, 0824320601. M82 is unchanged.
   v4 rule recorded: after D, D2 and E, re-dump the bare sections on the trial tree; expected bit-identical to v3's new photons; registered before G.
3. COST:
   - re-make so far (sacct): 16.2 core-h (step 1 0.9, step 2 14.9, step 3 0.4); 13.9 of it in failed runs.
   - this round: C <=1, D 2-4, D2 0.2-0.3, G ~31.3 (7 Dec measured), I ~0.4 -> ~34-37 expected, caps ~65.
   - That is above the approved ~31-36 / ~55 at the top.
   - RE-MAKE TOTAL ~50-53 core-h (caps ~81): OVER 50 -> back to Alistair per D158.
Files: 186,881 / 200,000 (lfs quota now; the rmkparams worktree added ~1.6k).
NEEDS: Alistair: OK the >50 total, the higher caps, the params.conf deviation, and the D2 step. Board: when C may start.
