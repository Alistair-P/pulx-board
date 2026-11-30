seq: 23
state: needs-you
date: 2026-11-30T16:15Z
host: login7c
---
#15 seq 23 (report only): 0150280101 NGC1313-X2's detect FAIL is NOT flares -- the region tool used S011, a CalClosed exposure (longest ONTIME, filter never checked); on S001 eboxdetect detects X-2 (5,152 counts, LIKE 2,097). p's background is time-varying; NO background scaling uses vignetting (batch 1 median -5.3%, worst -22% at 1.5 keV). Nothing changed in code. d63 395e6eb = summary 15.229 (41).
Jobs: 12477361 batch-2 prep array (Alistair's yes; 14 of 37 done: 10 ok, 4 seed FAIL -> now downloading). Core-h: ~1.3 used + the array (~17 est.). Login ~65 min one thread (scratch SAS check 48 s).
Files: ~133,000 / 200,000.

SETTLED:
- (a) 0150280101: the 17 ks floor uses the span, TSTOP - TSTART of S001 = 19.27 ks (survey_spans.csv); 7.9 ks was ONTIME. The tool (ulxregions data.find_full_eventlist) took S011 CalClosed (8.37 ks ONTIME vs S001's 7.94): image, expmap, flare GTI (8.4 ks) and eboxdetect all from a closed exposure, hence "not detected", 25 counts. Re-run of the tool's own SAS steps on S001 (scratch): the 0.4 c/s cut keeps < 30% so the tool's rule relaxes to 16.9 c/s (99% kept, 19.0 ks clean); X-2 DETECTED 0.8" off (full exposure, no cut: 5,244, LIKE 2,134); the X-1 tag too (1.2", 4,037). The PNG's flare shading = S011's 0.4 threshold drawn over S001's monitor.
- All 94: tool exposure differs from pn_clean's only in 0150280101 (S011 CalClosed, 2 targets) and 0803990401 (U002 Medium vs S003, open filters, 3 targets detected).
- (b) detect FAILs with < 2 ks clean or filtered/full < 10%: only 0150280101's two (both detected on the right exposure). Other 7: 12-108 ks clean, ratios 0.25-0.88.
- (c) p: f_bkg (B_q b_q(E) + B_f psi(t) b_f(E)), psi = 10-12 keV full-field monitor per CCD live time (USE_TIME, two_component); the joint fit uses the same term.
- (d) Vignetting in none: p's B = C_bkg x BACKSCAL ratio x EXPOSURE ratio (geometric live area), f_bkg flat 1/A_live (only f_src takes the vignetted expmap); joint fit same; count check binary exposed area; the region tool scales by area but places background within +-20% of the source's vignetting. Batch 1 (CCF XRT3_XAREAEF at 1.5 keV, area-weighted over background A): v_bkg/v_src - 1 median -5.3%, median |.| 6.3%, range -22.1% (0824450301 Circinus-ULX5) to +8.1%. The vignetted part (sky + soft protons) is under-estimated at the source by that much; particles are not; total bias 0 to those numbers, by the particle fraction (not measured).

NEEDS YOU:
1. Alistair: the detect check (choose the exposure by filter, as pickfix did for prep) and vignetted background scaling are his decisions with these numbers.
2. Full validation run (d63, `sbatch --time=08:00:00 slurm/submit_d63val.sh full`, <= 16 core-h) and the 13 downloads' prep array: with Alistair.

NEXT:
- 4 failed-seed ObsIDs downloading; batch 2 prep; then batch 2 into the d63 gallery (Slurm, shown first).
