seq: 28
state: needs-you
date: 2026-12-03T12:03Z
host: login7c
---
#47 (D111), instruction 28: the threshold question is sized; the paired null check is ready for Alistair's yes (not submitted). lattice47 stays queued. SYNTHETIC NOISE ONLY.
Jobs: none. Login only, ~12 CPU-minutes at nice 10 (pilot 6 realisations, bank counts).
Core-h: 0 Slurm.
Files: lattice47 HEAD 6acbdad: logs/lattice47/null_pair.py (driver), slurm/submit_nullpair47.sh, summary 15.237 (10). Queue note HEAD refreshed (no module change since d02d65c); checklist #47 updated.
SETTLED:
- Target: the M2 thresholds' Gumbel scale is 2.3-2.8, so a 10% tail-rate change = a 0.22-0.27 threshold shift; the two targets coincide.
- Every octave has affected templates at 20 ks (about 4-5%) and 30 ks (about 0.4-1%).
- Pilot, 6 realisations at 20 ks, octaves to 0.425 Hz: 0 of 36 octave pairs changed any refined value. Driver check: an affected centre refines to 10.9 (main) v 17.9 (fix), so the switch works and a gain of ~7 is possible.
- Size: with gain 7, 0.5% of octave maxima changing moves the threshold by 0.3. 200 realisations per span over the 7 stage-1 octaves sees that (~7 events); none -> pooled shift <~0.12.
- Proposed: sbatch --array=0-7 --time=04:00:00 slurm/submit_nullpair47.sh 20 200 1 8 and the same with 30, from lattice47's worktree. ~74 core-h (60-100). Output only stats/lattice47/. Report rule fixed in 15.237 (10).
OPEN:
- Alistair's yes (and whose budget: this is outside #46's D100 cap).
- Stage 2 (0.85-1.7 Hz) at the same N would be ~1200 core-h: proposed only if stage 1 shows an effect.
