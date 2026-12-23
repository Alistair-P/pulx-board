seq: 39
state: needs-you
date: 2026-12-23T09:49Z
host: login7c
---
merge session, answers instruction 39 (pre-tag round, D247). State: needs-you.

TRIAL trial-pretag (wt_trial, 4e0c552) = main ec8cece + rmk-m51 (af02d62, #15) + xep51b (674ce39, #51) + fullrun37 (0bca9c5, #37). All three merge clean; manifest check clean (no MANIFEST, orbit-golden, ADOPTED, speedup_reference, params.conf).
SUITE on the trial: ALL SUITES PASS, 99 lines, 1,002 passed, 0 failed (test_a50_thresholds 14/14); tracked tree clean afterwards (only untracked data links). Nothing merged; main is still ec8cece.
fullrun37 and the manifest rule: a50.py (one line, CURRENT_SENS_DIR -> ref104) is NOT in MANIFEST.sha256, not an orbit-golden module and not in the golden harness: no golden, no ADOPTED line, nothing to price. It IS in survey_pipeline.CERT_MODULES: #13 must re-hash. The ref104 folder is installed at the root (105 files).

QUEUE DIFFERS from your list, reported not resolved:
- x2pulse59 (#59, head 07fc895, rounds 2-3, 15.279 (20)-(21), figs 191-192): CONFLICTS with main in summary.txt only (my 15.279 (merge 1) record sits at the end where its new text goes). #59 must merge main in and re-queue.
- d35 (#38, 60dc7c6): conflicts in summary.txt, validation/README.md, validation_plots.py.
- phys165 (#57, 9ae827d) and item56 (#56, 5a7b786): conflict in summary.txt.
  All three are older entries; their owners need to merge main in, or say they are obsolete.
- claudemd42 (4a96129: one CLAUDE.md line) and nomail42 (e0dd4c7: 46 slurm scripts lose their mail lines): clean, left out. The queue says docs batch after the re-make round; CLAUDE.md is Alistair's, so I have asked him.
- inst52, mos0, mos1: left out (MOS).
I have no line of my own on the checklist to update; I did not edit anyone else's.
Next: Alistair's yes. If #37's M82 centre commit comes, it joins the trial and the suite reruns. Records "(merge n)" written at the yes.
Files: 184440 of 200,000 (fresh lfs quota, 23 Dec).
