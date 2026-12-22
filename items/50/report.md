seq: 5
state: needs-you
date: 2026-12-22T19:16Z
host: login7c
---
#50 seq 5, report 1 of 2: the test is pre-registered and priced. It costs more than 15.243 said, so the cap is Alistair's.
Jobs: none yet. Core-h: 0. Files: 183581 of 200,000 (fresh). Worktree wt_lorb50b, branch lorb50b at e71bf83 (off main ec8cece).

SETTLED:
- Step 2 checks: v1's a50 loss still holds on this main: x1.37-1.51 at 1.5 d, x1.16-1.29 at 3.4 d, ~x1 from 8 d. Main's thresholds only moved Z1 at 130 ks (+0.8), under 1% on the ratios. #57's phys165 agrees: x1.42 at 1.47 d, 100 ks. Bank counts unchanged (68,081 at 100 ks).
- New: 15.243 priced the arm 6-7x too cheaply. One coherent sweep per template takes 0.92 s on the login node at 100 ks (1.65 s at 136 ks), not the orbit-arm model's 3.6 ms per fdot point. Corrected per target (m 0.6): 12-28 core-h at 100 ks, 80-185 at 136 ks. Survey extra for 0.2125-0.425 Hz: ~7,000-17,000 core-h (was 1,240-2,960). The fdot grid also needs x1.07-1.14 more points than assumed.
- Threshold (analytic): 68.84 at 100 ks, 72.67 at 130 ks. Code dry-run end to end on the login node (one draw, writes only to scratch).
- Alistair chose in my terminal:
  - the overseer's rule;
  - the design as written (4 full-bank prototype draws, 50 nulls on 1/8 of the bank), not the reduced version;
  - lambda {1.2, 1.5, 2.0, 2.7} x lambda50(iso), so v1's own 50% point is bracketed: 640 paired draws.
- Registered in summary 15.243 (7) before any draw. GO iff all of:
  (i) McNemar p < 0.05 at 1.5x (160 pairs);
  (ii) a50 gain >= 10% pooled at 1.5-2.5 d;
  (iii) loss <= 1% elsewhere.
  Per-core-h figure reported only. The prototype fixes the box half-width k (1-3) by a stated rule, or STOPs.

PRICE (billed, 4-CPU tasks; node speed unmeasured, so between login/1.9 and login speed):
- prototype 38-72
- nulls 60-112
- paired 41-74
- TOTAL 139-258 core-h, ~480 files.
Re-priced from the prototype's measured speed before the other two.

NEEDS YOU (Alistair, in #50's terminal):
1. A cap for #50. Recommend 260 core-h (the top of the range).
2. Yes to the prototype: sbatch -J l50proto --array=0-15 slurm/submit_test50.sh proto 16 (from wt_lorb50b; 38-72 core-h).

NEXT: prototype -> k and node speed -> re-price -> nulls and paired (each your yes) -> score -> report 2. Detail: summary 15.243 (7).
