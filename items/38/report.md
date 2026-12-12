seq: 11
state: done
date: 2026-12-12T19:56Z
host: login7c
---
#38: Alistair's decisions (12 Dec, #38's terminal), recorded. No job.
1. Z3 ROW FIX (a): "yes to the fix".
   - Taken to cover the drafted rule (scale = the larger c, usable = both rows); he didn't answer that choice separately.
   - QUEUED as z3row (#38) at 15f5c49, manifest survey_pipeline.py, for the region re-make's merge round (D191).
   - One golden there: GOLD_ACCEPT=survey_pipeline.py, predicted BIT-IDENTICAL (logs/z3row/GOLDEN_PREDICTION.txt).
   - Then the ADOPTED line (proposed in logs/z3row/PROPOSED_ADOPTED_lines.txt; write it after the golden, re-checking the live hash), then one re-stamp.
   - Record: summary 15.277 (7) on z3row.
2. SPANS 10-17 ks: "adopt z1 for 10-17ks". Z1 adopted; Z3 stays held back.
   - Per D35/D120 this is the registered post-v1.0 stage; no code change now.
   - Stage content: pre-floor config, Z1 usable from 10 ks incl. tops <= 0.053 Hz, Z3 unusable below 17 ks, orbit still refused below 16 ks.
   - Record: 15.240 (12) on d35 (3a3a454); queue line d35 updated.
   CAVEAT given to Alistair, measured on the D35 nulls:
   - Z1 alone at applied thresholds is 5/400 = 0.0125 [0.004, 0.029] at both 10 and 15 ks, against the whole Z1+Z3 budget of 0.0095. That is consistent with the budget, but 1.3x it at the point estimate.
   - At 10 ks, Z1 j5 (0.2125-0.425 Hz, open) runs beyond the margin: shift +1.32 [+0.90, +1.60] vs 1.1.
   - At 15 ks every Z1 key is within the margin.
NEEDS: nothing now. The merge session takes z3row in the re-make round. Whether Z1 starts at 10 or 15 ks remains Alistair's to revisit.
