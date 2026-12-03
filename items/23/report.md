seq: 1
state: needs-you
date: 2026-12-03T14:48Z
host: login7c
---
#23 step 1 (report only): designed C1, wrote and tested its driver on synthetic data, priced it. Nothing run on real data; no search output opened.

Headline: no C1 design is cheap. Every option is above 50 core-h and the orbit arm is 75-90% of the cost. The one jitter you asked for, keeping red noise and killing the pulse at the same frequency, isn't possible (point 2).

1. What C1 must show: the exceedance rate of the APPLIED v1 thresholds on real time axes (GTIs, combs, lattice, flares, weights); the 30-40 ks stacked M = 2 high-octave cell (15.209 (8)(b)); a rule pre-registered before running, with O17 (b) as its consequence; the recompute_p choice. What exists: jitter_null.py (#22). Added: jitter_c1.py, 13 tests, docs/C1_JITTER_DESIGN.md, 15.238.

2. Red noise: one jitter cannot keep red noise AT the searched f and destroy a coherent pulse there, because both are power at f and the kernel removes both. Phase surrogates keep the pulse line, and segment shuffles keep the stacked statistic. So the jitter is per tier: it keeps everything slower than W (GTIs, combs, lattice, flares, weights, and red noise below the band beating with the window) and kills phase within the tier. Red noise inside the band stays the job of the red scale, #38 and C2.

3. Driver: each realisation is 3 copies (T1, T2, and T34 = T3+T4 merged at T3's K, re-gated). Each copy runs run_one UNCHANGED (production options) on a run band, with the copy, the full-band thresholds and the full-band red profile fed in; only the tier's octaves are scored. Tested: per-tier sweeps are bit-identical to the full band. A restricted band would lower thresholds by 0.74 in Z^2, so the full-band patch is required. Guards: refuses K < 1, retention > 0.2%, < 50% moved, or no v1.0 tag. LEAK flag for an f recurring across copies; known PULXs left out (a pulse with Z^2 above ~1.5e4 survives a 0.2% retention).

4. Precision: 500 searches at alpha 0.01 expect 5 exceedances and detect 3x (power 0.82) but not 2x (0.30). 2,385 searches detect 2x (0.95). So per cell (span bin x mode) the draft rule works at 10x depth (10x every share, same model): 100 searches give a 95% CI of 0.49-1.76 alpha. No affordable run measures one observation's own rate.

5. Price (billed core-h, from #37 seq 3, unpiloted): 100 x 5 every arm 2,250-7,600; 100 x 5 non-orbit + orbit x 1 860-2,050; C = 378 x 5 non-orbit (all < 80 ks, 40 above) + orbit 20/bin x 1 1,360-3,000; 477 x 5 non-orbit + orbit x 1 2,800-4,800; the gap cell alone (54 x 5, non-orbit) 31-49. Table: wt_jitter23 logs/jitter23/price_c1.txt.

Jobs: none. Core-h: 0 this step, 0 since the item began. Files: no reading taken.

SETTLED:
- #23 step 1: design, driver and price; suite 918/0/5; 15.238, commit 25534bb (branch jitter23, not queued).

NEEDS YOU:
1. Design: recommend C (378 x 5 non-orbit + orbit on 120 x 1, 1,360-3,000 billed), with the orbit arm report-only. Its thresholds are measured nulls already, and C1 can't reach its 5e-4 depth.
2. Merge T3 and T4 into one copy: recommend yes. It halves the non-orbit cost above 80 ks and loses only 0.03-1.7 Hz structure in the top copy.
3. recompute_p: recommend recompute (what the search would compute), with T1 reported split into flaring and quiet.
4. Rule: recommend R1 pooled at design depth (fail at one-sided p < 0.01), R2 per span bin x mode at 10x depth (Holm 0.05), R3 the gap cell at 10x the stacked share; the orbit arm report only. I write it as a pre-registration before anything runs.
5. Run the gap cell first, as a pilot for the price: 54 x 5 non-orbit, 31-49 billed, after the tag. Recommend yes.

NEXT:
- Code the 10x-depth rescoring and the cell aggregator; write the pre-registration once 1-4 are answered.
- After the v1.0 tag: a priced pilot covering every span bin, then the sbatch command for Alistair's yes.
