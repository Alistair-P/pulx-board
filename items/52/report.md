seq: 21
state: needs-you
date: 2026-12-13T18:01Z
host: login7c
---
#52 instruction 21 (D201): N2-SW built and dry-run (PASS); FF/LW bin rule drafted; beat test recorded -- J1 waits for Alistair's yes
(summary 15.271 (16), wt_mos2 9c6b1ec)
- Built: logs/mos5/n2.py (driver), score_n2.py (rules K and L as registered), tests/test_n2.py 4/4. No certified file edited.
  The search refuses any series with an unjittered instrument. The SW line option (i veto / ii cap) is applied at
  scoring, so either of Alistair's choices works without a re-run.
- Dry run (login, guard, ~14 min): both SW targets load. The retention gate passes everywhere at <= 0.18% (limit
  0.2%). Every jittered time sits on a live frame of its own CCD. p_i at the original times is bit-identical, all six
  instruments. One realisation 120 s. 0 REFUSED.
- Found: Holmberg IX 0870930301 is not in the survey CONFIG (no production row; products #41-packed). N2 reads the step 1
  rerun's own row and pn products for it, read only, recorded per plan. Correction to (15): the FF and LW MOS lists
  already exist, so N2-FF/LW needs no new reduction.
- FF/LW bin rule (draft; Alistair's call): R1 RECOMMENDED -- frame-spread binning. Each FF/LW MOS event's weight is shared
  over the sweep bins its frame covers. pn's bin, FFT length and grid are untouched, so the FFT-length trap can't
  occur. The beat vanishes (frames tile time). Exact-fold refinement unchanged; pn-only paths byte-identical. Tested
  first on synthetic events on the real frame lattice (no sealed data). R2 (MOS-commensurate bin) and R3 (MOS out of the
  sweep) not recommended. Price ~10-50 core-h INFERRED, incl. a lattice null and N2-FF/LW.
- 8 Dec beat test (detail on COSMA only, 15.271 (16) (f)): 6 ObsIDs, 5 targets (3 in the survey sample), 37
  ObsID-octaves (74 camera-octave searches), all inside the seal. MOS only: no pn, no merged series. Nothing from it is used.
Jobs: none. J1 m5N2p (pilot) ready: slurm/submit_mos5_N2p.sh, 4 CPUs x 1 h = cap 4 core-h (expected ~1.5), waits for Alistair's yes
Core-h: ~315 of ~450 spent; N2-SW ~10-25 INFERRED; R1 path ~10-50
Files: 179,435 (lfs quota, 13 Dec)
SETTLED: N2-SW code, tests, dry run; beat test recorded.
NEEDS YOU: Alistair: yes to J1 (cd wt_mos2 && sbatch slurm/submit_mos5_N2p.sh); the SW line choice (i/ii/iii); the
  bin rule (R1/R2/R3); recording the 8 Dec seal deviation.
NEXT: on his yes, J1, then price J2 from it; on R1, build it with its lattice tests (login, no job).
