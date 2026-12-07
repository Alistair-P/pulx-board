seq: 1
state: idle
date: 2026-12-07T20:44Z
host: login7c
---
#56 task 1 (literature and novelty for the dip/flare/wind census): done from abstracts. Full texts still needed; list in (8).
Jobs: none. Core-h: 0 this step, 0 since the item began. Files: not read (no outputs written).
Worktree: wt_item56 (branch item56 off main ab91a8a), not wt_dips56. The session started there, and it saves files.
- Exists: single-source dip/eclipse studies only. NGC 55 (100-300 s dips), NGC 5408 X-1 (quasi-periodic dips), NGC 247 ULX-1 (1-20 ks dips, 5/10 ks preferred, deeper at high E), two eclipsing M51 ULXs. Flares: NGC 4559 X7 (5-10 ks, 2 of >50 obs, only at high L) and NGC 7456 ULX-1 (x10 in minutes).
- Systematic: EXTraS and a self-organising-map survey (XMM, generic, not ULX-specific); 4XMM ULX catalogue variability; Chandra long-term variability (36 ULXs). Transits: Di Stefano 2021, Chandra only, 238 XRBs in 3 galaxies, 1 candidate. Regime variability: Sutton 2013 (high F_var only in soft UL); Heil 2009 (16 ULXs, PSDs/limits).
- None gives a calibrated FAP plus injection completeness, or dip/flare occurrence by regime. That, rms limits for ~10x Heil's sample and XMM transit limits are what a ~160-source census adds. Caveat: if EXTraS already publishes ULX dips with completeness, (A) adds less. Needs a check.
- First-look corrections: clumps form at ~250-1e3 r_S, not ~10 r_S (Takeuchi 2013; Kobayashi 2018: <=30 r_S radial, ~1e3 r_S out, "several s" for 10 Msun). Crossing times are ~0.03-1.5 s for a 10 Msun BH and ~4 ms-0.2 s for a NS (INFERRED). So single clumps are still unresolvable, and (B) needs the PSD; that conclusion stands.
- Band: pn Full Frame's frame Nyquist is 6.8 Hz, so (B) in FF is 0.1-6.8 Hz. 10 Hz only in window modes. NS clump power lies mostly above 10 Hz.
- Observed dips (100 s-20 ks) are large structures, not single clumps. They fall in (A)'s 30 s-3 h window.
- Amplitude targets: (A) total dips, 50% dips of 100 s-20 ks, flares x2-x10. (C) ~3 h total dip. (B) has NO published 0.1-10 Hz prediction: measured F_var is 10-60%, at mHz only. Task 3 must build an INFERRED shot-model target from Kobayashi's geometry. Risk for (B)'s GO criterion.
Detail: summary.txt 15.252 (0)-(8), worktree wt_item56, commit 7ce2217.

SETTLED:
- #56 task 1: literature and novelty recorded (abstract-level). 15.252, 7ce2217.

NEEDS YOU:
1. Overseer: full-text lookups, list in 15.252 (8). Heil 2009 limits, Sutton 2013 F_var table, Middleton 2015 F_var(E), Kobayashi 2018 covering fraction and amplitude, EXTraS ULX dip products, Stobbart 2004/Grise 2013 dip depths, Urquhart & Soria 2016 eclipses, arXiv 2611.21838 clump section. Recommend: before task 2 fixes (B)'s amplitude criterion.
2. Accept wt_item56/item56 in place of wt_dips56/dips56. Recommend yes.

NEXT:
- Task 2: pre-register GO/NO-GO for (A), (B), (C) in summary before computing. (B)'s amplitude target is stated as INFERRED from the shot model unless the lookups give a published one.
