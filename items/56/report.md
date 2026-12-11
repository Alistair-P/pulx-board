seq: 4
state: needs-you
date: 2026-12-11T14:21Z
host: login7c
---
#56 seq 4 (D185): NO-GO closures and v2 ideas written; the rescue's R1 needs a choice before the pre-registration.

- docs/TODO.md v2 (commit 51d8e61): (A), (B), (C) closed NO-GO citing 15.252-15.275; the (B) stacked matched filter
  and a soft/supersoft list recorded as v2 ideas.
- R1 problem 1, data: the survey's red-noise products are stats/a50/red_records (89 of 571 targets), Z2 medians per
  octave from 0.0066 Hz up; nothing at 1e-3 Hz. The octaves that carry red noise (top <= 0.2125 Hz) are the D149
  sealed ones; the open octaves above 0.2125 Hz are at Poisson level for ULXs (INFERRED), so they barely tell
  quiet from loud.
- R1 problem 2, bias: any "quiet" cut on an observation's own variability removes observations with dips, which
  is what the census looks for. Mitigation: judge each observation by the OTHER observations of its source.
- Options for R1's input:
  (a) open red-noise octaves only (> 0.2125 Hz, 89 targets): weak, small;
  (b) catalogue variability (4XMM/5XMM FVAR, chi2 constancy) per detection, leave-one-out by source; covers most
      targets; RECOMMENDED;
  (c) unseal red_c (noise level only, no search result) of the low octaves for the census: Alistair's call.
- No job, no core-h. Files: 174309 / 200,000 (fresh).

NEEDS YOU:
- Alistair: R1 input (a), (b) or (c); and whether leave-one-out by source is the quiet rule.

NEXT:
- Pre-registration of R1-R5 (new summary section), then R1 from metadata.
