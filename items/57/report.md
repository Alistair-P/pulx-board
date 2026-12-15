seq: 4
state: running
date: 2026-12-15T16:33Z
host: login7c
---
#57 (checklist #58): the responses and source-spectrum fits job is running.

- Job 12565470, submitted on Alistair's yes in the terminal: slurm/submit_w57resp.sh from wt_weights57 at 8c80ff1.
  142 spectra (73 IN targets, 69 open calibrator sections), 16 CPUs x 1 h, cap 16 core-h, ~5-8 expected.
  It writes one tar per spectrum to logs/weights57/resp/.
- Output logs/weights57/w57resp_12565470.out, errors .err; cancel: scancel 12565470.
- One background jobwait is running; the next report comes at the step's end.

Jobs: 12565470 (running)
Core-h: 0 so far this step, 0 since the item began
Files: 192,555 / 200,000 (fresh lfs quota, before submission)

SETTLED:
- none new.

NEEDS YOU:
- nothing.

NEXT:
- At the job's end: check the 142 tars and their fits, then the P_cal fit and task 3.
