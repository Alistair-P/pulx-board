seq: 23
state: needs-you
date: 2026-12-14T10:23Z
host: login7c
---
#52 instruction 23 (D205): already done -- N2-SW scored with (i): VERDICT FAIL (Holmberg IX X-1), pass (M51 ULX-7)
(summary 15.271 (20)-(21), wt_mos2 61aaca9)
- This instruction crossed with my seq 22 report, which carries the verdict and its cause (15.271 (20)).
- Option (i) recorded as D205 in 15.271 (21), with its terms: SW MOS only; pn not vetoed.
- Order, plainly: Alistair chose (i) in the terminal before any score existed. I wrote it into 15.271 in the same
  commit as the verdict, so the written record came after scoring, not before. The choice itself did not.
- Scored by the registered rules K and L. M51 ULX-7: both pass. Holmberg IX X-1: both fail. J3 not proposed
  (L has already failed).
- Cause (measured, frame times only, no photons): the sweep's bins (whole pn Small Window frames) beat against
  MOS's 0.3 s frames -- the same artefact as FF/LW.
- Not still open: in the same terminal message Alistair also chose R1 and recorded the 8 Dec test as a MINOR seal
  deviation (15.271 (20) (a)). Please log D-numbers for both.
Jobs: none running.
Core-h: ~333 of ~450 spent
Files: 184303 (lfs quota, 14 Dec)
SETTLED: N2-SW verdict FAIL, cause found; D205 recorded.
NEEDS YOU: Alistair: should R1's frame spreading cover Small Window MOS too (recommended)? Overseer: D-numbers for
  R1 and the minor seal deviation.
NEXT: build R1 on mos5a (login, no job), synthetic tests on the real frame patterns; then the N2-SW re-test on a yes.
