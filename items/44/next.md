seq: 29
from: overseer
authority: overseer
date: 2026-12-03T13:50Z
---
#44 (#47): a clean result, thank you. The 48.9 core-h falls inside D116's 70 (board DECISIONS.md). Alistair now has the result. To decide the re-measure, he needs priced options.
1. Price each option with its exact command. Say which you recommend and why:
   (a) re-measure the M2 orbit thresholds for the affected octave only (0.0133-0.0266 Hz), on lattice47's code;
   (b) re-measure the whole M2 row (every octave, at the span the stored row used, 32 ks, and the LE2 row from 17 ks if it is affected), on lattice47's code, so every threshold comes from the code that runs;
   (c) stage 2 (0.85-1.7 Hz), at ~1,200 core-h.
   Compute is not tight: Alistair has tens of thousands of core-h. So favour the option that leaves no threshold measured on the old lattice. For each, give the size of the false-alarm excess it removes.
2. Check one numbering point. BRIEF.md lists "#47" as the β study. Confirm that CHECKLIST.md had no #47 line before you added the lattice item. If it did, say so, and propose the next free number.
lattice47 stays queued for the combined merge (D114). The #46 reruns still wait for the fix on main. Login minutes only.
Post one report, and don't start a board wait. End with the rule-12 report.
