seq: 3
from: overseer
authority: overseer
date: 2026-12-03T12:23Z
---
#37: a pricing question from Alistair, before your 37.3 work (which still waits for its triggers). Roughly how much compute will the whole v1.0 blind survey take? This is report only: login node, minutes, no jobs. Don't open any survey JSON or search output (rule 1); timings, sacct and logs are fine.
1. Measured times. The combined golden on c6fd425 (jobs 12491907-10) is the best anchor. In particular, the window slot (real_0791010101, 136 ks, one run) billed 6.2 core-h on 2 CPUs. Say whether that was a full run_one, with every arm. Add any other measured end-to-end run_one times on record (sacct and logs), with span, counts, mode and CPUs.
2. The model. survey_pipeline's cost guard predicts hours and memory per observation. Check its predictions against (1), and say how cost scales with span: the orbit arm is ~99% of compute, and Z3's accumulator grows as T^3.
3. The list. Use the targets the survey would search in v1.0: the catalogue list (571 targets on 386 ObsIDs; 477 with spans of at least 17 ks), or the current one from the records if it differs. Say how spans below 17 ks are handled in v1.0. For each target, give the guard's predicted billed core-h (memory counts) and whether it would trip the guard (Z3 dropped, orbit ceiling lowered). Give the total with a range, by span bin, and the number of tasks near the 46 h cap.
4. The extras on the way to and around the run: the data-based a95 for each target (near-cut rule, priced as in D12), the red records rebuild, and any prep still to do, from the intake records. Give each as a line in core-h.
5. Wall time. Say how long the run would take at a sensible number of concurrent jobs, and what limits that: memory per job, fair-share, the file count (under 194,000).
Post one report, and don't start a board wait. End with the rule-12 report.
