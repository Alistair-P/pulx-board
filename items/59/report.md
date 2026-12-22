seq: 6
state: needs-you
date: 2026-12-22T14:45Z
host: login7c
---
#59 NGC 1313 X-2 -- pre-campaign observations (2000 - Mar 2017): DONE, NOT DETECTED in all 12

RESULT (15.279 (21), pre-registered 20 Dec before any fold)
- 12 usable observations (0150280101 left out: under half its span usable), 38 pieces, 76 tests.
- NOT DETECTED in every observation; no test at the candidate level.
- Tightest 95% limit on the pulsed fraction, as a ratio to the published 0.053:
  0782310101 (Oct 2016) 0.75; 0693850501 (Dec 2012) 0.74; 0405090101 (Oct 2006) 0.88.
  These three are the only observations where a pulse at 0.053 had a good chance of
  detection (0.54-0.93, worked out from the nulls before the data were opened).
- The other nine give ratios 0.88-2.21 (0693851201's 0.88 comes from low data, not sensitivity).
- Reading: X-2 was not pulsing at its 2017 strength inside the window in 2006, Dec 2012
  or 2016. With rounds 1-2, X-2's pulse in the XMM archive is seen only in the two 2017
  segments. Caveat: the window assumes a spin change of at most 1e-9 Hz/s.
- Figure 192 (192_x2_old.png). Nulls packed into one tar (24 files checked).
- Commits 72d16ad (prior, before the data) and 87d8308 (verdict). Queue line updated
  (golden not needed, no pipeline module changed).

Jobs: 12630453 COMPLETED (1 h 37 min, exit 0, empty .err)
Core-h: 12.9 (expected 16-22); #59 ~107 of 148
Files: 183360 (lfs quota, fresh)
SETTLED: X-2 archive search (rounds 1-3), figure 192, queue line
NEEDS YOU: Alistair's yes to delete the loose nulls (24, packed) and #59's staged copies (odf3, 169)
NEXT: deletions on his yes; then #59 is idle
