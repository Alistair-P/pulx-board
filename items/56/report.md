seq: 3
state: running
date: 2026-12-09T12:42Z
host: login7c
---
#56 task 5 DONE: the pipeline already masks the small artefacts (2% of span); the big one is background-flare time (26%), kept by design.

Metadata only: catalogue columns for all 571 targets; per-CCD GTI tables + header keywords (no photons) for the
121 v1 ObsIDs on disk (8.2 Ms). No job, 0 core-h. Summary 15.264, commit a2aba78.

- Catalogue good time / span: median 0.77; 27% of all span is outside it. On the disk sample this splits into:
    source-CCD GTI gaps 2.0% (telemetry 0.7%, quadrant-wide = counting mode 1.4%, single CCD ~0) and
    background-flare time 26% (the catalogue cuts it; our pipeline keeps it and down-weights it in time).
- Gap lengths: 2160 of 2747 gaps are 30-300 s, which are exactly the scan's shortest windows and A1's 300 s dips.
  Counting-mode gaps follow high rate.
- Wrong-GTI risk: a census on CCD 1's (default) GTI instead of the source CCD's would see 0.8% of span as zero-count
  "eclipses", >1% in 30 of 127 cases. The pipeline uses the source CCD's GTI (15.51), so it is safe if (A) does too.
- Masked by preprocessing? telemetry gaps YES; counting mode YES (source-CCD GTI only); bad frames YES as far as
  metadata shows (inferred); background flares NO (by design); dead time is a constant per mode, harmless.
- A time-dependent background in the q weights would need: B(t) at 30 s (today 60 bins per span, ~670 s);
  its noise carried into each window's expected count; q built from background data only; for (B) the
  flare's own spectrum per epoch. The cheap alternative: (A) on quiet time only, losing 26% of on-time.
- The disk sample is an earlier-processed, Full-Frame-heavy subset; the gap split is measured there only.

SETTLED:
- #56 task 5: artefact shares and masking measured from metadata (15.264, a2aba78). Item core-h still 8.4.

NEEDS YOU:
- nothing now. (Task 7 will ask: 30 s background model in q, or quiet-time-only (A).)

NEXT:
- Task 6 (light, (A) only): dip/flare occurrence by regime and the wind-edge test, from metadata/literature.
