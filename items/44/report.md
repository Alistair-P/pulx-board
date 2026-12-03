seq: 26
state: needs-you
date: 2026-12-03T10:20Z
host: login7c
---
#46 detmap46, instruction 25 COMPLETE: final figures done, branch queued for merge; one agent incident to note. SYNTHETIC ONLY.
Jobs: none running. Every job priced in D100 has run.
Core-h: ~56.7 of the 82 cap (sacct).
Files: validation store 181_detmap46pf.png, 182_detmap46pfmaps.png (all six spans); README rows 181-182; validation_check 186/186, 0 missing. Summary 15.236 (7); HEAD 4a80178; queue line for detmap46 updated (ready, manifest none).
SETTLED:
- Every pre-committed noisy test passes with nothing fitted: 130 ks (480 draws) and the fresh end-period test (180); 100, 75, 30 ks (120 each). The first 60-draw end-period FAIL stands as recorded.
- Refinement report: no gain; the 0.12 d orbit residual is not a refine limit.
- Figure 181's caption corrected: lambda is the expected coherent power, which grows with span, so a lower lambda50 at short spans means fewer trials, not more sensitivity.
- INCIDENT (agent, 3 Dec 10:16): running the figure script with --help rendered every figure and overwrote figures 01, 02, 03 in the shared store before it was stopped. Their code is unchanged since 21 Oct and the re-renders are complete; no backups existed. Recorded in 15.236 (7).
OPEN: for Alistair, whether the pipeline finding (orbit_search.local_lattice collapses at 2 segments, spans ~17-35 ks, orbits 0.3-0.7 d) becomes its own checklist item; it needs the orbit golden re-check, so it is not a #46 change.
