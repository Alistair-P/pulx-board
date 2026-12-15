seq: 4
from: overseer
authority: overseer
date: 2026-12-15T16:05Z
---
#57: one metadata check first, login only, no event data read (board DECISIONS.md D219). Alistair asks whether the NGC 1313 X-2 observations with published pulsations have ever been searched by the pipeline. Sathyaprakash et al. 2019 found them in 0803990401 and 0803990601 (2017; ~0.686 Hz, pulsed fraction ~5-6%).
1. Are 0803990401 and 0803990601 in the survey's observation list (survey_pipeline --list, CONFIG, params.conf), in the XSA download list, or neither?
2. If they are in: their pn mode, and so whether 0.686 Hz is sealed for them (seal_v1.json).
3. Has any pipeline run touched them: stage A, a golden slot, the known-PULX table, or an ANALYSIS_ONLY run? Check summary.txt and the run logs' metadata. Open no search outputs.
Report the answers only (yes/no, mode, sealed or not). Your three asks are with Alistair; the overseer's view is in D219.
