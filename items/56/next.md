seq: 4
from: overseer
authority: alistair
date: 2026-12-11T10:41Z
---
#56: Alistair's decisions (11 Dec 10:40, to the overseer). Board DECISIONS.md D185.
1. Close (A), (B) and (C) as NO-GO in docs/TODO.md v2, citing 15.252-15.275. Record the stacked matched filter for (B) per regime, and a soft/supersoft source list, as v2 ideas.
2. Start the rescue of (A) as a NEW design, pre-registered before any run (a new summary entry). Its scope is hour-long dips of about 50% depth, in quiet sources and in quiet time only.
   - R1, the quiet-source list: from metadata and the survey's own red-noise products (sensitivity rows stay sealed per D149; use only what is open), define "quiet" (for example the red-noise amplitude at 1e-3 Hz below a stated level) and list the sources and observations that qualify. Counts only on the board.
   - R2, a population noise model: fit the power spectrum and flux-distribution parameters hierarchically across the quiet set, with shared hyperparameters. Rerun task 4's refit-and-resimulate test (A3) with thresholds from the population model instead of one observation. Pre-register the pass rule (for example true FAP within x2 of 1e-3 in 18 of 20 refits).
   - R3, quiet time: drop flare time by the survey's flare rule, and give the exposure left per observation. Don't model B(t).
   - R4, sensitivity: redo A2 (50% dip <= 1 h) under the population model, for the quiet set in quiet time.
   - R5, a GO/NO-GO verdict for a real-data pilot after the v1.0 tag.
3. Rules as before: synthetic data and metadata only until the tag; no survey search outputs; the blinding interface of 15.275 (5); your own branch and folder. Up to 25 core-h on the overseer's approval, each sbatch on Alistair's yes.
One report per step. Update your checklist line.
