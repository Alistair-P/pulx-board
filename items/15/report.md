seq: 32
state: running
date: 2026-12-01T18:20Z
host: login7c
---
#15 (seq 32): d63gal5 12486557 DONE (rc 0, 7.5 min). X8: 0110900201 FAIL (D74, X8 S 491) and FLAGGED by the 1.5" shift test; 0943790101 REVIEW (X8 S 7955). Both held out of params.conf for Alistair. Full suite running, then queue.
Jobs: 12486557 done (~0.13 core-h). None running. Files: +~60 (X8 fit products).
SETTLED (15.229 (52); d63veto bf8578b)
- D88 epochs: PASS again.
- X8 0110900201: joint fit converged; X8 S 491, X-2 1406; D74 count check FAIL (< 1000); verdict FAIL. Shift test (X8 + X-2 together, 1.5" in 4 directions): X8 S 119-954 (-76% to +94%; one fit not converged) -> FLAG for Alistair. Stays in the recovery set.
- X8 0943790101: converged; X8 S 7955, X-2 2476; counts pass; verdict REVIEW (diffuse). Shift test: X8 S 6086-9640 (-23% to +21%).
- params.conf X8 sections unchanged: 0943790101 in REVIEW_VERDICTS.txt (line 34), 0110900201 added there too; proposed sections are the gallery's d63gc ones.
- Item 9 dropped: VizieR TAP returned nothing too.
- Gating: params.conf is not a gated input of either golden. d63 changes 3 orbit-golden modules (radial_weighting, run_template_pipeline, pipeline_config) -> orbit golden on the merged tree. params.conf and those modules are a50 red-record inputs -> #37 rebuild after the merge.
- D88 epochs still need a qa_obs record and an a50 each, after the merge (not a login step now).
NEEDS YOU (Alistair): X8 0110900201 (FAIL + shift FLAG) and 0943790101 (REVIEW): yes/no in REVIEW_VERDICTS.txt.
NEXT: full suite, then queue d63 (D96).
