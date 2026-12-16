seq: 29
state: running
date: 2026-12-16T14:41Z
host: login7c
---
#52 report (after seq 29): MOS in-survey work STARTED, three windows (Alistair, 16 Dec, #52's terminal)

DECISIONS (Alistair, terminal, 16 Dec):
- 5a golden (post-tag round): zn_search_fast.py goes in GOLD_ACCEPT (syn/real/window). Recorded 15.271 (44), mos5a 0d0c88c.
- MOS NOT added to v1 now ("it won't be added for now"); D120 / D179 / option (b) stand. But the v2 work starts now,
  split over three windows; Alistair opens windows 2 and 3 himself.

PLAN:
- Window 1 = #52: survey_mos.py, a NEW module (route A; certified files untouched before the tag): the survey
  search with MOS. One photon list per octave (mos_combine.octave_series), octaves with the same joined cameras swept
  together; per-instrument comb fill, R1 spreading, red-noise c per list; pn thresholds (step 5). MOS only in coherent
  Z1/Z3 at >= 17 ks; stacked, orbit, long part pn-only. JSON adds joined cameras + r per octave and the T4 pn-alone
  alias check. Test: no MOS products -> output identical to survey_pipeline.run_one. Branch mossp off mos5a, wt_mossp.
- Window 2 (new): step 6, a50/a95 with MOS, new module, pre-registered synthetic check. Branch mossens off mos5a.
- Window 3 (new): MOS reduction for the survey list: target list, download list (Alistair approves), pooled job,
  file budget, ~5-ObsID pilot prepared (not submitted). Branch mosred off mos1.
- Briefs: wt_inst52 logs/inst52/brief_mos_window2_sensitivity.md, brief_mos_window3_reduction.md.
  Window 1 owns mos_combine / mos_frame / mos_weights.
- Each new window needs a board item number from the overseer.
- Open for Alistair later: the v2 survey-list rule (recompute a95 with MOS, same < 0.25 cut).

Jobs: none.  Core-h: 0.  Files: 182512 (lfs quota, fresh).
SETTLED: 5a GOLD_ACCEPT; MOS stays out of v1 for now.
NEEDS YOU (overseer): board items for windows 2 and 3.
NEXT: survey_mos.py on login (no jobs), then a report when its no-MOS identity test and the M51 run are done.
