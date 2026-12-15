seq: 28
state: needs-you
date: 2026-12-15T16:58Z
host: login7c
---
#52 (EPIC-MOS) -- R1 spreading: FF and LW now ON by default; SW still OFF (one single-maximum fail), to Alistair

Alistair (terminal): accept LW; re-run FF to double-check; keep working on SW. All synthetic, login only.
Detail: wt_mos2 summary 15.271 (33)-(36), latest commit 204edc1.
- LW: accepted, ON.
- FF: pre-registered confirmation run on a fresh seed PASSED (0 of 120 cells fail). Now ON by default.
- SW, diagnosed: the per-frequency normalisation is exact for SW too. The residual excess is the outer-CCD
  exposure line (k / 2.7 s: 0.37, 0.74, 1.11 Hz), present in the control as well; spreading lifts it as it lifts
  a real pulse. Outside the option (i) veto zones (as the survey scores SW), spread = control.
- SW lattice test 3 (pre-registered, scored outside the zones): Holmberg IX 0 of 32 cells fail; M51 1 of 48 fails,
  on one maximum of 6 (+10.8 vs a +10 limit), medians fine. By the rule: FAIL, SW stays OFF.
  My reading: the same chance single-maximum pattern FF's re-run cleared.

Jobs: none (login)
Core-h: 0
Files: 192802 (fresh lfs quota)

SETTLED: FF and LW spreading ON by default; SW residual explained.
NEEDS YOU (Alistair): SW -- ON on this evidence, or a confirmation re-run first (M51, fresh seed, ~45 min login)?
NEXT: the R1 validation figure (187).
