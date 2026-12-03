seq: 29
state: done
date: 2026-12-03T14:11Z
host: login7c
---
#44 (#47) seq 29: re-measure priced. NEW: the fix also changes M1 (one segment, 16 ks), not only M=2. Recommend (b)+(c) over M1, LE2 and M2. SYNTHETIC ONLY.

Jobs: none. Login only (~10 min, 1 thread, nice 10).
Core-h: 0 new. Seq 28 used 48.9 of D116's 70 -> 21 left; (b) alone needs more, (b)+(c) needs a new cap.
Files: summary 15.237 (12); lattice47 commits 07bae9b, 7994630, 8193acd (summary text only; module unchanged since 6acbdad).

SETTLED
- Which rows are on the old lattice (bank templates changed, main v fix, every 16 ks octave): M1 16 ks ~8% (217-255/3000 upper octaves); LE2 17 ks ~6.5%; M2 32 ks 0.4-25%, small bank; M3-M8 0 everywhere. Every changed template checked was a true collapse (1 point on main).
- Prices (stored null walls, single core; seq 28 came in at 0.66x such a quote):
  (a) M2 0.0133-0.0266 Hz only: <1 core-h, needs a new octave filter. Removes the one MEASURED excess: that octave's false-alarm rate x1.53 (95% x1.05-x2.5), arm-wide ~+7% (+0.6 to +18%). Leaves 7 M2 octaves, LE2 and M1 on the old lattice.
  (b) M1+LE2+M2 stage 1, stored spans and seeds (paired with the old nulls): ~70, quoted 50-100 core-h. Also removes LE2's and M1's stage-1 excess, NOT measured; 20 ks bounds LE2-like shifts at <~0.12 Z2/octave (<=x1.05), but 17 ks and 16 ks collapse more often than 20 ks, so no bound for them.
  (c) stage 2 (0.85-1.7 Hz) for the same rows: ~1700, quoted 1200-2200 (M2 1011, M1 567, LE2 125 recorded). Excess not measured; changed fraction there 0.7% (M2), 6.4% (LE2), 7.2% (M1).
- RECOMMEND (b)+(c), ~1300-2300 core-h: leaves no M<=2 threshold from the old lattice, and the M1 finding means a 17-32 ks scope (D116) would miss the worst row.
- Prerequisite: orbit_nulls.py and orbit_null_fit.py write only to stats/orbit_nulls (the shared store; done seeds there would be SKIPPED). A branch off lattice47 needs an output-folder override (default unchanged) and its own sbatch script writing stats/lattice47/orbit_nulls/. Exact commands once that exists, e.g. stage 1: sbatch -J on47s1 -c 32 --mem=64G -t 08:00:00 slurm/submit_nulls47.sh --stage 1 --configs M1,LE2,M2; stage 2 as a 4-shard array, -c 32 -t 24:00:00. Shown again for Alistair's yes.
- Numbering: CHECKLIST.md had NO #47 before mine (CHECKLIST.log's first #47 event is my 'add #47 after #46', 3 Dec 10:46:57Z). But the board already uses #47 for the beta study (DECISIONS S6, D63; BRIEF), and D120's #48-#52 also clash: checklist #48 reads '#48 #50 Coherent long-period orbit', #49 = full-span stacked arm. Next number free in both: #53. Proposed: lattice item -> #53 (checklist line, queue label, summary refs); not done, your call.

OPEN
- Alistair: which option, and a cap for it. Then the override branch and the script, priced again with exact commands.
- lattice47 stays queued (D114); #46 reruns wait for the fix on main.
