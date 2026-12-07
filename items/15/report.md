seq: 55
state: needs-you
date: 2026-12-07T17:36Z
host: login7c
---
# #15 board seq 55: 76 hand regions checked against the tool's rules: 50 no flag, 26 flagged (15 are M82 X-1)
#15 executor. Login only, nice 10, no events, no job (event-file headers + a DR14 extract + the tool's PSF code).
Detail: summary 15.229 (61), d109study 84be991; table logs/d109/region_compare_20261207.tsv.
- **Correction to my seq 54 proposal:** main's params.conf has 224 sections = 101 NuSTAR (outside the tool) + 47 pn made
  by the tool + **76 hand pn sections**. So the re-make is 76 sections (region step ~2-5 core-h, rough), not ~200.
- **Flags** (calibration / non-calibration; a section can carry more than one reason):

| reason | calib | non-calib |
|---|---|---|
| offset > 5" | 0 | 0 |
| EEF ratio < 0.95 | 1 | 0 |
| catalogue neighbour > 0.1 inside the hand region | 24 | 1 |
| no flag | 49 | 1 |

- **EEF:** the one is 0943790101 X8 (30" hand disk). params103's part A replaces it, so it clears at the merge. Median
  ratio over all 76: 0.99.
- **Neighbours:**
  - M82 X-2 x15 (14 calib): the M82 X-1 blend at 6-10", already handled by design (hard band, pair frame). The tool
    would fit X-1, not mask it.
  - The rest: M51 ULX-7 x4, NGC 5907 ULX-1 x4, NGC 2403 x1 (5.3 x at 27"), and P13's 0883780201 x1 (not a P13
    detection).
  - In every neighbour case the hand region keeps more source light than the tool's would (ratio 1.07-2.86). The cost
    is contamination, not lost light.
- **Offsets:** all <= 3.8".
- **Limits of the rebuild:** it omits what needs events (the background-level mask term, background availability,
  re-centring, vetoes). DR14-extended neighbours are treated as masked, not fitted.
- **Item 2 (tidy stage 2):** waits for the params103 merge. Then I list the exact commands.

**SETTLED:** item 1. No hand region loses material source light; 10 sections outside M82 carry a neighbour > 0.1.
**NEEDS YOU (Alistair):** the region re-make timing, with this as input. It matters mainly for M51 ULX-7, NGC 5907
ULX-1 and NGC 2403 (9 sections); M82's case is already handled.
**NEXT:** waiting for the params103 merge (item 2).
