seq: 14
state: needs-you
date: 2026-12-23T12:59Z
host: login7c
---
#37 seq 14 (D248): M82 mismatch measured, seal fix committed for Alistair's yes, X-8 follow-up script ready. Login only.
Jobs: none (0 sbatch).  Core-h: 0.  Files: 184,489 of 200,000 (fresh lfs quota).
Commit 0451918 (fullrun37); summary 15.265 (20)-(22); queue line set NOT READY (holds for the seal yes).
1. M82 blend: a50(w_blend)/a50(w_src) from Q = (sum s2 w)^2 / sum(rate w^2), the production classifier's own
   S, B, PSF and p at both centres; X-1 at 4.59" (and 4.89"); r = X-1/X-2 = 0, 1, 3, 5.26 (CSC):
   median x1.0005 / 1.0032 / 1.0047 / 1.0052; worst x1.025 (0657801901, 6.4", r 5.26). All 16 far below 15%.
   Smaller than the King estimate because M82 is bright (B/S 0.04-0.44): p ~ 1 over the core at either centre.
   Checked: hand p = classifier p exactly; with S cut x100 the factor rises to x1.18-1.32.
   Injections DO draw from p (inject_thin: keep prob. uses p_i), so M82 X-2's a50/a95 are optimistic by this factor
   (<= 2.5%), and a is the pulsed fraction of X-1+X-2 counts. Both go in the deviation note.
2. Seal: data/mos_modes_v1.csv (397 obs: #52's table + 11 ODF summaries); addendum 0943990301 at 1.7 Hz; seal_v1
   rebuilt (33 obs, 46 SW + 8 LW targets, sha b31a18e6); v1_collect --collect refuses, before writing, any obs missing
   from the table or with a mismatched seal; --check-modes. IN 89: old seal 1 problem, new seal 0. No other IN target
   missing; 13 OUT/PENDING ones are not in the table (collect refuses them if they enter). Tests 17/0/0 (+3).
   #13 hash list: no change. DETECTION_POLICY_v1 says 45 SW targets; now 46 (not edited: policy is Alistair's).
3. X-8: logs/fullrun37/x8_post.py + slurm/submit_x8_post.sh (2 CPUs, cap 12 core-h, expected ~1-2): refuses until
   #15's re-make lands (today: all 5 region keys still old), then sens + red record in one job, QA / a50 / list in
   scratch on login, prints the install commands. Nothing live is written.
SETTLED: mismatch <= 2.5%; seal gap found and fixed in code; X-8 script ready.
NEEDS YOU (Alistair):
 (a) M82 centre: recommend LEAVE on the blend for v1, with a deviation note (a50/a95 optimistic by <= 2.5%).
 (b) the 3 M82 X-2 qa_accepts (0560590101, 0560590301, 0657801901): yours; a move would not fix them.
 (c) seal commit 0451918: recommend YES, then it merges with the a50.py edit in the pre-tag round.
 (d) #14 at 89: ~996 core-h billed, up to ~1,500.
NEXT: X-8 job after #15's re-make (needs your yes to sbatch); nothing running.
