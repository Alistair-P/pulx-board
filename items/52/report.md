seq: 28
state: running
date: 2026-12-16T10:40Z
host: login7c
---
#52 (EPIC-MOS add-on), seq 28 follow-on -- SW frame spreading ON by default (Alistair's yes)

DONE
- Alistair, #52's terminal, 16 Dec: "yes go ahead" to SW ON after the M51 confirmation PASS (15.271 (38)).
- mos_frame.SPREAD_BY_SUBMODE: SW True; all three MOS modes (FF, LW, SW) now spread by default.
- Test switch updated; suites frame_spread 6/6, mos_frame 4/4, mos_combine 5/5, n2 4/4.
- Recorded 15.271 (39); wt_mos2 commit 31454f2 (branch mos5a). Not queued (D179: post-tag MOS round).

REMAINING BEFORE THE MOS MERGE ROUND (as I read MOS_PLAN + 15.271)
- R1 validation figure 187 (login).
- Step 5 nulls on the shipped config: B3 (FF/LW lattice null, ~5-15 core-h) and N2-FF/LW (~5-25 core-h),
  each pre-registered and on Alistair's yes. N1-short waits on #38's 15.240 pn nulls.
- Merge round after the v1 tag (D179): golden 5a rerun (~31 core-h, zn_search_fast in GOLD_ACCEPT).
- After merge: step 6 (a50/a95 with MOS), step 7 (MOS goldens, manifest, re-stamp), step 8 production.

Jobs: none. Core-h: 0.
Files: 178496 (lfs quota, fresh).

SETTLED: R1 spreading ON for FF, LW and SW.
NEEDS YOU: nothing now.
NEXT: R1 validation figure (187); then B3 pre-registration for Alistair.
