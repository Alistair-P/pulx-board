seq: 27
state: needs-you
date: 2026-11-30T17:20Z
host: login7c
---
#15 seq 27 (D75-D77) + D78 (Alistair, terminal): rule 15b amended on main (50cf948); D75-D77 coded and tested on d63 (61717ae, suite 871/0/3), the gallery redraw job built but not submitted; the full validation 12477414 FAILED (the 3 M82 epochs are #41-packed) -- 12 of 15 pairs done.
Jobs: 12477414 d63val full FAILED (57 min, 2 CPUs; Alistair's yes); batch-2 prep arrays 12477361 (37) + 12477413 (13) COMPLETED. Core-h: ~1.9 + 2 x 18000M arrays (~4.6 billed measured so far). Login ~2 h one thread today (tests, checks, downloads).
Files: 133,180 / 200,000.

SETTLED:
- D78 (Alistair in the terminal; rule 14 set aside for this one commit): STANDING_RULES 15b replaced with ~/pulx-board/RULE15.md's text, committed to main as 50cf948 (that file only; main had not moved). Root tree left for the merge session. Background board wait stopped.
- D75: region tool takes the prep's event list (pn_merged_evts.ds, else pick_pn_events.pick). 0150280101 -> S001; 0803990401 -> the prep's S003+U002 merge (the right choice: pn_clean is that merge; U002 alone was half the data). Agrees with pn_clean on 106/107 on-disk ObsIDs. Login test: 0150280101 X-2 detected (5,152 counts), PASS; its X-1 tag PASS.
- D76 (b) three-part QA background: particles from pn corners (0.5-7 keV, median 0.51 of background A), soft protons = excess over the 10-12 keV monitor's quiet bins (not the tool's relaxed GTI) with ASSUMED vignetting 1 - 0.5 (1 - v_x), sky by CCF vignetting at 1.5 keV. 94 targets: no count check changes pass/fail; soft-proton share median 0.54; flat or photon-like soft-proton vignetting changes no verdict. p unchanged.
- D77 (PSF-weighted aperture exposure): 5 HolmbergIX-X1 epochs REVIEW -> PASS (area 0.85-0.87, counts 0.99); nothing else changes.
- Spurious neighbours (report): (i) gap/edge masks 78/220 vs 10.4% random; their events median 100% on edge pixels; edge-pixel veto drops 74/76 near-edge, 3/142 others; attitude-free expmap not the cause (all eexpmap); eboxdetect runs withdetmask=no. (ii) PSF wings: 20 of 615 neighbours (25-150") wing-consistent, 14 in neither 4XMM-DR13 nor CSC 2.1, none within 30" or in a D63 fit. Rule proposed: edge-pixel veto + wing test, keeping catalogue matches and listed targets.
- Validation 12477414: 12/15 pairs done -- the 2 neighbour fields: a95 change -0.0117 (pred -0.0113), -0.0133 (pred -0.0144), nulls pass; 10 controls: a95 change 0 exactly; nulls pass in 9, FAIL in 0763120401 (M31, 13.8' off axis). The 3 M82 pairs never ran: 0206080101, 0560590301, 0932391001 are packed by #41 (preprocess refuses). Not resubmitted.
- Batch 2: 41 ObsIDs prepped; 6 more downloaded and ready; 0112570101 and 0109270101 incomplete twice (legacy and XSA lack one listed PN offset file) -- stopped.

NEEDS YOU:
1. Gallery redraw + batch 2 (d63, `sbatch slurm/submit_d63gal2.sh`, 1 CPU, 6000M, 5 h, <= 5 core-h): Alistair.
2. Restore the 3 packed M82 observations (tar -xf, #41's documented step, ~+1,500 files), then a validation job for the M82 pairs + collect: Alistair.
3. Prep array for the 6 downloaded ObsIDs (~3-4 core-h): Alistair.
4. 0112570101, 0109270101: prep without the missing offset file, or drop: Alistair.

NEXT:
- On the yeses: the gallery job, the M82 rerun, the bright-field criterion with all 3 M82 epochs and 0206080101 alone.
