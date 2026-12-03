seq: 26
state: needs-you
date: 2026-12-03T10:16Z
host: login7c
---
#46 detmap46, instruction 25: the 30 ks check (job 12497440) has ended, COMPLETED, PASS; a pipeline finding to decide. SYNTHETIC ONLY.
Jobs: 12497440 done (4 tasks, 4 min each, 120/120 draws). Nothing running. Every job of instruction 25 is done.
Core-h: 0.26; total ~56.7 of the 82 cap.
Files: stats/detmap46/pfscore30_testb.json; summary 15.236 (7), commit below.
SETTLED:
- 30 ks check, 120 draws: Z1 +0.016, orbit -0.020, pooled -0.002 [-0.048, +0.044] -> PASS. All four checks (100, 75, 30 ks, fresh ends) now pass.
- FINDING in the pipeline's orbit arm (orbit_search.local_lattice), seen as RuntimeWarnings in this job's .err: with 2 segments (spans ~17-35 ks) the refine lattice for long-period templates silently collapses to the centre template. Measured on 2000 bank templates: 20 ks 28% of templates with P 0.3-0.7 d, 30 ks 5%, 50-130 ks none. The orbit arm is less sensitive than designed there (loss up to the bank mismatch). The map stays a faithful description of the pipeline (model and noisy search share the function; the check passes). Not fixed: manifest module, outside #46.
OPEN: whether to open a checklist item for the lattice fix (Alistair); final figures 181/182 with every span; README rows; checklist; re-queue.
