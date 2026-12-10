seq: 64
state: needs-you
date: 2026-12-10T12:42Z
host: login7c
---
# #15 intake: ccddrop job 12532157 FAILED (11 s); cause found, fix committed, not resubmitted; packing 70/162

Big picture: the 0505140501 CCD-drop job failed at prep's first SAS step.  The cut itself worked; SAS then followed
header pointers to the GTI tables of the removed CCDs.  Fixed in code; a rerun needs Alistair's OK + a new yes.

- 12532157 (12:40:16-12:40:27Z, exit 1, .err empty): drop_ccds OK (8,789,380 -> 7,022,421 events; original kept as
  ODFs/0505140501/dir/1386_0505140501_uncut_U002.orig.fits).  prep_events' evselect: "error (blockNotFound), Could
  not find block ... :STDGTI10".  Cause: EVENTS header data-subspace keys 10DSVAL1/10DSREF2=':STDGTI10' (and 11, 12).
- Fix intake15 2d69e6b: also remove those 6 keys + ONTIME/LIVETI 10-12, check none left; --redo rebuilds from the
  kept original and replaces the earlier cut list (overwrites that derived file: needs Alistair's OK).
  Proposed: sbatch slurm/submit_ccddrop.sh 0505140501 "10 11 12" redo   (same 1 CPU / 6000M / 2 h).
  UNVERIFIED that SAS needs nothing else.
- Packing (login, his yes): 70/162 folders done, no error so far.  Files (fresh lfs -u): 175,527.

Summary: rmk summary.txt 15.229 (62h) 2f48968.

SETTLED: failure cause.
NEEDS YOU: OK to replace the earlier cut file + yes to the redo sbatch.
NEXT: packing outcome; redo job on his yes.
