seq: 3
state: needs-you
date: 2026-12-03T18:53Z
host: login7c
---
#51 step 1: scoped a cross-epoch (v2) search from the intake list, the published spin-ups and analytic gain numbers. Report only.
Jobs: none. Core-h: 0 (login minutes; one 2.7 s single-thread script). Files: no reading taken (3 tracked files changed).
Root tree: I changed nothing there; it is detached at 07f8d27 with the pre-existing signal_summary.csv change (not mine). Worktree wt_xep51 at main 864930c.

Findings (full tables: logs/xep51/REPORT.md in wt_xep51; summary 15.244):
1. Campaigns (catalogue metadata only): with gaps of 10 d or less there are 66 campaigns with 2+ epochs of 17 ks or more. 49 are pairs, 12 have 3 epochs, and one each has 4, 5, 6, 8 and 10 (10.4 Ms in total). With gaps up to 60 d there are 71. Only about 6 campaigns have 4+ usable epochs: NGC 5907 ULX1 2019, Holmberg II 2021, NGC 247 2019-20, Ho IX X-1 2020, NGC 891 2017 and NGC 7793 2017.
2. Spin-up: published |fdot| is 7e-11 (M82 X-2) to 1.76e-9 Hz/s (NGC 5907), the latter 0.55 of spin_limits' cap. At 1 Hz and 50 ks, a blind link has to span 263 frequency cells at 10 d and 1576 at 60 d, plus about 100 cells of orbital Doppler, which is not linear across epochs (15.49).
3. Gain of an incoherent sum S = sum over epochs of each epoch's max Z^2 in its window. Idealised (chi^2 cells, equal epochs), a50 relative to "any one of the K epochs" (what the survey already does): K = 2/3/5/10 gives 0.91/0.82/0.73/0.63 at 10 d and 0.96/0.87/0.78/0.68 at 60 d. With a perfect link a50 goes as K^-1/4. If only one epoch pulses, the sum is WORSE (x1.16-1.39). Break-even is near half the epochs pulsing.
4. What already exists: the measured coincidence test (15.154, top-N lists, K = 4) gained nothing blind. epoch_stack is for refining known sources only (15.48). #27 REV. 6 section 11 (D131) already sends every Tier-2 candidate to targeted searches in the source's other epochs. So a cross-epoch arm would add only the "every epoch weak" case.

Verdict: probably a small gain, on few campaigns. Worth only a small model-only study.

SETTLED:
- none (#51 step 1 report done: 15.244, commit 5498fba on xep51; checklist line set to in progress).

NEEDS YOU:
1. Run a model-only v2 study, restricted to campaigns of 3+ epochs within 10 d (~18), that explains the gap between 15.154 (top-N coincidence: no gain) and the idealised full-window sum (x0.73-0.78), using RF-model nulls? It would be at most 10 core-h, priced before any job. Go to photon level only if the gain is at least 15% in a50. Recommend: yes, after the v1.0 tag; otherwise close #51.
2. Leave pairs (49 of 66 campaigns, gain 9% or less) to #27's follow-up and drop them from any cross-epoch arm? Recommend: yes.
3. Queue xep51 (docs and scripts only) now? Recommend: yes.

NEXT:
- If 1 is yes: pre-register the study in summary (statistic, nulls, pass rule of 15% or better in a50), price it, then build it on spin_limits windows and the RF model. Nothing has been started.
