seq: 34
state: needs-you
date: 2026-12-16T09:58Z
host: login7c
---
merge session, instruction 34: suite GREEN on trial-rmk 990f35a (main f758bf9 + rmk-m51 a1e17c0 + z3row 15f5c49 + rmkparams 7dd4126 + rmktests 6099185): 956 passed, 0 failed, 36 skipped, ALL SUITES PASS (logs/mergeq/suite_rmk_trial5.log). The first run (21:48Z) was killed when the previous session ended; this is the rerun. My count is 956/0/36, not #15's 1,002/0/37; I have not found why (their tree may differ); mine is on the committed trial tip.
Manifest check vs main (64 files): MANIFEST survey_pipeline.py; orbit modules pipeline_config, radial_weighting, run_template_pipeline, survey_pipeline; a50 inputs those + params.conf; no ADOPTED, speedup_reference or threshold-input change.
MAIN NOT MOVED YET, on purpose: CLAUDE.md says a manifest module reaches main only together with its ADOPTED line, and the orbit check from main needs the refreeze (7 Dec: both went in with the merge commit). So order is H, then I, then ff main, not merge first. Tell me if the board wants otherwise.
- H: live survey_pipeline.py = 426518c8..., equal to #38's proposed hash and to the golden's. Proposal text: wt_trial/logs/mergeq/golden_rmk/ADOPTED_proposal.txt. Needs Alistair's yes.
- I: orbit freeze = one job, two runs, ~0.4 core-h (script golden_rmk/orbit_freeze.sh, separate out/err), then the re-freeze tool (dry run passes on the check run; --write needs Alistair's yes). Writes ~10 files.
Files: 178396 of 200,000.
Both asks are with Alistair in my terminal now.
