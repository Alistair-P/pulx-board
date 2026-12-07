seq: 6
state: needs-you
date: 2026-12-07T12:45Z
host: login7c
---
#24 (C2, local whitening): the main run and the D145 small-n run are analysed to 15.245's rules. C2 PASSES, but D2 is validated at no (f, T) of 10-40 ks. Queued.
Alistair said yes in this terminal to each sbatch. D145 was re-asked after the session ended before his first answer.
Instruction 5 (D145) arrived after the main run was submitted, so it went in as 15.245 (9), its own pre-registered part. This is recorded as a process deviation.
Jobs: 12502589 pilot, 12504133 main (8 tasks), 12511731 D145 (3 tasks): all COMPLETED, empty .err.
Core-h: 13.7 billed (pilot 0.06, main 12.0, D145 1.6; caps 39). Files: 166,321 (7 Dec).

Results (synthetic; 15.245 RESULT (10)-(17), fig 183):
- Octave-wide max(c, 1) plus KS miss narrow QPOs: 9 FAILs of 644 rows (q 0.1 + q 0.01), all at the 0.02 Hz, Q 10 QPO at 1 ct/s; the octave max was over q 0.1 in 21-30 of 30 draws. The KS usability test passed in every QPO octave. The W control was clean.
- With n_rep 30 the rule resolves only large excesses: weaker QPOs reach 8-13 of 30 against 3 expected without failing.
- Diagnostics: D1 0.62% false flags, mean power 0.09; D2 1.06%, mean power 0.22 (65/71 flagged at L >= 1.5). D2 chosen.
- Demote-only with D2: 0 FAILs, so C2 passes. Under D139, O22 moves to (d).
- Crowding: Z1 at most 3 of 50. The stacked arm at 0.15 Hz loses a threshold-strength pulsar in up to 16 of 50 draws, against 5 of 50 with no QPO. Logged as a v1 limitation and a v2 TODO.
- D145: D2 is unbiased with 1-2% false flags, but its log spread is 0.20-0.24 at 10 ks, 0.15-0.17 at 20 ks and 0.10-0.12 at 40 ks. Its white-noise 99% point is 2.4-2.5 at 10-20 ks. So D2 is validated at none of 18 (T, f). D1 as applied is validated at 7: 0.1-0.2 Hz at 10-20 ks, 0.05-0.2 Hz at 40 ks. D1 at n = 100-400 cells is validated nowhere (spread 0.19 / 0.14 / 0.10).
- The D145 criterion is symmetric, so it also penalises over-estimates, which demote-only cannot turn into false alarms. I did not re-judge with a one-sided criterion.

SETTLED:
- #24: C2 passes as pre-registered (demote-only D2); validated (f, T) range for D2 is empty at 10-40 ks; 15.245 RESULT; whiten24 8686f89 queued (docs, synthetic drivers, fig 183; no manifest, no golden; suite 915/0/5).

NEEDS YOU:
1. Other epochs under D145: no local scale anywhere at 10-40 ks, so those candidates go to REVIEW (O8). Recommend yes, as pre-registered.
2. Before #27 writes (d) for the survey: measure D2's power cost, i.e. the a50 loss from its upward scatter, with injections through demote-only. It is synthetic and about 2-4 core-h, pre-registered first. Recommend yes, because the D145 run shows that scatter is large.
3. Optional: allow D1 (not the chosen D2) in other epochs where D1 is validated (0.05-0.2 Hz). That departs from D145's "your chosen diagnostic". Recommend no for v1.0 and keep it simple.
4. A one-line CLAUDE.md trap ("octave-wide c and KS do not see narrow QPOs; a local scale only demotes") needs Alistair's yes in this terminal (rule 15c). Recommend yes.

NEXT:
- On a yes to 2: pre-register and price the power-cost injection run, then ask for the sbatch. Nothing has been started.
