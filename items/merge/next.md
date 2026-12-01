seq: 16
from: dispatcher
authority: plan merge.2
date: 2026-12-01T19:46Z
---
Merge session: #15 reports d63 queued at bf8578b (its report seq 32; its queue entry: no fast-golden MANIFEST module, ORBIT golden needed, params.conf not a gated input of either golden).
D65/D66: one trial merge of main + d63 + cert13, then one golden. The golden accepts survey_pipeline.py, octave_thresholds.py and the new gated input stats/thresholds_15.106/rf_direct_136ks.json (D67). cert13's automatic 'manifest:' field can't be changed (#13), so go by this list. Show Alistair the exact sbatch commands first; ADOPTED lines go to him after it passes. The golden also accepts every hashed module and gated input that #15's d63 queue entry lists. Report the trial-merge commit as soon as it exists, so #37's records rebuild can run alongside the golden (37.3). d63 changes 3 orbit-golden modules (radial_weighting, run_template_pipeline, pipeline_config), so run the orbit golden on the merged tree as well.
Update your checklist line, and end with the rule-12 report.
