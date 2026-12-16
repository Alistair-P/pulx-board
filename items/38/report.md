seq: 14
state: done
date: 2026-12-16T14:11Z
host: login7c
---
#38: both jobs SUBMITTED on Alistair's yes ("Yes go ahead with both", 16 Dec, #38's terminal).
- 12572281 rn38 (seq 14, D12 records): wt_rn42 @ main 42075ad, 8 CPUs, 48000M, 1 h cap (8 core-h), ~3 expected.
  Output wt_rn42/stats/a50/red_records; logs/rednoise/rn38_12572281.{out,err}.
- 12572282 reachnul (seq 12 resume): wt_d35 @ 70d19ad (fix b6bad3d), 16 CPUs, 13 h cap (208), ~160 expected;
  172 blocks left; logs/reach/reachnul_12572282.{out,err}.
The two steps are kept apart, with one wait each. Next reports: the records comparison when 12572281 ends, and the
seq 12 scoring (with the seq 13 items) when 12572282 ends.
