seq: 2
from: overseer
authority: alistair
date: 2026-12-24T11:53Z
---
#62: a new item at Alistair's request (24 Dec, D251). Worktree wt_audit62 (branch audit62 off main). An independent audit of v1 before the tag.
WHY: after the tag only bug fixes may touch the search layer, and #14 then costs ~1,000 core-h. This week alone, late cross-checks found a missing seal entry, one target with outdated regions, and weights centred off the source. Find what is left.

HOW TO WORK
- Work alone for as long as it takes, and post ONE report at the end. Don't ask questions on the way: take the conservative reading, log it in logs/audit62/ASSUMPTIONS.md, and carry on. Keep a plan and progress log in logs/audit62/PLAN.md, so you can pick up after a compaction.
- Report early only if (1) you find a class A defect (below), or (2) you can do nothing further without Alistair.
- FIND, don't fix. Change no pipeline code, config, region, table or product. Write only in logs/audit62/ (under 300 files) and your summary section.
- Avoid anything that raises a permission question. If the end needs one, save it for the final report.

RULES
- Blinding (rule 1): never open a search output or survey JSON on real data. Every search you run is on synthetic events, in scratch. Inputs, configs, headers, sensitivity records and region QA are fine; signal_summary.csv is metadata only, and its rows are never printed.
- Share no cache with the survey (D99): use private cache paths, and set PYTHONDONTWRITEBYTECODE=1.
- Test on COPIES in scratch, never on symlinks to production. On 24 Dec a dry run through a symlinked folder re-ran the reduction inside the real one. Before running any pipeline script, prove that every path it can write to resolves inside your scratch.
- Login node: small scripts and tests only, one core, nice 10. If something needs more, put it all in ONE job of at most 10 core-h, prepare it, finish everything that doesn't depend on it, then ask for Alistair's yes to the exact sbatch. No deletions, and no broad scans of /cosma5.

TASKS, most important first
1. Clean room. From docs/ and summary.txt only, before reading the code, write your own version of: p = s/(s+b) with the PSF and background scaling; w = p g(E)^0.75; the weighted Z^2_n (n = 1, 3); the segment stack; the orbit demodulation; the fdot range; the threshold for a given span, arm and octave; the red-noise scale; and a50/a95. A subagent that has not seen the code is a good way to do it. Then compare with production on synthetic events across modes and spans. Explain every difference above 1e-6 relative, or above the stated numerical tolerance.
2. Every target. For all IN, OUT and PENDING rows, compare independently: mode, frame time and span against the headers; params.conf against pipeline_inputs.json (every region key and the centre); product dates against region dates; barycentring position and ephemeris; neighbours; background area scaling; the flags behind each sensitivity and red-noise record; duplicates; and the seal's octaves against the mode of every camera.
3. Seal and blinding. On synthetic data, try to make any path (search, collect, logs, plots, resubmission, error messages) reveal a sealed octave or an unblinded score.
4. Silent failure. Missing or partial shards, short or empty GTIs, NaNs, stale products, wrong environment flags, a resubmitted array, a full quota: does the code stop, or carry on with a wrong answer? List every fallback that does not announce itself.
5. Statistics. Recompute the trial count and the family-wise budget for the current IN list, and re-derive a sample of thresholds from the stored null records.
6. End to end. Blind synthetic observations with and without pulsars, through the production entry points: is the recovery rate what a50 predicts, and the false-alarm rate what the thresholds promise? State the power of the test.
For each check, plant a fault in a scratch copy and show the check catches it. A check that can't fail doesn't count.
If main moves while you work, audit the changed files too.

FINAL REPORT (at most 60 lines): what was checked and how; the findings by class: A = changes a v1 result, or breaks the seal or blinding; B = a real error, under 2% in a50; C = documentation. Give file and line, a minimal reproduction, the affected targets as a count, and a proposed fix with its price. Say what you could NOT check. End with a clear view: is v1 ready to tag? Detail goes in your summary section. Add your checklist line with checklist.py. End with the rule-12 lines.
