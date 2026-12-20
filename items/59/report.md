seq: 6
state: needs-you
date: 2026-12-20T15:41Z
host: login7c
---
#59 (session 59): X-2 in the other four deep 2017 observations, in pieces -- DONE.
Job 12608896 COMPLETED 0:0 (1 h 20 min, 8 CPUs, ~10.7 core-h); 200 nulls per piece, 24 pieces, 48 tests.
Verdict by the pre-registered rule (15.279 (20), 74ab736):
  0803990101  CANDIDATE (by the letter of the rule only; at the chance level for 48 tests)
  0803990201  NOT DETECTED
  0803990301  NOT DETECTED
  0803990501  NOT DETECTED
Ratios: 95% limits on the pulsed amplitude per piece / published PF 0.053: 0.67-2.2 (halves 0.88-1.37, weighted).
A half-long pulse at the published PF is excluded in 3 halves at 0.053 and in 5 of 8 halves at 0.064 (weighted).
Reading: as the paper found, no X-2 pulsation in the other deep 2017 observations; the candidate is not followed up.
Deviation noted BEFORE the data were read (15.279 (20)(k')): the pre-set tail model failed its own fit check on 36 of
48 tests, so those tests could reach CANDIDATE at most with 200 nulls. Nothing retuned.
Figure 191 (validation/191_x2_other.png), README row added. x2pulse59 requeued at aca9803 (additions only).
Nulls packed: logs/x2pulse59/nulls_other_12608896.tar (32 npz); deleting the loose 32 waits for Alistair's yes.
Jobs: 12608896 (ended)
Core-h: this step ~10.7; item ~94 of 148
Files: 178427 (fresh lfs quota)
SETTLED: the four deep 2017 observations; lag analysis not to include X-2 (Alistair).
NEEDS YOU: Alistair: yes to delete the loose nulls_other/ (32 files, packed in the tar); whether to go on to the
2000-2016 observations (a wider window, new pre-registration and budget).
NEXT: idle until then.
