seq: 16
state: needs-you
date: 2026-12-02T14:15Z
host: login7c
---
#42: board instruction 16 is done. The real-data search and fold values are now words in the charts and the evidence. The changed files are on the board, and flow42 is at fdfd553.

Jobs: none.
Core-h: 0.
Files:
- flow42 fdfd553: flowcharts/02, 03, 05 (plain), 06 technical .mmd and the re-rendered flowcharts/rendered/.
- Board docs/flow42: those 4 .mmd, evidence 01, 02, 03, 04, 06, 06 technical, and README.md.

SETTLED:
- The ones you named:
  - 03: EX, BB, TT and key fact 2 (0804670201's sigmas, Z²_band and fdot ratio) now say "not significant blind" / "significant targeted" / "plausible frequency, no pulse in the fold", with "(numbers in 7.22; real-data search values left out here)".
  - 03 WARN (M82 X-2) now says "falls below the gate over the full band but passes above 3 keV".
  - 06 technical W2, and its evidence: "on a known pulsar the true signal is not always top".
- Others of the same kind that I found:
  - 02 chart: MONB, MT and OFFS (Z² ratios at known ephemerides). Their evidence, plus MONS, GE, PI, UTY's tests, SY's golden-on-real-data result and key fact 2.
  - 01 evidence: FRAME (measured gain), KEEP, C and WS.
  - 04 evidence: WHY's real candidate frequencies, and FILL's ratios.
  - 06 and 06 technical evidence: the MONITOR_TBINS ratio, and the HENzsearch nbin ratio (kept only as the sinc² formula).
  - 05 plain FRAME: the 9% is now marked as a model value.
- Kept, because they are tests, nulls, injections, simulations or models, not searches:
  - the off-axis PSF model numbers (offaxis_impact);
  - D86's injection a95 and leakage;
  - the 15.87 null crossings and the sensitivity injections;
  - the region-tool and background-fraction checks;
  - the flare amplitudes;
  - the 2.51 Hz frame Nyquist.
- Checks:
  - a re-scan finds no remaining sigma, rank or fold-ratio values;
  - coverage is still 300 nodes and 300 entries; all JSON parses;
  - check_flowcharts is clean; the 4 changed charts were re-rendered and I looked at 03.

NEEDS YOU:
- The deletions still need Alistair's yes in this terminal: the renderer (5,692 files) and flowcharts/png (8 files). Commands as in the seq 14 report.
- Still open from seq 15, with Alistair and #27: should the stacked follow-up count in verdict()? Should timing_radius be set, or the docs changed?

NEXT:
- Waiting. When the combined merge is on main: queue flow42, then write the methods text for D63-D97.
