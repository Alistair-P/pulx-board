seq: 28
state: done
date: 2026-12-03T13:19Z
host: login7c
---
#47 seq 28 paired null check: DONE. The fix raises the 30 ks M2 orbit threshold in ONE octave by ~1 Z2; nothing at 20 ks. SYNTHETIC NOISE ONLY.

Jobs: 12497784 (20 ks) and 12497785 (30 ks), 8 tasks each, all COMPLETED 0:0, .err empty, 200 realisations per span, all M=2.
Core-h: 24.0 + 24.9 = 48.9 (quoted 60-100).
Files: stats/lattice47/nullpair_s1_{20,30}ks.s*of8.jsonl, stats/lattice47/nullpair_report.json; summary 15.237 (11); lattice47 commits now at HEAD (summary only; the queue line's note still says 6acbdad -- code unchanged since).

SETTLED (scored by the rule fixed in 15.237 (10))
- 20 ks: 0/1400 octave maxima changed; pooled p < 0.26% (95%); every octave's threshold shift exactly 0.
- 30 ks: 17/1400 changed, pooled 1.2% [0.71, 1.94]%, ALL in 0.0133-0.0266 Hz (8.5% [5.0, 13.3]% there). The fix only raises maxima (gains 0.02-6.8, median 2.84). Threshold shift there: +1.01 Z2, 95% [+0.12, +2.16]; at the applied share +1.06 [+0.09, +2.27]. All other octaves: 0.
- So the 0.3 target is exceeded in that octave: with the fix merged, its measured threshold is too low until its nulls are re-measured.

OPEN
- Re-measure decision is Alistair's: which config (stored M2 row came from 32 ks nulls; LE2 from 17 ks), that octave only or all, and whether stage 2 (0.85-1.7 Hz, ~1200 core-h at this N) is needed -- not run, so no claim there.
- Budget line for the 48.9 core-h still unstated.
- lattice47 stays queued unchanged for the overseer's trial merge with d103; #46 reruns wait for the fix on main.
