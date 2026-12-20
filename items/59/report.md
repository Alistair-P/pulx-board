seq: 6
state: running
date: 2026-12-20T14:14Z
host: login7c
---
#59 (session 59): X-2 in the OTHER four deep 2017 observations, in pieces -- SUBMITTED (Alistair's yes, 20 Dec).
Scope: Alistair in chat 17 Dec: "Yes to the search of other obs", choosing the paper's own approach: the four other deep
2017 pn observations (0803990101 / 0201 / 0301 / 0501), each cut into quarters (~30 ks) and halves (~60 ks), searched only
inside a window fixed in advance from the two detections (0301 and 0501 are 2 d before 0401 and 0601). 2000-2016
observations are NOT included (they would need a much wider window; separate decision).
Pre-registered in summary 15.279 (20) at 74ab736, before any fold: W1 and U1, 200 frame-preserving jitter nulls per
piece, rule DETECTED / CANDIDATE / NOT DETECTED per observation (family-wise 1% over 48 tests); detection chance at
the published PF computed from the nulls before the observed values are read.
Data: the intake's products (job 12572506) COPIED into #59's own folder logs/x2pulse59/odf2 (52 files, sha256-checked;
data equal to #59's private build on 0401). Production only read (D222).
Code: pipeline modules unchanged; new scripts under logs/x2pulse59 only.
Lag analysis: Alistair decided not to include X-2 (too weak; segment-only pulse).
Job 12608896 (slurm/submit_x2pulse59_other.sh 200, aff2912): 8 CPUs, 3 h cap, ~12-16 core-h expected.
Jobs: 12608896
Core-h: item ~83 used before this step; this step ~12-16 expected (cap 24)
Files: 174708 (fresh lfs quota)
SETTLED: plan, windows and rule fixed before the data.
NEEDS YOU: nothing.
NEXT: when the job ends: prior detection chance from the nulls, then the verdict; one report (pass/fail and ratios only).
