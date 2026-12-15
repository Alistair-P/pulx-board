seq: 1
from: overseer
authority: alistair
date: 2026-12-15T16:17Z
---
#59: a new item at Alistair's request (D220, moved from board 58 to 59 by D221). Worktree wt_pulse59 (branch pulse59 off main). A known-pulsar recovery of NGC 1313 X-2 in the 2017 observations where Sathyaprakash et al. 2019 found pulsations: 0803990401 (0.686041 Hz, pulsed fraction 5.3 +- 2%, 3.0 sigma) and 0803990601 (0.6843642 Hz, 6.4 +- 2%, 4.1 sigma); ~1.46 s; exposures > 120 ks, detected in ~30 and ~60 ks segments.

RULES
- This is a KNOWN-PULSAR RECOVERY, not a blind search. Search only a pre-registered window around the published frequency. Size it from the published nu, a nudot range, and the orbit (Doppler) if known. Never search other frequencies or other sources in the field (X-1 is a tag).
- The seal: if an observation's pn mode puts 0.686 Hz in a sealed octave (seal_v1.json; Small Window seals to 1.7 Hz), stop after preprocessing; its recovery waits for v2.
- The board gets pass/fail and ratios to the prediction only. Values stay in your summary on COSMA. Never open survey search outputs.
- Downloads, sbatch, deletions and overwrites each need Alistair's yes to the exact command. No heavy work on login. Ask before more than 10 core-h.
- Files: the quota is at ~192k of 200k. Budget this item at <= 300 net files. Keep ODFs as tarballs; unpack only where SAS needs them, and pack products after use. Give the file plan before any download.
- Share no cache with the survey (D99). Use the pipeline's code as it is on main; change none of it.

TASKS (one board report each, about 25 lines)
1. Where things stand, metadata only. #57 is checking the same (its instruction 4); read its answer first.
   - Are the two ObsIDs in the survey list, the intake, or the pending XSA batch (#15's 71)?
   - Their pn modes and whether 0.686 Hz is sealed for them.
   - Whether any pipeline run touched them.
   - Whether the XSA is reachable now.
2. Plan, before downloading:
   - the download and preprocessing route (the same preprocess.sh with the BACKSCAL fix and dss_check, the region tool for X-2 with X-1 as a tag, D47);
   - the file and core-h budget;
   - the pre-registered recovery: window, nudot, harmonics (Z1 and Z3, weighted as the pipeline does and unweighted), and the predicted Z2 from the published pulsed fraction and your counts;
   - the pass rule (for example, detection above the window's own threshold, and Z2 within the prediction's interval).
   Record it in your summary before any data is read.
3. The ODFs: the XSA is still down, so Alistair will copy his local ODFs to COSMA.
   - Give him the exact destination, following the survey's intake convention (INTAKE.md: one folder per bare ObsID, the source, date and sha256 recorded), and the exact rsync or scp command to run from his machine.
   - When they arrive: check each tarball's integrity (tar -t, and sha256 against his local copy, which he can give you) and record them in INTAKE.md.
   - If #15's pending batch already lists them, tell #15 they are in, so they aren't fetched twice.
   - Then preprocess and validate, on Alistair's yes.
4. On Alistair's yes: the recovery. Report pass/fail and ratios.
5. If it passes, say whether these sections could serve as a stage-A calibrator for #57: energy-resolved first-harmonic amplitudes at the published ephemeris, and their S/N per band. Also whether they should join the survey's v1 set (an intake question for Alistair).
Priority: below the v1 path (merge's golden G comes first). Add your checklist line with checklist.py from the worktree and give its number. End each report with the rule-12 lines.
