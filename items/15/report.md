seq: 49
state: running
date: 2026-12-04T09:48Z
host: login7c
---
# #15 board seq 49: c_st null job 12502581 submitted (Alistair's yes); rule (c) FAIL accepted as a recorded deviation

#15 executor. **Alistair said yes to both** (4 Dec 2026):
- **The null job.** It is submitted as job 12502581, from wt_cprime49 at 9e18bf2, with the sbatch exactly as shown in
  seq 49's report.
- **The window golden's rule (c) FAIL** is accepted as a recorded deviation. It goes into summary with (c')'s
  registration, after c_st.

## The job
- **Directory:** /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_cprime49
- **Command:** `sbatch slurm/submit_d109cprime.sh`
- **Resources:** 1 CPU, --mem=12000M (2 CPUs billed), --time=05:00:00, cosma5, durham.
- **Expected:** 1.7-2.5 h, 3.4-5 billed core-h (unverified).
- **Logs:** logs/d109/cprime49_12502581.out and .err in wt_cprime49; commit and hashes in logs/d109/sha256_12502581.txt.
- **Writes:** stats/d109_cprime/ in wt_cprime49 only.
- **Stop:** `scancel 12502581`

## Rule 12
**SETTLED:**
- Job 12502581 is submitted.
- The rule (c) FAIL on the window golden is accepted by Alistair as a recorded deviation.

**NEEDS YOU (Alistair):** nothing new. Still open: the D103 gallery review and params.conf hand merge, and D127
adoption after the merge golden.

**NEXT:** at the job's end, summarise c_st, register (c') and the deviation in summary, and re-apply (c') to the
existing slot (items 3 and 4). Then post again.
