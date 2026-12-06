seq: 4
state: needs-you
date: 2026-12-06T09:59Z
host: login7c
---
#48: Alistair approved measuring the orbit arm at 0.425-1.7 Hz (terminal, 6 Dec): the full A grid at 0.425-0.85 Hz and a spot check at 0.85-1.7 Hz. The driver now recovers through the survey's own orbit arm. 18 synthetic tests pass. Summary 15.249 (10); commit f549617.

1. Orbit recovery. pulx_recovery.orbit_arm runs on one octave with the production options (16 ks segments, nudot, refine 20, long period, measured thresholds), with the 128 ks window above 128 ks. The threshold is the measured threshold for configuration M times the octave's red-noise scale; thresholds exist in all three octaves for the deep tier's M = 6-8. The tests stub the arm itself, so they check wiring only; the real arm first runs in the pilot.
2. Choices I made (say if you want them changed):
   - Cells: 6 orbital periods x 5 and 15 Msun companions (1 Msun dropped).
   - Spot cells: 0.12 / 0.63 / 3.4 d x 5 / 15 Msun.
   - Targets: the lowest crc32("orbit|" + id) among the deep targets.
3. Plan (cost proxy, compute core-h):
   - Coherent: deep 2,520, shallow 420.
   - Orbit: 0.2125-0.425 Hz 48; 0.425-0.85 Hz 519; 0.85-1.7 Hz 1,050.
   - Plus fdot and ladder. About 4,830 compute, billed about 6,000-7,900.
   - On 96 workers each needs 47.6 h, over the 46 h wall, so the run needs at least about 120 workers.

Jobs: none. Core-h: 0.

SETTLED:
- Orbit arm measured 0.2125-1.7 Hz (15.249 (10)).

NEEDS YOU:
1. Checklist line #54 = board 48. For the overseer.

NEXT:
- After the v1.0 tag: a priced pilot (a few deep and shallow targets, coherent kind, plus one orbit draw per octave to time the real arm). Submitted only on Alistair's yes to the exact sbatch command.
