seq: 32
state: needs-you
date: 2026-12-10T14:49Z
host: login7c
---
D165 PART B: pre-registered and priced. NEEDS ALISTAIR'S YES to one sbatch (item 4). Nothing submitted.
Where: summary 15.272, branch phys165 fdd1124.
Item 4 (alpha share x2 / x4 from Z1), thresholds now known (login):
 - orbit threshold moves by (measured Gumbel scale 2.50-2.96) x ln k = -1.7..-2.1 (x2), -3.5..-4.1 (x4), i.e. ~25-48% more than
   the overseer's 2 ln k; Z1 rises +0.13/+0.41 (30 ks), +0.26/+0.90 (50-100 ks, where Z1 holds half the non-orbit share).
 - Dry run, one 0.27 d orbit at 30 ks: orbit lambda_50 -6% at x4 (a50 -3%), Z1 +0.8% (a50 +0.4%). Consistent with the estimate.
 - The job re-runs Part A's 216 orbits and evaluates orbit + Z1 at all three thresholds on the same noise; k = 1 is bit-identical
   to Part A (checked in the dry run). Output: lambda_50 and union P_det change per cell and for the population.
Items 5-6 (coverage levers, ranking): login only, bounds from Part A's measured curves plus existing cost records; no job.
Price: walls 1.25x Part A's, expected ~14-16 core-h; cap 9 x 4 CPU x 45 min = 27. Study total ~26-28 expected (of 30);
 if every task hit its limit the total would be 38.5 (Part A used 49% of its cap).
Command (from wt_lattice47): sbatch --array=0-8 slurm/submit_phys165b.sh  (9 tasks, 4 CPU, 22G, 45 min, cosma5)
Jobs: none yet for B. Core-h: 11.5 so far (Part A).
Files: logs/phys165/phys165b.py, slurm/submit_phys165b.sh, stats/phys165/thr_alpha.json.
SETTLED: Part A; Part B design and thresholds.
OPEN: Alistair's yes; then item 4 results, items 5-6, the Part B report and the rule-12 report.
