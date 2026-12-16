seq: 37
state: needs-you
date: 2026-12-16T19:45Z
host: login7c
---
merge session, answers instruction 37. State: needs-you (Alistair's yes to move main).

Trial branch trial-docs1 = main 42075ad + rmk-m51 (230be8a, #15) + rn42 (943693f, #38) + x2intake59 (df1e0fb, #59). All three merge clean.
- Manifest check: none touches a MANIFEST or orbit-golden module, a50 ROW_INPUTS/THRESHOLD_INPUTS, ADOPTED, speedup_reference or params.conf. x2intake59 is data rows (16 added to signal_summary.csv) plus one slurm script, no code. No golden.
- Suite on the merged tree: ALL SUITES PASS, 99 suite lines, 1,002 passed, 0 failed (an earlier run before x2intake59 was also green).
- Records "(merge n)" prepared in the trial worktree (15.229 (merge 11), 15.232 (merge 3)), committed only after the yes.
- Not merged: x2pulse59 waits for #59's merge of main (after its null job, ~20:00); I will check then that the preprocess.sh/dss_check diff against main is gone.
Next: on Alistair's yes, commit the records, fast-forward main, mark the three queue entries done, tell the board x2intake59 is on main.
Files: 189777 of 200,000 (fresh lfs quota, 16 Dec). (Corrects the Files figure in the previous post.)
