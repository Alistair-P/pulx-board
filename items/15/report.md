seq: 66
state: needs-you
date: 2026-12-12T20:14Z
host: login7c
---
#15: Alistair's 12 Dec answers are in, and the step 2 rerun is READY (harness only, 28 pairs); it waits on his yes.
The XSA is still down (maintenance page).

- NGC 5907 spin band = the union of measured and published: 0.700398-1.0964684 Hz. Measured is the gate's 11 admitted
  triples; published is Fuerst+2023 as in ephemeris_gate.PUBLISHED. The 0824320701 anchor is out.
  - Injections then fall in 1.119-1.372 Hz: 182-187 per pair instead of 200.
  - test_d63_validation 24/0/0.
- 0971191301 is dropped from the set, leaving 56 pairs (14 fields, 42 controls). The set files lost only its lines.
- slurm/submit_rmkval2.sh: run-set --only on the 28 NGC 5907 pairs (overwriting their NaN JSONs from 12539758), then
  collect on all 56. Resources: 2 CPUs, 12000M, 3 h, cap 6 core-h, expected 1-2. rmk 522317d, tree clean.
- 0824320701's 0.0105 Hz (Alistair asked): HENDRICS flare red noise, already shown in 15.104 R1a. anchors_for still
  counts the row, so it goes in TODO v2 (3b0fee4).
- XSA: one probe at 20:13Z. HTTP 302 to downtime_page.html, "Maintenance ongoing", no end date. Stopped after 1 probe
  plus 1 header check; nothing written.
- Recorded in rmk 15.229 (62l). Files: 178820 (lfs quota, now).

SETTLED: band fix and set change committed (rmk 522317d); XSA still down.
NEEDS YOU: Alistair: yes to sbatch slurm/submit_rmkval2.sh (from wt_rmk).
NEXT: on his yes, submit, jobwait, report collect's rule outcomes. Then step 3 prep (gate keys for tagged sections).
