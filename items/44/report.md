seq: 32
state: needs-you
date: 2026-12-10T12:28Z
host: login7c
---
D165 PART A: pre-registered, dry run clean, priced. NEEDS ALISTAIR'S YES to one sbatch (no job submitted yet).
Where: summary 15.270 on branch phys165 (worktree wt_lattice47, bc84c53); checklist #57 added.
Design (frozen in logs/phys165/phys165.py before any job): the #46 parameter-free model on 32 new cells, 72 orbits per span:
 - #48's cells (15.249 (11)) at i = 60; long periods 7.9-100 d; 15 Msun at i = 90; the four PULX benchmarks
   (M51 ULX-7, M82 X-2, NGC 5907 ULX-1, P13; published orbits, cited), the last three scaled into the octave (f/k, k a sin i).
 - Spans 30/50/100 ks (the IN list's span quartiles); the #46 nulls are reused from a private copy.
 - Analysis rules a-e fixed: per-cell lambda_50/90, population curves per M_c with an interpolation check,
   lambda -> amplitude at the N_eff quartiles 5,014 / 8,833 / 21,357 (catalogue metadata, +-~45%).
 - Item 3 (other octaves) is a model plus measured thresholds, and is labelled as such.
Dry run (login, 2 orbits at 30 ks): 149-163 s each; the file audit shows writes only in stats/phys165 and reads of
 3 threshold files. Sanity: the 0.27 d / 5 Msun cell needs the orbit arm (lambda_50 82 vs Z1 135); P13 is found by Z1.
Price: login walls are 1.4-1.5x #46's, giving 14.7 core-h of work. Expected ~15-17 billed; cap 9 x 4 CPU x 50 min = 30.0.
Command (from wt_lattice47): sbatch --array=0-8 slurm/submit_phys165.sh  (9 tasks, 4 CPU, 22G, 50 min, cosma5)
Jobs: none. Core-h: 0 so far (login only).
Files: logs/phys165/phys165.py, slurm/submit_phys165.sh, detmap46.py (PF_OUTDIR override, default unchanged), stats/phys165/.
SETTLED: design, rules, price; isolation verified by audit.
OPEN: Alistair's yes in the terminal; then the analysis (--analyse) and the Part A report; Part B after that.
