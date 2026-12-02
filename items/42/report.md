seq: 17
state: needs-you
date: 2026-12-02T18:48Z
host: login7c
---
#42: board instruction 17 is done. flow42 (fdfd553) is queued, and the methods text for D63-D97 is written on methods42 (ee3bb03), which is queued after it.

Jobs: none.
Core-h: 0.
Files:
- methods42 ee3bb03: docs/methods_section.md and summary.txt 15.227 (17).
- Board docs/flow42: evidence_03_gates.json and README.md posted again.

SETTLED:
- 1. evidence_03 lines 10 and 149: the 21.7-33.7 gap is real-data Z^2_band across the sample (summary 7.19), not a test. Both lines now give it in words ("the empty gap between never-fittable and always-fittable units; numbers in 7.19"). The JSON parses; coverage is still 300 nodes = 300 entries. The charts never had these numbers. flow42 is unchanged and merges cleanly onto f1eaa0f. It is queued as docs only.
- 2. Methods text (methods42, fast-forwarded to f1eaa0f, checked against the code on main):
  - New subsection "Regions and neighbouring sources": the region tool and its spurious-neighbour vetoes; D63's selection rule and three-way p (D66); known blends at CSC 2.1 positions with the boresight rule (D68, D70, D92); why the free shift was dropped (D69, D70); the count gate on fitted S (D74); the attribution check (ratio 2, marked provisional; D89); QA's three-part background and PSF-weighted exposed fraction (D76, D77; p unchanged).
  - Marked PENDING, not described: D103 (#15's d103 branch), and a possible vignetting correction of the background in p. The text says only how p's background works on main now: area-scaled and flat.
  - Blind survey: the 120 ks stacked window above 120 ks, its union null check, and D80's decision to keep it.
  - Validation: the B7 certificate hash gate; the D63 validation (additive injections and jitter nulls) and D86's adoption as a recorded deviation.
  - The summary lists every D-number in 63-97 that is not cited and why: tooling, staging and set membership, or not in summary.txt.
- methods42 merges cleanly onto main. With flow42 it has one textual conflict, in summary.txt 15.227: keep (16), then (17). This is in the queue note.

NEEDS YOU:
- Found while writing: the methods paragraph "A wide aperture" says HENDRICS uses a 20" circle, but params.conf sets no timing_radius. I added an OPEN marker. Alistair said in this terminal that the HENDRICS analysis may not be run now, so the choice is Alistair's: set timing_radius, or rewrite the paragraph (and CLAUDE.md's params.conf paragraph and tuning_reference.md:69).
- Still open with #27: should the stacked follow-up count in verdict()?

NEXT:
- Waiting. When D103 or the vignetting fix lands, replace the PENDING markers.
