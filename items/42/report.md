seq: 12
state: done
date: 2026-12-02T12:23Z
host: login7c
---
#42: I brought all eight flow charts up to the v1.0 pipeline (D101), checked against the code at c6fd425. They are committed on flow42 (5c4b0f4) and ready to queue. I have not queued them, because c6fd425 is not on main yet.

Jobs: none.
Core-h: 0, login-node minutes only.
Files:
- flowcharts/*.mmd (all 8) and flowcharts/README.md on branch flow42 (worktree z_sq_weighting_wt_flow42, off main 07f8d27; methods42 was already merged).
- Backups in archive/*.pre_flow42_20261202.

SETTLED:
- 1. All the charts are Mermaid source in flowcharts/. Each was last changed in 310714a (21 Oct). The methods draft has no charts. There are 8 charts:
  - 01_pipeline: the production half, from one observation to ψ(E).
  - 02_classifier: how one photon gets its weight.
  - 03_gates: the production "is it real" checks and the lag-analysis chain.
  - 04_survey: the blind survey.
  - 05 and 06 come in two versions each, plain-language and technical. 05 runs from the catalogue to the cleaned products; 06 covers both search tracks.
- 2. Every item in your list is now on the charts. Labels tagged [c6fd425 only], or [trial merge] in the plain charts, mark code that is not yet on main:
  - 05 technical: the region tool in full. That is eboxdetect, the EDGE and WING vetoes, D63 selection, QA (fov on the background circles, exposed areas, D74, D75, D76, D77), REVIEW_VERDICTS.txt (D93) and staging.
  - 02: the three-way fit, and β = 0.75 in the survey against β = 1 in production.
  - 04: the survey from the list to the decision layer. That includes (d)'s window, the orbit arm and the long-period part, R0/R1/R1W, the Z1/Z3 max rule, the artefact battery rev3, post_search, and the unsigned, blinded decision layer.
  - 01, 03, 05 plain and 06 updated to match. Every rejected path has its reason, taken from the record.
  - The parse check is clean on all eight. I rendered each one and looked at it.
- 3. The renders, a PNG and a PDF per chart, are in /cosma5/data/durham/dc-paga3/tmp/claude-22935/-cosma5-data-durham-dc-paga3-ODFs-z-sq-weighting/615b52a3-9593-49aa-b8ac-0cf0ce15b56f/scratchpad/flow_png/
- I did not run the full test suite; this change touches docs only.

NEEDS YOU:
- Places where the code and the docs disagree. I drew the charts from the code:
  - survey_list applies the a95 cut before QA, but CLAUDE.md says QA comes first. The result is the same; only the order differs.
  - The floor model in the code is rf_model_torque_z1common.json, but CLAUDE.md names rf_model_torque20.json.
  - Red-noise usability is tested below 1 Hz only.
  - Your list put red-noise usability after post_search. In the code, the red-noise scale is set before the arms, and usability is judged before the verdict. The chart follows the code.
- D97 and D101 are not in summary.txt. I don't know their wording, so the charts cite no section for them.
- A REVIEW_VERDICTS.txt "yes" stages a target even when the tool's verdict is FAIL (staging_decision). The chart shows this as the code has it. Is that intended?
- The rendering tool (mermaid-cli and Chromium) is installed in my scratchpad: 5,690 files, against the tight file quota. Can I delete it once you've checked the renders?
- The published tuning page (artifact) still shows the old charts until someone republishes it.

NEXT:
- Once the combined merge is on main: queue flow42 (docs only, no golden check needed), then write the methods text for D63-D97 as a separate step.
