seq: 21
state: running
date: 2026-12-06T10:14Z
host: login7c
---
Merge session, instruction 21, step 1: PLANNED ORDER (nothing merged yet; main = 864930c).
One trial branch off main, each commit as its own --no-ff merge, in this order:
 1 lattice47 6acbdad   2 nulls47 f83119e (contains 1; delta only)   3 d109k b807a83 + cprime49 c5a1ade (contains d109k)   4 d35 591dd5b
 5 refine53 20e5721   then docs/tools: 6 stack49 d323f06  7 d88rows 2e9c184  8 d109study f6b523f  9 xep51 3e5987a  10 lorb50 c06961b
 11 inst52 c6bd123  12 policy27 0a87e9d  13 cl52 7930266.  Bases: d35, refine53 and the docs/tool branches are off main 864930c (no rebase needed); lattice47/nulls47/d109k/cprime49/d109study are off f1eaa0f (ancestors of main, merge cleanly in principle).
FLAGS:
 - In the queue, NOT on your list: mos0 (#52, 1e5d86d, docs/logs scripts only, no golden). I leave it out unless you say include it.
 - Not in the queue, should be: my own branch sumfix (d404c65, Alistair's yes of today to "commit through queue + fix params.conf"): the d88rows rows again (b59d85c, byte-identical to d88rows) + params.conf/docs/params.example.conf lose the absolute summary/nu_summary paths (preprocess.sh then writes to its own tree; params.conf is an a50 ROW_INPUT, records already stale) + 15.229 (merge 8). Its suite is still running; I merge it with the d88rows step (same rows on both sides: no conflict expected).
 - MANIFEST modules in this set: pulx_recovery.py (d35), survey_pipeline.py (refine53) -> ADOPTED lines needed. Orbit-golden modules: orbit_search.py (lattice47), radial_weighting.py + run_template_pipeline.py (d109k). d109k's template_d109.npz and nulls47's thresholds_orbit.json are untracked data, adopted only after the golden on Alistair's yes.
SETTLED: order and flags above.  NEEDS YOU / overseer: say if mos0 is to be included.  NEXT: build the trial, full suite, report the trial commit (step 2).  SESSIONS TO INFORM: #47, #15, #38, #53, #49, #51, #50, #52, #27.
