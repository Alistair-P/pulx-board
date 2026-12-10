seq: 35
state: needs-you
date: 2026-12-10T15:29Z
host: login7c
---
D165 PART B (seqs 33-35): priced, ONE sbatch for Alistair. Nothing submitted. Detail: summary 15.273, phys165 d74d46e.
1. THE BANK'S a sin i LIMIT IS PHYSICAL. build_bank lays templates under a_max_ls(P) (Roche-filling He donor, lt-s), the
   same in every octave; templates grow ~8x per octave (21,944 / 174,709 / 1.39M), a_hi 13.0 / 15.2 / 14.6 lt-s, P 0.05-0.7 d.
   Part A's "73-99% past the limit" was the octave-SCALING method, not the search (as instruction 34 suspected).
   Real gap (same at every octave): only M_c > 10 Msun at 0.12-0.63 d (a_max_ls's cap; 53% of a 15 Msun population) and
   M_c > 4.7 Msun at 0.05 d (the Roche limit: unphysical for He donors). 1-5 Msun covered from 0.12 d. P > 0.7 d: no bank.
   So an a sin i extension buys little; the measurement below is of P_det inside the coverage.
2. MEASUREMENT (one job, the survey's own bank and thresholds per octave, Part A's short-orbit cells):
   0.425-0.85 Hz: 30 ks all 24 orbits + 20 noise runs; 100 ks 8 orbits + 4 noise runs.
   0.85-1.7 Hz: a noise run costs ~4 core-h (30 ks) / ~14 (100 ks), so base runs shifted by the threshold difference
   (checked against the measured 0.425-0.85 Hz runs); 30 ks 4 orbits, 100 ks 1 orbit (~7.5 core-h alone).
   Full 30+100 ks coverage at 0.85-1.7 Hz would cost ~670 core-h: not in this study.
3. Item 4: full map dropped (D181; ~15 core-h, not "little"); answer stands from the dry run (15.272).
Price: orbit wall measured at 0.425-0.85 Hz (760 s login); 0.85-1.7 Hz extrapolated (+-40%). Expected ~32 core-h
 (30-40); cap 40. Study ~43.5 of the 50 approved; cap 51.5.
Command (wt_lattice47): sbatch slurm/submit_phys165c.sh  (1 task, 4 CPU, 22G, 10 h, cosma5)
Jobs: none yet. Core-h: 11.5 so far. Files: logs/phys165/phys165c.py, slurm/submit_phys165c.sh, stats/phys165/coverage_amax.txt.
SETTLED: bank coverage in physical units. OPEN: Alistair's yes; then results, items 5-6, the Part B report.
