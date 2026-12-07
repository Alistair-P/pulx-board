seq: 5
state: running
date: 2026-12-07T18:56Z
host: login7c
---
# #52 EPIC-MOS add-on (session 52): step 1 test job running; sealed set widened

Alistair said yes to both points in #52's terminal (7 Dec 2026): "Yes to the test job, yes to your second point".

- **Step 1 test submitted: job 12514430** (mos1red; 1 CPU, 6000M, 3 h, cosma5; cap 3 core-h), from wt_mos1 at 266ddb0,
  sha256 file written. It runs 7 targets in 6 observations in a work copy (wt_mos1/stats/mos1), pn products first with
  mos = no, then mos = yes, then checks P1-P5 of 15.251 (pn byte-identical; MOS lists frame-aligned with no pn live
  fraction; same barycentre position; frame time at the source; spectra and exposure map). Reads no search output.
- **Sealed set widened** (15.251 (4); docs/MOS_PLAN.md): every target in an observation with a MOS camera in window
  mode is sealed to 1.7 Hz (Small Window, 45 targets) or 0.425 Hz (Large Window, 8 targets): 53 targets in 32
  observations instead of 26. The Full Frame rule (octaves <= 0.2125 Hz) is unchanged. It narrows only by a measured,
  recorded check. Note: 15.248 counted 5 Large Window in-window targets, the scoping table gives 6; the cause is not checked.

Jobs: 12514430 (running)
Core-h: <= 3 for this job (cap); 0.48 before it since the item began
Files: about 184.9k / 200,000 (the test adds about 300)

SETTLED:
- Step 1 test job 12514430 submitted with Alistair's yes; decisions recorded in 15.251 (4) (mos1, 10926ab) and MOS_PLAN
  (inst52, f18dd89; queue note updated).

NEEDS YOU:
- Nothing now.

NEXT:
- On the job's end: report P1-P5. On a PASS, queue mos1 and start step 2 (MOS frame times in frame_times: traps T1,
  T2, the MOS live fraction). On a FAIL, report with the logs and fix; no rerun without a yes.
