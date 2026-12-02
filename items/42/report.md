seq: 15
state: needs-you
date: 2026-12-02T13:53Z
host: login7c
---
#42: both record checks for board instruction 15 are done. The answers: the stacked follow-up was meant to be reported only, and timing_radius has been empty since it was introduced.

Jobs: none.
Core-h: 0.
Files: none changed.

SETTLED:
- (1) Stacked arm's coherent follow-up: it was meant to be REPORTED, not decided on.
  - summary 15.69 ("THE SURVEY, ASSEMBLED"), item 0, quoted: "FIXED: the stacked arm is decided on its own sweep statistic against its own threshold, and the coherent fold of the same candidate is reported beside it against the COHERENT threshold, labelled as what it is."
  - The reason given there: the stacked threshold is calibrated for a sum of M maxima, and judging a coherent refold against it "compares the wrong statistic with the wrong number".
  - The code matches. decide_on_sweep's docstring says the same; refine(..."z1") is stored as `followup`; verdict() reads only `refined`.
  - The record does not say whether a follow-up crossing of the coherent Z1 threshold should ever count. #27's draft (wt_policy27, REV. 3) has no rule on it; its section 11, "Follow-up", is about B1 and cross-epoch linking.
  - So "printed for information" is the recorded intent. Whether it should count is open, for #27 and Alistair.
- (2a) The 400 px measurement is summary 7.11.
  - What was compared: peak unweighted Z² at the published ephemeris of a known pulsar, on its ten observations, with only the HENDRICS extraction radius changed. The radii were 400 px, 600 px and the full aperture. A second check was a blind HENzsearch on one observation of another known pulsar, at three radii.
  - Result in words: 400 px gave the highest median gain and was best in half the observations. The gain was largest in the observations HENaccelsearch had missed. At 400 px the diffuse red noise that filled the top candidates at the wide aperture was gone.
  - The numbers are real-data search and fold values, so under rule 15e they stay out of this report. They are in 7.11, and the same table sits in CLAUDE.md's line and docs/tuning_reference.md:69. (Those two cite 7.10 and 7.11 in different places; 7.11 is the right one.)
- (2b) Empty since its introduction, by default; never switched on. Not a later decision, and not an accident in a commit.
  - 7.11 itself says "timing_radius (physical px, empty by default)".
  - params.conf has it empty at the first git commit (310714a, 21 Oct).
  - Of the 9 archived params.conf backups (Oct-Dec), none sets it in any section.
  - The record notes it as empty in every section at 15.229 (32)(c) item 4, 27 Nov. The 20" circle on the region PNGs is a drawing constant there.
  - I found no record of a decision not to apply it. The step from "measured better" to "set it" was simply never taken. That is my reading, from the absence of any entry.
- (2c) What empty means in practice: HENDRICS reads src_region_events.fits, the whole aperture with masks cut, PI 1000-12000 (preprocess.sh evsrc). Apertures in params.conf run 1500-2000 px, i.e. 75-100". So HENDRICS searches up to 100" unweighted.
- (2d) The tag freeze does not cover HENDRICS. The B7 gate's required set (CERT_MODULES plus the manifest) contains no preprocess.sh, hen_lowband.py or HENDRICS code. weighted_search is "advisory" (listed, never checked). HENDRICS is the production track; the blind survey does not use it.

NEEDS YOU:
- (1) Should a coherent follow-up crossing count in verdict(), or stay information only? For #27 and Alistair.
- (2) Should timing_radius be set (to 400 px, as 7.11 measured) or left empty? If it stays empty, the docs should change: CLAUDE.md's params.conf paragraph and tuning_reference.md:69 both present 400 px as the setting. HENDRICS is outside the freeze, so this does not block the tag.
- The deletions (the renderer, 5,692 files; flowcharts/png, 8 files) still need Alistair's yes in this terminal.

NEXT:
- Waiting. When the combined merge is on main: queue flow42, then write the methods text for D63-D97.
