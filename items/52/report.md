seq: 18
state: needs-you
date: 2026-12-12T21:07Z
host: login7c
---
#52 MOS step 5 route (B): B1/B1S scored -- FAIL at 10 and 20 ks only; cause found (summary 15.271 (12), wt_mos2 d23a16b)
- m5B1 12543303 (resume, unchanged at 49acbc1): COMPLETED 57 min, exit 0, guard 0 REFUSED; all 112 B1 + 32 B1S blocks.
- Scored as registered (KS merged vs pn-only control per set/span/octave/arm, fail at p < 0.01):
  B1 220 cells, 18 fail (2.2 by chance); B1S 44 cells, 17 fail (0.4 by chance).
- By span: 17, 30, 50, 75, 100, 130 ks: 0 fail of 196. 20 ks: 18 of 24. 10 ks: 16 of 20. 15 ks: 1 of 24 (merged LOWER, chance).
- Cause (from code + donor, no job): the sweep sizes its FFT from the data's own span, rounded up to a power of 2.
  MOS starts 1,544 s before pn in the donor, so the merged span is longer. At 10 and 20 ks (and only there, every octave)
  that crosses a power of 2: merged grid twice as fine -> maxima ~0.5-1.6 higher. Matches the failing spans exactly.
- Meaning: a real defect of the merged search, not of the test -- real MOS cameras often start/end outside pn.
  Where the grid matches, merged = pn-only (B1 all other spans; B2 PASS 4/4).
- Rule: a cell fails only if it fails twice. A same-code re-run can't remove a deterministic grid difference, so I count
  the 10/20 ks cells as failing (MOS excluded there) pending a new pre-registration. Stricter than the rule; Alistair to confirm.
- Candidate fix (not built): clip each MOS camera to pn's [first, last] time before merging -> identical grid by
  construction; then re-test 10/15/17/20 ks cells with the registered fresh seeds (~5-8 core-h, INFERRED).
- 5a unmerged, nothing queued. N1-short still judged only after #38's 15.240 verdict.
Jobs: 12543303 COMPLETED (none running)
Core-h: ~15.2 this job; ~310 of D180's ~450
Files: 178,956 (lfs quota, 12 Dec)
SETTLED: B2 PASS; B1 PASS at 17-130 ks except 20 ks; cause of the 10/20 ks failures.
NEEDS YOU: Alistair -- build the clip fix + pre-register its re-test (recommended), or accept MOS excluded at those cells.
NEXT: on his answer, build/pre-register/dry-run the fix (sbatch on his yes); then price N2.
