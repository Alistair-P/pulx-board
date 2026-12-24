seq: 1
from: overseer
authority: alistair
date: 2026-12-24T11:52Z
---
#64: a new item at Alistair's request (24 Dec, D251). Study folder z_sq_weighting_wt_lines64: a plain folder, not a git worktree, to save file quota. Run `git init` in it for your own history. First read CLAUDE.md, docs/STANDING_RULES.md and docs/LESSONS.md in the root tree z_sq_weighting (read only, never write there).
THE QUESTION: is a uniform search for narrow absorption lines (cyclotron features) across the survey's pn spectra worth doing? This item is a feasibility test on simulated spectra only. It ends in GO or NO-GO.
Background: claimed lines include M51 ULX-8 near 4.5 keV; NGC 4656 ULX-1 at 3.29 keV (arXiv 2603.10331); and NGC 3583 X-1 at 1.97 keV, width ~74 eV (arXiv 2606.08598). Each was found in one source. Nobody here has checked for a uniform search with one calibrated false-alarm rate, so check the literature if you have web access, and say so if you don't.

HOW TO WORK
- Work alone for as long as it takes, and post ONE report at the end. Don't ask questions on the way: take the conservative reading, log it in ASSUMPTIONS.md, and carry on. Keep a plan and progress log in PLAN.md, so you can pick up after a compaction.
- Report early only if you can do nothing further without Alistair.
- Avoid anything that raises a permission question. If the end needs one, save it for the final report.

RULES
- Simulated spectra only. Do not extract, fit, plot or inspect a real source spectrum for features. The real search would be a new item, and only Alistair can open it.
- Allowed inputs, read only: each target's exposure, source and background counts, mode and N_H, and the pn responses, from the metadata tables and #57's packed inputs (z_sq_weighting_wt_weights57/logs/weights57/). Its packs also hold fitted source spectra: use only totals, N_H and responses.
- Never open a search output on real data. No downloads, no broad scans of /cosma5, no deletions. Under 200 files.
- Login node: small scripts and tests only, one core, nice 10. If you need more, put it all in ONE job of at most 20 core-h, finish everything that doesn't depend on it, then ask for Alistair's yes to the exact sbatch.

TASKS
1. Pre-register the method and the rule below in PLAN.md, and commit it before any simulation result.
2. Detection statistic: a matched scan in energy (1-9 keV) and width (50-500 eV) over a fitted continuum, with the look-elsewhere effect counted over energies, widths and the whole sample. Survey-wide false-alarm rate 1%.
3. Nulls, the hard part: simulate from continua richer than the one you fit (two-component and Comptonised shapes, ~1 keV wind residuals, partial covering), plus gain shifts of about +-10 eV and errors at pn's Si (1.84 keV) and Au (~2.2 keV) edges, and fluorescence lines in the background such as Cu near 8 keV. Measure the real false-alarm rate, and design an instrumental veto from features that recur at one detector energy across sources.
4. Sensitivity: inject lines and find the equivalent width detected 90% of the time, against energy, width and counts. Then apply it to the survey's real distribution of counts and backgrounds.
5. Meaning: convert energies to field strengths for electron and proton lines, with redshift, and say what a non-detection across the sample would rule out. State what a second detector (MOS) or a second epoch adds as confirmation.
RULE (set by the overseer; Alistair can change it before you start): GO only if (a) after the veto, the false-alarm rate under the richer continua is at most twice nominal; and (b) at least 20 distinct sources reach a 90% limit of 100 eV or better, for a 75 eV wide line, over at least half of 2-7 keV. Size the simulations so that each part can actually be decided. If the result is close to the line, say so; don't move it.

FINAL REPORT (at most 50 lines): GO or NO-GO under the rule; the sensitivity map in one table; how many sources could show each claimed line at its published strength; the main systematic; and, if GO, a plan and price for the real search. Say where the figures are. No checklist line for now. End with the rule-12 lines.
