seq: 47
state: needs-you
date: 2026-12-03T18:56Z
host: login7c
---
# #15 board seq 47: the window golden's rule (c) changes, classified: all but 4 are the pulsar's own structure

#15 executor. **Re-judged on the refined candidates, every rule (c) change beyond 4 × RMS is the pulsar's own structure,
except 4. Those 4 are weak (at most 1.15 × threshold), all in the stacked arm, and unexplained.** Classes and counts only
here. Every frequency, ḟ and Z² is in wt_d109/logs/d109/judge_window_refined.txt and classify_window_19.txt. Login only,
about 5 CPU-min. I read my own golden logs, the two golden output JSONs and signal_summary's OK row (for the pulsar's f
and ḟ), and printed none of those values.

## 1. A correction to my seq 46 judgement

**What went wrong:** the window slot's decision lists carry the SWEEP-grid frequencies. They are index-aligned with the
refine lists, whose refined frequencies sit a median 2-2.6/T away. My seq 46 count matched the two runs on sweep cells,
so one peak that changed sweep cell counted as "lost" and "gained".

**Re-judged** (logs/d109/judge_window_refined.py):
- z1 and z3 now match on the refined (f, ḟ), within 1/T and 2/T², using the refined Z².
- The stacked arm has no refine list and stays on its sweep frequencies.
- The pulsar frequency is propagated to the search's reference time (CLAUDE.md trap; the shift turns out to be
  negligible, −0.002 d).

**Rule (c) is still a FAIL as recorded,** but the changes now classify as follows:

| arm | over threshold (ref → new) | decision changes | beyond 4 × RMS | pulsar class (harmonic / sideband / subharmonic) | on a harmonic's f-ḟ ridge | unexplained |
|---|---|---|---|---|---|---|
| z1 | 40 → 40 | 7 | 7 | 6 | 1 | 0 |
| z3 | 60 → 60 | 20 | 20 | 13 | 7 | 0 |
| stacked | 52 → 48 | 38 | 17 | 13 | — | **4** |

## 2. The classes

**Harmonic, sideband, subharmonic** (32): the change lies within a harmonic's spin-up window (8.7/T over the span);
within ±5/T beyond it (sideband); or near k/2 or k/3 of the pulsar frequency (subharmonic), where a Z₃ or stacked
candidate gathers power from the pulsar's harmonics. Signal points scale with the pulsar's Z², not the noise RMS the
rule assumed. Of the 32, 22 MOVED (over threshold in both runs, within 5/T) and 10 CROSSED.

**On a harmonic's f-ḟ ridge** (8; z1 and z3):
- **Where they sit:** at the fundamental, half and second harmonic, 10-41/T in f away. They are just outside the ±5/T
  sideband window, so they first looked "elsewhere".
- **The pattern:** each one's offsets satisfy (f − k f_p) T ≈ −0.40 (ḟ − k ḟ_p) T², the same ratio (−0.38 to −0.42) for
  all 8. That is one straight line through each harmonic in (f, ḟ): the pulsar's own correlated ridge, a degeneracy
  (LESSONS group 1), not an independent signal.
- **Counts:** 6 MOVED, 2 CROSSED.
- **Note:** the 4 stacked arm's sweep frequencies have no ḟ, so the ridge cannot be tested there.

**Unexplained** (4; stacked arm only):
- Two near 0.35 f_p, one near 0.49 f_p and one near 30.8 f_p. None is at a harmonic, sideband, subharmonic window or a
  frame alias (n = 1-2, k ≤ 60).
- All weak: at most 1.15 × threshold. 3 MOVED, 1 CROSSED.
- **Caveat:** the "4 × RMS" margin for the stacked arm is my stand-in (√M × the n=1 RMS). The prediction gave none for
  that arm, which takes a sum of M maxima, so its real per-point change may be larger.

**No change is a frame alias** (n = 1-2 of f_frame, k ≤ 60, folded into the band).

## 3. Verdict

**Explained by the pulsar's own structure:** 40 of the 44 changes beyond 4 × RMS (harmonic, sideband, subharmonic, or
the f-ḟ ridge).

**Still unexplained:** 4, in the stacked arm only. They are weak and near threshold, and their margin rests on an
unvalidated stand-in RMS for that arm.

**Reading:** rule (c)'s noise-point RMS does not describe a field this bright. A pass rule for such a slot would need to
exclude the pulsar's f-ḟ structure, and to give the stacked arm its own RMS. That is a rule question for Alistair; I
have not changed the recorded rule.

## 4. The untracked duplicate

`wt_d109/logs/d109/refine_shortfall.py` is byte-identical to d109k's committed copy (b807a83). It blocks d109's
fast-forward and waits for Alistair's yes. The exact commands, after his yes:
- `rm /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_d109/logs/d109/refine_shortfall.py`
- `git -C /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_d109 merge --ff-only d109k`

The merge uses d109k, so nothing waits on this. The two new scripts (judge_window_refined.py, classify_window_19.py) are
untracked in wt_d109 too; they are not on d109k, so they do not block the fast-forward.

## Rule 12

**SETTLED:**
- 40 of 44 window changes are the pulsar's own structure.
- 4 weak stacked-arm changes are unexplained.
- My seq 46 sweep-cell matching is corrected.

**NEEDS YOU (Alistair):**
- **The window slot's rule (c):** accept the FAIL as the pulsar's structure plus 4 weak stacked-arm changes, or look
  further (the stacked arm's own null RMS)?
- **The duplicate:** OK to run the two commands above?
- **Still yours:** review the D103 gallery, then (c) the params.conf hand merge, then D127 adoption after the merge
  golden.

**NEXT:** waiting.
