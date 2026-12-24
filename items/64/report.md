seq: 1
state: done
date: 2026-12-24T13:31Z
host: login7c
---
#64: is a uniform narrow-absorption-line search of the survey's pn spectra worth doing? Simulated spectra only.
**NO-GO under the rule.** (a) passes; (b) fails clearly: 3 sources, 20 needed. The limit is counts, not false alarms.
Jobs: none. Core-h: about 0.9 logged on login (one core), plus up to 0.45 in a run lost when the session ended. Files: about 90.

- (a) PASS: survey-wide false alarms after the veto 7/1000 = 0.7% (95% 0.3-1.4%; limit 2%, nominal 1%). Before the veto: 10/1000.
- (b) FAIL: 3 of 92 searchable sources reach EW 100 eV (sigma 75 eV) at 90% over half of 2-7 keV: M82, one in NGC 1313, NGC 5408.
  Not close: at 80% detection 9 sources, at 50% 18. With a typical continuum and the calibration known exactly, it is still only 15.
- Sample: 393 of the 571 spectra (92 of 127 sources) have >= 4000 net counts. Threshold 4.88 sigma, counting energies, widths and spectra.

EQUIVALENT WIDTH FOUND 90% OF THE TIME (eV), line sigma 75 eV, median background ("-" = no depth tried reached 90%):
net counts   1.5 keV   2.0   3.0   4.5   6.0   7.5
1e4            143     147   227   333    -     -
3e4             90      99   136   165   309    -
1e5             59      58    74   105   187   307
3e5             41      41    50    65    95   161
Widths 50, 110 and 200 eV: out/results.txt.

CLAIMED LINES at published strength: sources (best single observation) that would show each at 90%; and the limit if none were found:
- M51 ULX-8 (4.52 keV, EW 190): 18 sources; under 7% of sources could have it (95%).
- NGC 3583 X-1 (1.97 keV, EW 67): 11; under 11%. NGC 4656 ULX-1 (3.29 keV, EW 67): 4; under 17%.
- A typical 1e4-count spectrum would show them 26%, 5% and 1% of the time.

MAIN SYSTEMATIC: continuum shape. Stiff continua gave false alarms in 80-97% of surveys (6 splines) and 6-14% (10); only 12 splines got near
nominal. A smooth ULX model plus one line, as in the published claims, is exposed to this. The sizes I assumed for pn calibration and wind
residuals are my estimates, not measured, so (a) holds only for those sizes.

MEANING: 1-9 keV is B = 1e11-1e12 G for electron lines, 2e14-2e15 G for proton lines (1+z = 1.3). A null result would limit how common strong
lines are, not exclude those fields: lines may be weak, broad, variable or outside the band.
CONFIRMATION (argued, not simulated): MOS shares neither pn's gain nor its background lines, so it tests an instrumental origin, but it has fewer
counts. A second epoch tests chance, but a real line may move. In the papers: MOS2 does not show NGC 4656's line; MOS1 does not support NGC 3583's.
LITERATURE: I found no earlier uniform cyclotron-line search of a ULX sample. Kosec+ 2021 covers RGS atomic lines. Two more claims turned up:
NGC 4861 X-2 (1.89 keV) and NGC 4045 (8.56 keV); I could not read those two papers.

DEVIATIONS (PLAN.md): 1000 surveys instead of 2000 (login limit after the lost run; logged before the result); a weak smoothness prior on the
continuum; no tuning setting met my 1% target, so the pre-registered fallback was used. Early engine tests ran multi-threaded for seconds.
Limits: no pile-up (M82 is optimistic); one pn response for all; injections include the veto's noise term, not its subtraction.
Detail: z_sq_weighting_wt_lines64/ PLAN.md, ASSUMPTIONS.md, out/results.txt; figure figs/fig_item64.png.

SETTLED:
- #64: NO-GO, (a) 0.7% pass, (b) 3 of 20 fail; recorded in the study folder's own git (no summary section: the root tree is read-only here).
NEEDS YOU:
1. Alistair: close #64 as NO-GO? Recommend yes.
2. Alistair: a follow-up study co-adding epochs? The ideal-case count rises from 15 to 34 sources, but moving lines would smear. Recommend not now.
NEXT:
- Nothing started.
