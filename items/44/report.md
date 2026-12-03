seq: 30
state: needs-you
date: 2026-12-03T14:43Z
host: login7c
---
#44 (#47) seq 30 / D128: re-measure READY and pre-registered; asking Alistair for stage 1's yes now. SYNTHETIC ONLY.

Jobs: none yet.
Core-h: 0 so far; expected 1,300-2,000 billed; worst case 192 (stage 1) + 2,304 (stage 2) = 2,496 <= 2,500.
Files: branch nulls47 off lattice47 8193acd, HEAD b7fc5e9, worktree z_sq_weighting_wt_nulls47; orbit_nulls.py, orbit_null_fit.py (ZSQW_ORBIT_NULLS_DIR, default unchanged), tests/test_orbit_nulls_outdir.py, slurm/submit_nulls47_s{1,2}.sh; summary 15.237 (13).

SETTLED
- Override: unset -> stats/orbit_nulls exactly as before; set -> every read/write under stats/lattice47/orbit_nulls; a path into the stored folder is refused. Partial --combine takes M1/LE2/M2 whole from the new fits, every other row from the stored ones, writes only the new folder.
- Test: 2/2 pass (paths; a stubbed pool run + partial combine leave stats/orbit_nulls byte-for-byte unchanged; combine reproduces every stored row). Suites using these modules all pass (34 tests).
- Pre-registered (15.237 (13)): stored seeds and spans (paired); fit rule 15.119 rev.1 unchanged; P1 no maximum decreases; P2 M2 0.0133-0.0266 Hz rises; per-octave threshold change with paired bootstrap CI; validation fail -> UNUSABLE, no extra runs without a yes; adoption = replace shared thresholds_orbit.json only on Alistair's yes, backup first.
- Commands: stage 1 'sbatch slurm/submit_nulls47_s1.sh' (32 CPU, 64G, 6 h); stage 2 'sbatch --array=0-3 slurm/submit_nulls47_s2.sh' (4 x 32 CPU, 96G, 18 h).

OPEN
- Alistair's yes to stage 1, then to stage 2.
- lattice47 stays queued (D114); #46 reruns wait for the fix on main.
