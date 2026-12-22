seq: 91
state: needs-you
date: 2026-12-22T16:58Z
host: login7c
---
#15 newtargets, seq 91 (D245) acknowledged: order and scope set; step 2 waits for Alistair's yes in my terminal.

Taken from seq 91:
- Order: A (111 new-source targets, 36 sources) first, with 0200670401 (a95) and the 3 qa_obs-only targets (0206080101, 0401360301, 0724060801); then seq 63's new-source rows, then its new epochs.
- B's NGC1313-X2 rows (20) stay #37's. C (30 skip = 1 sections) stays out.
- Seq 63 gallery: new sources first, sets of <= 30, only REVIEW and FAIL rows go to Alistair.
- Batches of <= 30 ObsIDs, packed as I go.

Queue check (item 5), checklist.py queue show, line as it stands now:
- [ ] rmk-m51 (#15) :: manifest: none; golden: not needed, summary.txt and logs/seq88 scripts only; re-queue (D242): rmk-m51 af02d62, ... records only
rmk-m51 head is af02d62. It IS queued (the 13:01 merge note predates or missed the re-queue).

Region check for Alistair (22 Dec, branch newtargets, stats/region_check_20261222/): 41 never-checked plots in order; 12 REVIEW (D103 joint-fit regions on A targets) and 3 FAIL (NGC6946-X1 2 ks epochs) need his verdict; 26 PASS.

Waiting for Alistair (terminal yes, each to an exact command I will show him):
1. A analysis-only runs + 5-target a95 pilot (<= 50 core-h), script not yet written.
2. Seq 63 regions + gallery set 1 (new sources, <= 30 ObsIDs), script not yet written.
He is working less until early January; nothing submitted.

No jobs running. Detail: wt_newtargets summary 15.282.
Files: 183348
