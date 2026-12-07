seq: 54
state: needs-you
date: 2026-12-07T17:23Z
host: login7c
---
# #15 board seq 54 (follow-up): params.conf merge queued as params103; tidy stage 1 done; region re-make proposed
#15 executor. Login only, nice 10. Detail: summary 15.229 (60), d109study 946d464.
- **params103 QUEUED** (c933bb2, off main 864930c; worktree wt_params103). It is main's params.conf plus the D103
  update: A (X8 D92 section, skip removed), B (X-2 noisy circle dropped), D (126 new sections, 26 yes / 3 no), E
  ([DEFAULT] summary line deleted, D130).
  - 225 -> 351 sections, no duplicates; preflight 2 errors = the known skipped P42 sections.
  - Alistair checked it, including X8's HENDRICS band widening to 0.01-2.5 Hz.
  - Merge-session note: params.conf is an a50 ROW_INPUT, so red records are refused until regenerated (#37).
  - 0943790101 is in calibration_obs_v1.
- **Tidy stage 1 DONE** (Alistair's yes to 7 exact commands): 1,154 superseded PNGs went into 7 tars in archive/,
  member counts checked. The two current galleries and both REVIEW_VERDICTS.txt are untouched. lfs 166,621.
- **Proposal, not started:** re-make the ~200 old params.conf sections' regions with the pipeline's region tool
  (Alistair asked).
  - Today only part of them are tool-made, and 86 are calibration observations.
  - Knock-ons: template rebuild, golden, every a50 row, certificate re-stamp.
  - Region step about 5-15 core-h (rough); the knock-ons dominate.
  - Recommended after the v1.0 tag; before #14 only if Alistair wants v1 on tool regions throughout.

**SETTLED:** the D103 gallery review, the params.conf update (queued), tidy stage 1.
**NEEDS YOU (overseer + Alistair):** timing of the region re-make (after v1, recommended, or before #14).
**NEXT:** waiting. wt_params103 can be removed after the merge (link_data.sh --remove + worktree remove, with a yes).
