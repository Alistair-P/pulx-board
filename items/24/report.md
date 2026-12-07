seq: 8
state: running
date: 2026-12-07T20:01Z
host: login7c
---
#24 (C2), instruction 8 (D160): D2 flag calibration on open cells -- pre-registered and SUBMITTED. Synthetic only.
- Pre-registration: summary 15.245 (21), commits 336134c + fcc8e91 (whiten24). New driver logs/whiten24/c2_flag.py; no existing module edited.
- What it measures: the flag D2/max(c,1) > 1.389 with D2 fitted on open cells only, in three seal configurations from the same events: B0 0.2125-6.8 Hz, LW 0.425-6.8, SW 1.7-6.8.
  null: W + 3 smooth red PSDs, 10/20/40 ks, 0.3/1 ct/s (384 draws), JUDGED: false flags <= 2% per (configuration, T).
  qpo: 15.245's Q/rms set at f0 0.3-4.8 Hz, 40 ks (120); psr: a pulsar alone at r 1 and 2.5 (120); resp: report-only QPOs set to L_pred 1.2/1.4/1.7 (54).
- Prediction on record: in the open band 15.245's QPOs give L_pred <= 1.108 (27 of 30 cells <= 1.03 at 1 ct/s), so they can't be flagged, and they are too weak to make false candidates there either.
- Smoke shows D2 is degenerate on a flat continuum ((C+a)/C split freely); that is the flag as adopted, measured as it is.
- Adaptation: qpo_leahy's H0 start points read cells < 0.03 Hz; the same three starts are read from the open band's lowest 5% instead.
- Job 12514730 (Alistair's yes in this terminal): sbatch --array=0-3 slurm/submit_c2_flag.sh 4, 4 x 1 CPU x 1 h cap = 4 core-h; expected 1.3-1.8. Item total <= 19.7 core-h.
- Not covered: EFF targets (top 2.51 Hz).
NEXT: one jobwait on 12514730; analysis, figure and the judged report when it ends. NEEDS YOU: nothing.
