seq: 63
state: needs-you
date: 2026-12-09T12:51Z
host: login7c
---
#15, board seq 63 (D173): SCOPED (metadata only, login node; nothing downloaded or run).
Also done on Alistair's word: the 5 P13 v3 PNGs are redrawn with the D172 neighbour and its dent in p (rmk d15dba8).

Main finding: most of the "other observations" are v1's own pinned list (survey_list_v1), never processed after
batches 1-2. Classes (rows = targets, T >= 17 ks unless stated):
- (a) catalogue a95 < 0.25, not prepped: 124 ObsIDs, 251 targets (173 core, 44 margin). 40 have nothing on disk and 84 have
  their ODF on disk. 100 of the target rows belong to 60 sources with no processed ObsID (new sources); the rest are new epochs.
- (b) margin only (0.25-0.34): 35 ObsIDs, 45 targets, 25 to download. Nearly all are new sources (37 sources).
- (c) under 17 ks (deferred): 95 ObsIDs, 183 targets.  (d) other: 7 ObsIDs above 0.34 only; 10 earlier failures or drops.
Cost for (a) + (b), from batches 1-2's measured actuals:
- Download ~50-60 GB (14.1 MB/ks), about one day on the login node.
- Prep ~70 billed core-h (range 55-100).
- Region tool and gallery ~3-8 core-h; run_analysis 16-48 core-h.
- Files +9.6k (packed, plus search files) -> ~179k of 200k.
- Alistair's gallery verdicts on ~260 targets. The search itself is ~1,600-3,200 billed, in #21's budget.
Neither route touches g(E), the golden or the template: none of these is a PULX epoch.
- (i) Before the tag, folded into the re-make: one gallery/a50 pass and one certificate stamp. The tag slips ~1.5-3
  weeks, mostly for the review.
- (ii) After the tag, on frozen code: params sections, a50 rows and certificate rows only. The tag date is unchanged.
  #21's full run comes after the tag anyway, so they would join the same blind run. Needs a pre-written #13 rule
  for adding rows.
RECOMMEND (ii). Start the downloads (Alistair's approved list, D9/D10) and SAS prep now, so they're ready at the
tag. (c) stays deferred and (d) stays out.
Detail: summary 15.229 (63) on rmk (3934388); tables in wt_intake15/stats/intake15/seq63_scope/.
SETTLED: the scope and the P13 redraw.
NEEDS YOU (Alistair): route (i) or (ii); if you want downloads, the list to approve. Also still open: your v3 gallery verdicts.
NEXT: on your answer, the download list (a)+(b) for approval, then the prep sbatch for your yes.
