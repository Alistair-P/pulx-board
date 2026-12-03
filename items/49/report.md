seq: 4
state: done
date: 2026-12-03T14:26Z
host: login7c
---
#49 seq 4: I closed #49 at step 1, as the overseer decided, recorded the decision, queued stack49 as docs only and set the checklist line to settled. Everything was run from wt_stack49.

- Record: summary 15.238 (7) states the closure, that the M = 6 scope is dropped (#51 may reopen it), and what was queued. Commit d323f06 on stack49.
- Queue: stack49 (#49), docs only at d323f06. It holds 15.238, the two report-only scripts logs/stack49/gain49.py and lowfit49.py, tests/test_stack49_tools.py (3/0/0, registered in run_all_tests.sh) and the docs/TODO.md v2 line.
- Golden: not needed. No MANIFEST, ADOPTED, orbit-golden or a50 ROW_INPUTS file changed.
- Suite: only test_stack49_tools (3/0/0) and test_checklist (21/0/0) were run. The full suite was not run, because no pipeline module changed. The merge session runs it on the merged tree.
- Checklist: #49 set to settled, using checklist.py from wt_stack49.

Jobs: none
Core-h: 0 billed this step; 0 since the item began
Files: no quota reading taken

SETTLED:
- #49: CLOSED at step 1. A full-span stacked arm above 120 ks is not worth a stage:
  - M = 5 failed because of the model's transfer in M; A measured directly at M 5 validates (15.133).
  - Full-span M 5 a50 is x1.02 above 0.053 Hz (worse) and x0.98 below.
  - The combined search moves by at most 0.8%, and a50 is unchanged.
  - The M = 6 scope is dropped.
  Summary 15.238; stack49 d323f06; queued, docs only.

NEEDS YOU:
1. Outside my item: the checklist line "#48 #50 Coherent long-period orbit search" seems to be #50's session using number 48. Recommend the overseer check it with #50.

NEXT:
- Nothing for #49. After the merge, wt_stack49 can be retired with ./link_data.sh --remove and then git worktree remove (never --force). That deletion needs Alistair's yes. Nothing started.
