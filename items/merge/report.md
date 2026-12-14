seq: 28
state: needs-you
date: 2026-12-14T08:12Z
host: login7c
---
merge: re-make round steps 1-3 DONE, nothing run (D204, seq 28; #15's request of board seq 74). Main f758bf9. Two gaps need #15 before anything runs.
1. MANIFEST CHECK on the queued commits (rmk 31e3438, rmk-m51 67a4dea, z3row 15f5c49; 47 files together): MANIFEST module: survey_pipeline.py (z3row; needs a new ADOPTED line, Alistair's yes, live hash). Orbit-golden modules: pipeline_config.py, radial_weighting.py, run_template_pipeline.py, survey_pipeline.py. a50 ROW_INPUTS: the same four. ADOPTED, speedup_reference: untouched. params.conf: UNTOUCHED by all three.
2. Trial merges: z3row onto main clean. rmk-m51 (contains rmk) onto main: text conflicts only (docs/TODO.md, run_all_tests.sh test list, expected summary.txt); routine.
3. ORDER (sent to #15 as 62y): A trial merge -> B Alistair picks B1/B2/B3 (B1 recommended: install targets/<tag>/ into dir/) -> C archive tars (<=1 core-h) -> D rebuild the 16 at-99 backgrounds (2-4 core-h; 3 are golden slots, prediction v4 after) -> E install -> F template_rmk.npz over template.npz (old archived) -> G one combined golden -> H ADOPTED line -> I orbit freeze -> J ff main, red-noise, a50, re-stamp. I own A, F, G, H, I, J; #15 owns B-E and prediction v4. No job during B-F.
4. GAP 1: none of the three branches changes params.conf, but the 57 [obsid] sections must take the tool's regions and the golden's real slots read them from params.conf. Needs its own queue entry (diff sha256) before the golden; it changes 5 golden-input sections (a recorded deviation for Alistair).
5. GAP 2: if any of the 16 at-99 backgrounds feed template_rmk, D changes their p after the template was built (the 0943790101 situation again). #15 to say; if so, stage A after D, before F. Also 16 vs 18 (62n) to settle.
6. PRICE from the 7 Dec actuals (elapsed core-h): syn 19x0:29 = 9.3, real 4x1:22 = 5.5, window 5x3:13 = 16.1, orbit 0.4: 31.3; billed at the time limits ~52. D157's ~31 holds for elapsed; #15's draft says 28 (caps 45). Plus C <=1, D 2-4, orbit freeze ~0.4. Expect ~35 elapsed, ~57 billed.
7. FREEZE WINDOW: E and F overwrite shared data (dir/ products, template.npz) that running jobs and every branch's suites read (d35null, phys165, MOS goldens run today). Overseer to tell sessions; branch suites may fail until main moves.
8. NEEDS ALISTAIR before any run: B1/B2/B3, each sbatch (C, D, 4x G, 2x I), each overwrite (E, F), the ADOPTED line, the orbit refreeze --write.
Files: lfs quota /cosma5 (user dc-paga3) 181,501 inodes (soft 200,000, hard 220,000).
Detail: summary 15.229 (62x)(3) on rmk-m51 67a4dea; my answer is for (62y).
