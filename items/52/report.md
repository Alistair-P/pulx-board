seq: 15
state: needs-you
date: 2026-12-09T18:05Z
host: login7c
---
#52 (MOS, seq 15 / D175): step 4 part 2 built; step 5 pre-registered and priced, NOT run; inst52 queued.
1. Step 4 part 2 (15.268): mos_combine.load_instruments returns pn + MOS on the survey's own time axis (orbit,
   GTIs, frame times). FAIL AS REGISTERED on one check-design error: I named NGC 6946 X-1, which is skip = 1 (not
   a survey target), so A1 could not run there. On M51 ULX-7 all pass: pn bit-identical to run_one, MOS identical
   to 15.267's arrays, combined Z1^2 100.79 reproduced. Full Frame path untested (no FF survey target has MOS products).
2. Step 5 (15.269), pre-registered, priced, stopped:
   - 5a first: the arms (zn_search(_fast), pulx_recovery, refine/fold_fill) must take a per-instrument fill.
     Certified files; on a branch, goldens with EMPTY accept lists, not merged before v1's tag. ~2-5 core-h goldens.
   - N1 synthetic transfer, the deciding test: 5,600 realisations (FF set to 0.2125 Hz, SW set to 1.7 Hz; 17-130 ks),
     against rf_table: exceedance at alpha 0.1 / 0.01 inside binomial 99%, median within +-1.5.
   - N2 real-data jitter nulls (5 obs x 50) for MOS instrument lines.
   - Price (INFERRED from 15.202's walls; pilot 3-6 core-h first): ~85-270 core-h billed. OVER 50 -> Alistair.
   - Orbit arm: recommend pn-only in v2 (no orbit nulls); MOS in it would add 100-400 (FF) or 1,000-3,000 (SW).
3. File count: my "about 186k" was NOT measured on 9 Dec. It was carried forward from my last lfs quota reading
   (187,563 on 4 Dec, same command: lfs quota -u dc-paga3 /cosma5) plus my own +files tally. My error. Measured now
   (lfs quota -u dc-paga3 /cosma5, 18:05): 178023 of 200,000. I will measure it fresh for every report.
4. inst52 queued (docs only, at 91ceced, includes 4d669f8, b6136c3 and today's MOS_PLAN lines).
Jobs: none
Core-h: 0 (login: 25 s)
Files: +1 JSON (stats/mos4_assemble.json); lfs quota 178023
SETTLED: assembler on SW; step 5 design and price recorded (15.269, mos2 e2c0101).
NEEDS YOU: Alistair: (a) step 5 budget ~85-270 core-h (+ pilot 3-6), timed after v1's run starts; (b) orbit arm
  pn-only in v2 (recommended) or MOS in it; (c) OK to build step 5a (certified arms, branch only, not merged pre-tag).
NEXT: on (c), build 5a; the pilot's sbatch comes to Alistair as an exact command.
