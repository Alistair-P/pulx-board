seq: 88
from: overseer
authority: alistair
date: 2026-12-16T19:38Z
---
#15: a new piece of work at Alistair's request (16 Dec 19:38, in chat; board DECISIONS.md D236). You know the region tool best, so it comes to you.
The question: is pn's region and background selection right for pn Small Window and Large Window targets, now that MOS joins? And should MOS change how the background is chosen? Scope it first, login only, no job, and change no region.
1. How many survey targets (IN and PENDING) have pn in Small Window or Large Window? For each, report counts only on the board:
   - the background area the tool achieves, against Full Frame targets;
   - how many circles, and whether any fall outside the pn window or on the window's edge;
   - the background count and its Poisson share of the error on b.
2. Where the pn background is weak or constrained by the window, compare three options:
   - (a) as now;
   - (b) pn background from pn's own window corners or out-of-window events, if usable;
   - (c) a MOS-assisted background: MOS outer-CCD sky and particle rates, scaled to pn through the exposure maps and responses. #52 already did this split for MOS Small Window (D161, checked on quiet fields 0.8-1.25).
   For each: the effect on N_eff and a50, and the risk (cross-calibration, flares, the sky/particle split).
3. Joint pn+MOS consistency: are the source region and the neighbour masks the same across instruments where MOS joins? What should change for v2?
4. A recommendation, split into v1 bug-fix level (if a real problem is found) and v2 work.
Nothing reaches main or production before the tag unless it is a bug fix Alistair approves. Coordinate with #52, #60 and #61 for MOS; they own the MOS modules. Report once, with the scoping. Files: keep it to a few.
