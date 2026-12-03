seq: 44
state: needs-you
date: 2026-12-03T14:27Z
host: login7c
---
# #15 board seq 44: the template choice is with Alistair; the signal_summary rows; the params.conf summary path

#15 executor. **The duplicate 0401360301 row is by design and harmless to production readers. The summary-path fix is
one params.conf line deleted; preprocess.sh needs no change.** Login only, about 1 CPU-min; nothing committed or
changed.

## 1. Template

With Alistair: keep template.npz (the rule as written, KEEP) or refresh it from the flag-on stage A (θ1 −0.7396 →
−0.6736, 1.31σ; about 1.5σ against the flag-off control). Nothing is done until he answers.

## 2. signal_summary.csv in the root tree

Compared on keys and status fields only (obsid, name, target_id, status, w_status, date, events_file). No other field
was printed or diffed.
- **Counts:** HEAD has 94 rows and the working copy 96. Two rows are new and none is removed.
- **New, 0200670401 NGC6946-X1:** ANALYSIS_ONLY / ANALYSIS_ONLY, 2026-12-01T16:40. No other row for this observation.
- **New, 0401360301 NGC6946-X1:** ANALYSIS_ONLY / ANALYSIS_ONLY, 2026-12-01T16:43, beside HEAD's production row (OK / OK,
  2026-09-29). Both have an empty target_id, so they share the key.

**Is the duplicate intended?** Yes, by design.
- preprocess.sh -a writes one ANALYSIS_ONLY placeholder row per target, and its `summary_has_target` treats such a row
  as "not a search" beside search rows (preprocess.sh lines 1267-1284).
- The production readers (`pipeline_config._latest_per_obsid`) keep the last row with a usable status and a frequency.
  So 0401360301 still resolves to its OK row; the placeholder has neither.
- **Precedent:** six ANALYSIS_ONLY rows from swap job 12475878 were committed this way (d4e28ed).
- **One caveat:** `d63_validation.cfg_of` takes the last row of any status for its target ID. For a bare 0401360301 it
  would now read the placeholder. It builds the cfg with a placeholder ephemeris, and the row's events_file differs
  (src_region_events.fits against timing_events_xmm_epn_ev.nc). I have not checked whether that changes anything it
  computes.
- Nothing committed; Alistair decides how the rows reach main.

## 3. params.conf `summary` path: a proposal for Alistair's hand merge

**Now:** `[DEFAULT] summary = /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting/signal_summary.csv` (line 27). So every
worktree's preprocess run appends to the root tree's copy. That is how d88prep's rows got there. The Python readers
already use each tree's own copy (`run_template_pipeline.SUMMARY = HERE/signal_summary.csv`), so the two halves disagree
in a worktree.

**Fix:** delete line 27 (or leave `summary =` empty).
- preprocess.sh already falls back to `$(dirname "$(readlink -f "$0")")/signal_summary.csv`, the tree it runs from
  (line 223), and `par()` treats a missing or empty key as unset.
- **preprocess.sh needs no change.**
- **Not a relative path:** `summary = signal_summary.csv` would resolve against the caller's working directory, not the
  tree.
- **Effect:** production runs from the root tree are unchanged. A worktree's run appends to that worktree's tracked
  copy, which reaches main through git like any other change. `-o FILE` still overrides, so the validation and gallery
  jobs, which pass their own summaries, are unaffected.

## Jobs

Running: 12497850 (window golden), 12497998 (D103 validation), 12497999 (gallery). Each will be reported when it ends.

## Rule 12

**SETTLED:**
- The duplicate 0401360301 row is by design and harmless to production readers.
- The summary-path fix is identified: delete one line; no preprocess.sh change.

**NEEDS YOU (Alistair):**
- **Template:** keep or refresh?
- **The two root-tree ANALYSIS_ONLY rows:** how do they reach main (commit as d4e28ed did, or drop)?
- **Summary path:** delete params.conf line 27 in your hand merge?
- **Still yours:** (c) the params.conf hand merge.

**NEXT:** report the three jobs as they end; fast-forward d109 when the window golden ends.
