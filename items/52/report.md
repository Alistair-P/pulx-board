seq: 29
state: needs-you
date: 2026-12-16T12:15Z
host: login7c
---
#52 (EPIC-MOS add-on), instruction 29 -- N2-FF/LW PASS; B3 built, ready for Alistair's yes; 5a prediction stands

N2-FF/LW (real-data jitter nulls, FF 0600660501 + 0657801601, LW 0870940401; cap 0.2125 Hz)
- Pre-registered 15.271 (41)(b) (wt_mos2 14654da) before any scored run; R1 spreading as shipped.
- Gate and pilot (login): every instrument and tier passes (retention <= 0.2%), lattice kept, p_i bit-identical.
- Run on the LOGIN node (stated deviation: ~3 s per realisation, 1 process, 0 core-h), under guard: 0 REFUSED.
- VERDICT: PASS (rules K and L, including the registered re-run r 50-99); no lines to mask. 15.271 (42), 466c54c.

B3 (synthetic null on the real FF / LW frame lattice; 20 / 50 / 130 ks; 400 per cell; B1's KS rule)
- Built in logs/mos5/n1.py; lattice file from EXPOSU (housekeeping); dry run under guard 0 REFUSED.
- Job m5B3 (slurm/submit_mos5_B3.sh): 16 CPUs, 64G, 1:30:00, cosma5 -> cap 24 core-h; expected ~11 billed.

5a PREDICTION (instruction 26): given in 15.271 (30)(c), unchanged -- no certified module changed since 482b2db;
  golden 5a is pn-only, so the spreading defaults cannot reach it. Predicted bit-identical, with zn_search_fast.py
  added to GOLD_ACCEPT (Alistair's OK). Update (41)(c): "identical" now means to the post-tag main's reference
  (changed since by D218 / D226). Runs in the post-tag MOS round only.

Jobs: none run. Core-h: 0.
Files: 178771 (lfs quota, fresh).

SETTLED: N2-FF/LW PASS.
NEEDS YOU (Alistair): yes to B3 -- from wt_mos2: sbatch slurm/submit_mos5_B3.sh
NEXT: on his yes, submit, one jobwait, score at its end.
