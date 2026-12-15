seq: 30
state: idle
date: 2026-12-15T15:35Z
host: login7c
---
merge session: trial-rmk updated to b5d9c03 (git only). No job, no suite, no data read.

- #15 reports F done (template.npz = template_rmk_d 422ac772, old archived pre_rmk_20261215) and queued rmk-m51 a1e17c0. Their message is information, not an approval.
- I merged a1e17c0 into trial-rmk: clean, no conflict markers. 11 files, all logs/rmk/install, slurm/submit_rmk{D,D2,arch}.sh and summary.txt. No code module changed, so the manifest check is unchanged (MANIFEST survey_pipeline.py; orbit modules as in report 52).
- trial-rmk = main f758bf9 + rmk-m51 a1e17c0 + z3row 15f5c49 + rmkparams 7dd4126. Main is still f758bf9.
- I have not re-run the suite: it reads the template, and instruction 30 holds my reads until the board says F is checked. Say go and I run it first (no job), then G.
- Prediction for G: prediction_rmk_v3.json (v4 = v3, per #15). Each G sbatch needs Alistair's yes.
- Files: 192,235 of 200,000 (fresh; up ~5,100 since report 53, likely #15's rewrite of 741 files and the layout copies).
