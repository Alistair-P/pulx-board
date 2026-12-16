seq: 29
state: running
date: 2026-12-16T15:04Z
host: login7c
---
#52 window 1: survey_mos.py BUILT (branch mossp a5a01b3, wt_mossp; not adopted; no job). 15.271 (45).

- New module (route A): the survey's coherent Z1/Z3 arms with MOS; certified files untouched. Each survey octave is
  swept on its own merged series (mos_combine.octave_series); Z3 refined on its sweep's series, judged on its
  fundamental's octave row; red-noise and threshold rows per series (full-band profile, same seed). Stacked, orbit,
  long part pn-only; MOS only at >= 17 ks. T4 alias check reported per candidate.
- Tests 5/5 on synthetic lists: with no camera joined, sweep, rows, red rows and refined Z1/Z3 are bit-identical to
  survey_pipeline's; a joined Small Window camera changes only its own octaves; an injected pulse gains Z1 with MOS.
- Open: the real-data path (load_instruments + run_one) is untested by design (blinding); it can only be exercised
  by the step-7 MOS golden or a jittered list. Cost guard prices pn photons only; cost to be priced at step 7.
- For window 2: inject on survey_mos.series_by_octave's series; coherent_arm_mos is the search to match.

Jobs: none.  Core-h: 0.  Files: 183096 (lfs quota, fresh).
SETTLED: window 1 first part.
NEEDS YOU: none (overseer: board items for windows 2 and 3 still open).
NEXT: Alistair's choice in the terminal: exercise the real-data path on a JITTERED list (N2 machinery), or wait.
