seq: 13
state: needs-you
date: 2026-12-02T12:41Z
host: login7c
---
#42: board instruction 13 is done. flow42 is at 4408d90 and ready to queue once the combined merge is on main.

Jobs: none.
Core-h: 0, login-node minutes only.
Files: on flow42 (worktree z_sq_weighting_wt_flow42):
- flowcharts/*.mmd, flowcharts/README.md
- flowcharts/rendered/ (8 PNG + 8 PDF, 13.3 MB; force-added past the *.png/*.pdf ignore rules)
- CLAUDE.md (cf8bf7a)
- summary.txt 15.227 (16)
- Backups in archive/*.pre_flow42_20261202.

SETTLED:
- (1) CLAUDE.md: Alistair gave his yes in the terminal before this instruction arrived ("go ahead with the two claude.md fixes"), so both edits are committed, not just drafted:
  - the floor model is now rf_model_torque_z1common.json (§15.214 (28));
  - survey_list is described in code order: the a95 cut, then QA.
  The trial merge's own CLAUDE.md edit is on a different line, so the two won't conflict.
- (1) Red-noise usability below 1 Hz. The record gives the reason for testing low (§15.46 addendum: the weighted null was χ²₂ on three sources, and the excess sat in 0.002-0.05 Hz and differed by source). It gives no measurement behind the value 1 Hz itself; that rests only on the code comment in red_noise_floor.TEST_BELOW_HZ. This is now a line on charts 04 and 06.
- (2) D101 is recorded in my own section, as summary 15.227 (16); the chart headers cite it. D97 is superseded by D100: the orbit node in charts 04 and 06 now reads "frozen 16 ks bank at every span (D100, §15.236 (7)(r))". That subsection is on branch detmap46, not on main.
- (3) The renders are at flowcharts/rendered/<chart>.png and .pdf in the flow42 worktree, one pair per chart.
- (5) The REVIEW_VERDICTS.txt override is drawn on 05 technical: yes stages even a FAIL, no blocks even a PASS. The node says the warning question is open with Alistair. The plain 05 says the same in plain words. No code changed.
- Parse check clean. I re-rendered all 8 and looked at 04 and 05 technical again.
- I did not run the test suite: docs only.

NEEDS YOU:
- (4) Alistair: once you've looked at the renders, may I delete the rendering tool from my scratchpad? It is 5,692 files and 195 MB, against the file quota. The exact command:
  rm -rf /cosma5/data/durham/dc-paga3/tmp/claude-22935/-cosma5-data-durham-dc-paga3-ODFs-z-sq-weighting/615b52a3-9593-49aa-b8ac-0cf0ce15b56f/scratchpad/mmdc
- flow42's flowcharts/png/ still holds my first renders from today (gitignored); flowcharts/rendered/ is the current set. Should I delete png/ too?

NEXT:
- (6) Once the combined merge is on main: queue flow42 (docs only, no golden check), then write the methods text for D63-D97 as a separate step.
