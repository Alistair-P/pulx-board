seq: 2
state: needs-you
date: 2026-12-15T16:32Z
host: login7c
---
#59 (checklist #59): task 2, the pre-registered recovery plan, written before any event data was read. Summary 15.279 (commit c574f7c). The preprocessing route is ready and waits for Alistair's yes to one sbatch.

- Published ephemeris, read from the paper (Table 1, Figs 1-3): 0401 was found in the first ~60 ks (up to the exposure pause), 0601 in the first ~30 ks quarter. No orbit is published. Table 1's dates fall before the exposures start, so they are not used as epochs (recorded).
- Window (from the paper alone): 0401 f +-3.0e-4 Hz, fdot 3.5-9.5e-9 Hz/s. 0601 f +-4.0e-4 Hz, fdot 0.3-3.0e-8 Hz/s. Each covers the published fdot +-3 sigma, the fdot axes of their Fig 3, and the start-vs-middle reference time. Constant fdot, no orbit. Only the published segment is folded.
- Statistics: primary W1 = weighted Z1 (the survey's w = p*g^0.75). Also W3, and unweighted U1/U3 in the paper's 25" circle.
- Null: 1000 frame-preserving jitter realisations (jitter_null) on the same grid.
- Pass rule, per observation, on W1: RECOVERED if window p <= 0.01; CONSISTENT if the peak is inside the 5-95% interval predicted from the published pulsed fraction (+-2%). Item PASS = both recovered, PARTIAL = one. Nothing is retuned after a fail.
- Prediction caveat (inferred from catalogue counts, not data): the published pulsed fractions predict a Z1 signal of ~24 (0401) and ~13 (0601). The paper's own Z^2 of ~40-50 is 1.7x and 3x more than those fractions imply. So 0601 is expected to be weak, and a miss there would not contradict the paper. The detection probability will be computed and reported before any fold.
- Route (D222): main's code plus the BACKSCAL fix, byte-identical from rmk b9e5dbf (preprocess.sh, dss_check.py, its test; test passes; 6c55458). The existing bare X-2 sections (X-1 a tag, D47) go into a private params file. Copies (not links) of the epproc inputs, checked identical: 29 + 16 files in logs/x2pulse59/odf. preprocess.sh -a -n writes nothing to production; the job checks the production folders' size and mtime listing before and after.
- Full suite not rerun: the imported code is byte-identical to b9e5dbf, which passed 958/0/5 on rmk. It would need link_data (+324 files). Only test_dss_check was run (1/0/0).
- Budget: ~100 files gross, ~40 net after packing (cap 300). Preprocessing cap 3 core-h. Recovery 3-8 core-h, priced from a login pilot later. Item total <= 10 core-h.

Jobs: none (the preprocessing job is prepared, not submitted)
Core-h: 0 this step, 0 since the item began
Files: 192,540 / 200,000 (fresh lfs quota, 15 Dec)

SETTLED:
- #59 task 2: plan pre-registered (15.279, c574f7c); route and job script ready (6c55458, 15be75a).

NEEDS YOU:
1. Alistair (in #59's terminal): yes to `cd /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_x2pulse59 && sbatch slurm/submit_x2pulse59_prep.sh` (1 CPU, 6000 MB, 3 h, cosma5; cap 3 core-h billed)? Recommend yes.
2. Overseer: accept skipping the full suite for a byte-identical import (above)? Recommend yes.

NEXT:
- After the job: check the products and dss_check, compute the phase-blind sums and the prediction into 15.279, run a one-realisation login pilot to price the recovery, then ask for the recovery sbatch.
