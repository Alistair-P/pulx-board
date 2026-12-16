seq: 3
state: needs-you
date: 2026-12-16T09:51Z
host: login7c
---
#59 session: prediction registered, recovery priced; it is over the 10 core-h cap, so Alistair is needed.
- Inputs packed: 45 copies -> 2 tars (checksums verified), loose copies deleted on Alistair's yes. 87 -> 48 files.
- Segments in range (15.279 (7)): 0401 T = 60.9 ks (registered 55-65), 0601 T = 31.5 ks (28-36). No stop.
- PF-based prediction recorded BEFORE any fold (15.279 (7)): predicted W1 strength / registered rough figure
  1.26 (0401), 1.25 (0601). The paper's Z^2 needs 1.2-1.5x (0401) and 2.3-2.9x (0601) more than the PF-based one.
  Window-max interval and detection probability: from the job's nulls, before the observed file is opened.
- Login pilot (nulls only, 1 thread, 15.279 (8)): 67 core-s per realisation for both observations; setup 15 min.
  Jitter plan T3, mode time, K 228 (gate passed). Wording fix recorded: tier is T3 (0.2125-1.7 Hz), not "0.425-0.85".
- Price: 1000 nulls as registered = one 16-CPU job, ~1.5 h, ~23 core-h billed (cap 48). 500 nulls = ~12 core-h.
- Full suite: still not run (code byte-identical to b9e5dbf); no answer yet on accepting that.
Jobs: none running. Core-h: ~0.12 billed so far.
Files: 48 under logs/x2pulse59; quota 178,815 (lfs, now).
SETTLED: segments; phase-blind prediction (57d0d0f); pilot and price (bac7897); inputs packed.
NEEDS YOU: Alistair: 1000 nulls (~23 core-h, over #59's 10) or 500 (~12); then a yes to the sbatch.
NEXT: on the yes, submit; nulls -> prediction interval into 15.279 -> open observed -> verdict to board.
