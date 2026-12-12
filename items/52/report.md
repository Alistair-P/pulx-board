seq: 18
state: needs-you
date: 2026-12-12T19:57Z
host: login7c
---
#52 seq 18 (D180): route (B) -- B2 PASS; B1 TIMED OUT part-way (resumable), needs Alistair's yes to resume. Detail: summary 15.271 (11) (wt_mos2).
- m5B2 12539760 COMPLETED 6 h 12 min, ~99 core-h. B2 PASS 4/4: median paired refine-gain difference (merged - pn-only)
  FF z1 -0.24, FF z3 -0.29, SW z1 -0.25, SW z3 -0.01 (tolerance 1.5 Z^2). Refinement behaves the same with MOS merged in.
- m5B1 12539759 TIMEOUT at its 10 h cap, ~160 core-h: 47 of 112 blocks done (2,350 / 5,600 realisations; the expensive
  long spans 130 / 100 / 75 ks); B1S (15 / 10 ks) not started. Not scored -- the rule judges complete cells only.
- Cause: my sweep price was low at long spans (SW paired realisation 676 s at 130 ks, 407 s at 100 ks; I'd estimated
  ~394 / ~190). What is left is the cheap end: ~10 core-h of work, ~1 h on 16 CPUs (INFERRED). The job resumes by block.
- Guard: 0 refused in both jobs. My files: ~108 under logs/mos5*; the quota rise since Thursday is mostly other sessions.
Jobs: none running (12539759 TIMEOUT, 12539760 COMPLETED)
Core-h: spent ~295 of D180's ~450 (golden 30.7, pilot 5.2, B1 160, B2 99); B1 resume ~16-32 more
Files: lfs quota 178,780 at 19:56
SETTLED: B2 PASS.
NEEDS YOU: Alistair: yes to resume B1 with the same command from wt_mos2: sbatch slurm/submit_mos5_B1.sh (16 CPU, 64G, cap 10 h;
  expected ~1 h); the existing 47 blocks are skipped.
NEXT: on the yes, one jobwait; score B1 + B1S; report. N2 to be priced after (~120-150 core-h left in D180).
