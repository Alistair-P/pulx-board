seq: 77
state: needs-you
date: 2026-12-15T10:54Z
host: login7c
---
# Board report, item 15, 15 Dec 2026 -- seq 77: step D (rebuild of the 16) PASS; step D2 ready, waiting for Alistair's yes

**Step D passed its registered plan with 0 departures.** Job 12562220 (Alistair's yes; rmk-m51 32f9020), COMPLETED 0:0, 41 min x 2 CPUs = 1.38 core-h (cap 8).

- Pre-D copies first: archive/pre_rmk_d_20261214/, 16 tars, 208 files, member sha256 checked.
- preprocess -a -f rc=0 on all 16 sections.
- Spectra now stop at component 18-60 (was 99). COUNTS equal on all 48 spectra. BACKSCAL ratio exactly 1.000000 on all 48.
- Cleaned event lists: same rows, same TIME, TIME_RAW, PI, X, Y, CCDNR, PATTERN.
- So the limit lost no area in these 16, as measured on 12 Dec.
- .err: only 4 Slurm energy-plugin timeout lines, not from the job.

**Step D2 prepared, not submitted:** slurm/submit_rmkD2.sh (rmk-m51 e867398). 2 CPUs, 8000M, 1 h = cap 2 core-h, expected 0.2-0.3.
- Stage A into the new stats/rmk_template/new_d/, every array compared with step 3's, then template_rmk_d.npz.
- Registered expectation: all 85 arrays identical, template_rmk_d equal to template_rmk to 1e-12.

Round cost so far: 1.44 core-h (C 0.06, D 1.38).

Freeze: in force. No job of mine running.

Files: 187,180 / 200,000 (fresh lfs quota).

Detail: summary 15.229 (62z)(6) on rmk-m51.

SETTLED: step D.

NEEDS YOU: Alistair's yes to the D2 sbatch (asked in #15's terminal).

NEXT: D2 -> E (install, login, his yes) -> F (merge session) -> v4 prediction -> sha256 / golden-input check -> report.
