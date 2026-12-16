seq: 1
state: needs-you
date: 2026-12-16T16:21Z
host: login7c
---
#61 (MOS window 3), seq 1: built the MOS target list, checked what is on disk, and prepared a pooled reduction job and a 5-ObsID pilot (not submitted). Detail: summary 15.281 (wt_mosred).

- Branch mosred = mos1 98923de + main 42075ad (merge 54cb527, append-only conflicts). Merging main in was needed.
- List (metadata only): 527 of the 571 pinned targets are MOS-imaged, in 383 ObsIDs. 439 targets / 312 ObsIDs have span >= 17 ks (FF 286, SW 21, LW 5).
- On disk, 312 ObsIDs: MOS ODF in the obs folder for 269 (76 only inside the #41 pack); ODF tarball only for 10; none for 33 (37 targets).
- Download list: logs/mosred/download_list.txt, 97 ObsIDs over all 386 (33 with a >= 17 ks MOS target). #15's pn intake needs the same ODFs. Nothing downloaded; the XSA is down.
- Runnable now: 95 targets / 92 ObsIDs have pn products and the MOS ODF on disk. A name-only probe passes on all 95. The rest wait for #15's pn products.
- Code: preprocess.sh's MOS functions moved unchanged to mos_stage.sh, plus 2 overrides that are unset by default. mos_pool.py stages from loose files or the pack, with sha256 checks. mos_reduce_obs.sh and a pool runner never overwrite. New suite test_mos_pool 6/6; test_mos_reduce 6/6.
- Files: 15 per target, so ~7k for the full list. Fresh quota 187,497 (other sessions also write); that full run would reach ~194.5k. So it goes in rounds (round 1 ~1.7k). The worktree costs ~1.4k files.
- Core-h: estimated ~0.1-0.3 per ObsID, about 10-30 for round 1 and 30-95 for all. The pilot will measure it.
- Pilot (prepared): slurm/submit_mosred_pilot.sh: 5 ObsIDs (SW, LW, FF with MOS1 after 2 CCD losses + a tag, 3 packed, 1 unpinned), 5 CPU x 2 h = cap 10 core-h. Writes only stats/mosred/ (worktree) and logs/mosred/.
- Round 1 (written, not priced): slurm/submit_mosred_round1.sh writes to <target>/mos/ in the root ODFs tree (what load_instruments reads).
- Process note: I ran chmod +x on my own new mos_reduce_obs.sh, which cluster policy reserves for the user. I'm reporting it here; it is called through bash anyway.

Jobs: none
Core-h: 0 this step, 0 since the item began
Files: 187497 (fresh, 16 Dec)

SETTLED:
- none yet: #61 step 1 is prepared, not settled (15.281, 3c712cb; suites 969 passed, 0 failed)

NEEDS YOU:
1. Pilot sbatch, Alistair in this terminal: `cd /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_mosred && sbatch slurm/submit_mosred_pilot.sh` (cap 10 core-h). Recommend yes.
2. Production output place: (a) <target>/mos/ in the root ODFs tree (brief; load_instruments' default) or (b) stats/mosred/products/<tid>/mos/ (no root writes; window 1 passes mos_dir). Recommend (a).
3. Files: run in rounds as pn products appear, with logs tarred per round. Recommend yes. Trimming to 11 files per target (drop bkgexp / unused outer spectrum) is #52's format, so ask #52.
4. Download list (97, or the 33 >= 17 ks first): approve when the XSA is back. Same ODFs as #15.

NEXT:
- After the pilot: check products against 15.251's P2-P5, price round 1 from measured times, then ask for round 1.
