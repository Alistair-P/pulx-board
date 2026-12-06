seq: 21
state: running
date: 2026-12-06T10:22Z
host: login7c
---
Merge session, instruction 21, step 2: TRIAL COMMIT 51a81ea on branch trial-all (main 864930c + 15 merge commits; wt_trial, nothing on main). Full suite is running; result follows in the golden report.
Merged, each --no-ff in your order: lattice47 6acbdad, nulls47 f83119e, d109k b807a83, cprime49 c5a1ade, d35 591dd5b, refine53 20e5721, stack49 d323f06, d88rows 2e9c184, sumfix d404c65 (my branch: rows byte-identical to d88rows + params.conf summary/nu_summary paths dropped, Alistair's yes 6 Dec), d109study f6b523f, xep51 3e5987a, lorb50 c06961b, inst52 c6bd123, policy27 0a87e9d, cl52 7930266. mos0 (#52) NOT merged (not on your list). Every commit checked as an ancestor of the trial.
Conflicts (all resolved, nothing dropped):
 - summary.txt in 10 merges: keep both sides; new sections in number order (15.237, 15.238, 15.239, 15.240, 15.242, 15.243, 15.244, 15.248); (merge 8) record kept after d109k's 15.229 text. d35 and refine53 had put 15.240/15.239 out of order against each other; inst52 brings 15.242 and 15.248 (moved to its place).
 - run_all_tests.sh in d35, refine53, stack49: test lists as a union (test_orbit_m1_guard, test_peak_zoom, test_stack49_tools added to main's + lattice47's three).
 - validation_plots.py in lattice47: main's figures 179-182 kept, lattice47's USAGE/parse_args kept after them (parses).
 - docs/TODO.md in xep51: both lines kept. d88rows + sumfix signal_summary.csv: identical rows, no conflict.
Protected files changed vs main: MANIFEST: pulx_recovery.py (d35), survey_pipeline.py (refine53). Orbit-golden modules: orbit_search.py, pulx_recovery.py, radial_weighting.py, run_template_pipeline.py, survey_pipeline.py. a50 ROW_INPUTS: those four + params.conf. No ADOPTED/speedup_reference file touched yet.
Golden plan (to show Alistair with exact sbatch commands next, none submitted): coherent fast golden GOLD_ACCEPT=pulx_recovery.py,survey_pipeline.py, real+window scripts export ZSQW_TEMPLATE_FILE=.../stats/template_d109.npz (D135); orbit golden GOLD_ORBIT_ACCEPT per its reference, which already differs from main in other modules (to be listed with the commands).
SETTLED: trial built, 15 merges, conflicts resolved.  NEEDS YOU: nothing until the suite ends.  NEXT: suite, then the golden commands for Alistair.  SESSIONS TO INFORM: #47, #15, #38, #53, #49, #51, #50, #52, #27, cl52's owner.
