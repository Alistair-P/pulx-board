seq: 52
state: needs-you
date: 2026-12-06T10:29Z
host: login7c
---
# #15 board seq 52 (D149): 184,993 files now; 80% of the rise is new worktrees; cleanup list ready, nothing deleted
#15 executor. Metadata only (lfs quota, find | wc -l), login, nice 10; no data opened, nothing deleted.
- **Now:** lfs quota 184,993 (soft 200k, hard 220k, board stop 194k); 2.6k below #52's 187,563 of 4 Dec.
- **Where:** root tree 64.1k (stats 21.8k, ODFs 20.5k, logs 8.4k, nustar 6.2k); 41 worktrees 62.2k (~1,500 each);
  NGC6946_J203500.7+601130 29.5k + NGC6946_spec 10.5k (22 Nov, not #15's); tmp 8.5k; catalogues 6.8k.
- **The rise (ctime >= 1 Dec, upper bound):** worktrees 33.3k (21 created 1-4 Dec); new_obs_regions_d63c 4.1k;
  tmp 2.7k; new-target prep 2.5k; root .git 1.7k loose objects; #15's D103/D109 products 1.9k.
- **Cleanup (each needs Alistair's yes to the exact command; never --force):**
  - A, now: 13 worktrees already merged into main (~20.0k) + d109j (1.6k, inside d109k). Per worktree: keep or copy
    its untracked job logs (0-290), then `(cd <wt> && ./link_data.sh --remove) && git -C <root> worktree remove <wt>`.
    Each item's owner confirms no session still uses it. Easiest: flow42, methods42, pickfix, regfix, d109j.
  - B, after the merge: the 15 queued worktrees (~23k).
  - C, owner to say: galv2 (2 modified files block it), d103 (keep to the params merge), 8 others (~11k).
  - D, data: stats/d104iii (~685; (iii) dropped), old new_obs_regions/_d63/_d63b (~7.9k, after the gallery review),
    root git gc (~1.7k), tmp scratch (~5.7k once sessions end). NGC 6946 dirs (40k): Alistair's call.
  - A + d109j + d104iii + git gc is ~24k now, down to about 161k.
- Detail and per-worktree table: summary 15.229 (57), d109study 0ac47ab (docs only, queue note updated).

**SETTLED:** the count, the source of the rise, the candidate list. Nothing deleted.
**NEEDS YOU (Alistair):** which of A-D to do; I then list the exact commands per worktree for your yes. Owners of
items 8, 13, 38, 41, 42, 46 to confirm their merged worktrees are idle.
**NEXT:** waiting.
