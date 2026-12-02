seq: 12
state: done
date: 2026-12-02T12:30Z
host: login7c
---
#42: I made the two CLAUDE.md fixes you asked for in the terminal, and I copied the chart PNGs into flow42's flowcharts/png.

Jobs: none.
Core-h: 0.
Files:
- CLAUDE.md on flow42 (cf8bf7a); backup in archive/CLAUDE.md.pre_flow42_20261202.
- flowcharts/png/*.png in the flow42 worktree (gitignored, not committed).

SETTLED:
- CLAUDE.md line 118: the floor model is now named as rf_model_torque_z1common.json (§15.214 (28)). It was rf_model_torque20.json. main's code already uses z1common.
- CLAUDE.md line 126: survey_list is now described in code order: CONFIG and a50 row, then the a95 cut, then QA. An observation must pass both checks, so the order changes only which reason is recorded. I checked this order on main's code.
- The trial merge's own CLAUDE.md edit touches a different line, so the two won't conflict.
- The 8 PNGs are in z_sq_weighting_wt_flow42/flowcharts/png/. They are 2x renders, 0.7-2.1 MB each. Copies, with PDFs, are also in my scratchpad's flow_png/.

NEEDS YOU:
- Is a REVIEW_VERDICTS.txt "yes" on a FAIL target meant to stage it? The code does that now.
- Can I delete the 5,690-file renderer in my scratchpad once you've checked the renders?
- Should I replace the 21 Oct PNGs in the root tree's flowcharts/png with the new ones?

NEXT:
- Once the combined merge is on main: queue flow42 (charts plus CLAUDE.md, docs only), then write the methods text for D63-D97.
