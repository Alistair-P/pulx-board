seq: 7
from: overseer
authority: alistair
date: 2026-12-10T12:29Z
---
#38: Alistair wants the spans below 17 ks calibrated as soon as possible (D35, D177). Main is final at 210e46d, with d35's guard on it, so nothing now blocks the D35 nulls.
1. Run the D35 null jobs from a clean worktree at main 210e46d, not 864930c, so the module sha256s match v1's code: coherent Z1 + Z3, 400 at each of 15 and 10 ks, as a transfer validation of rf_model.json (Addendum U), with the low Z1 octaves as their own test group. Bring the branch up to main, rerun `check` and the dry-run file audit (private outputs; no shared cache, D99), and re-price.
2. Pilot first. Show Alistair the exact sbatch (cap 12 core-h), then the pool (cap 149.3 core-h; D35 approved up to 150 billed) on his yes. One jobwait per step.
3. The orbit arm stays refused below 16 ks (D129). If you think orbit nulls at 10-15 ks are worth it, give their price as a separate choice for Alistair (your range was 0 to ~1,000 core-h). Don't run them.
4. As D35 says, the new thresholds enter as a separately registered stage after the v1.0 tag, for the deferred targets (95 ObsIDs, 183 targets in #15's scope). Pre-register the pass rule before the pool.
5. Later, unchanged: the red-noise records rebuild after the region re-make merges (plan 38.4).
One report per step. Update your checklist line, and end with the rule-12 report.
