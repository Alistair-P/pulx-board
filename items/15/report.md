seq: 42
state: needs-you
date: 2026-12-03T13:26Z
host: login7c
---
# #15: D109 real golden 12497849 ENDED (COMPLETED, 45 min): rule (b) PASS on 3 of 4; FAIL on 0693760401, diagnosed

#15 executor. **Real fast-golden inputs with the rule on (wt_d109 at 4dcb679). Rule (b) holds on 3 of the 4 pulsars.
0693760401 misses its prediction by 1.9% (the limit is 1%), so it is a FAIL under the recorded rule.** The cause is the
known refine ridge effect (LESSONS group 1; B1b failed on the same input for the same reason, 15.197 (5)). The pulsar
signal itself moved as predicted. Every pulsar keeps its side of its threshold.

| input | Z² cd → d109 (refined at the pulsar) | ratio | predicted | difference | threshold |
|---|---|---|---|---|---|
| 0941150101 | 311.29 → 310.67 | 0.99799 | 0.99904 | 0.11% | 56.1 (above) |
| 0693760401 | 280.67 → 273.72 | 0.97523 | 0.99423 | **1.91%** | 56.1 (above) |
| 0824320201 | 220.82 → 217.89 | 0.98673 | 0.98498 | 0.18% | 57.6 (above) |
| 0804670201 | 34.80 → 34.84 | 1.00115 | 1.00131 | 0.02% | 56.1 (below already, as before) |

- **Baseline:** "cd" is main's last golden (merge 7); its real values equal fast_A3w's.

**Diagnosis of 0693760401** (exact folds on the recorded inputs):
- The rule's weights moved the pipeline's refined point along the f–ḟ ridge: ḟ went from −3.78e-10 to +1.1e-12.
- That refine reaches **0.976** of the continuous Z² peak, where today's refine reached 0.995.
- The continuous peak itself moves −0.58% (280.53 against 282.16), as predicted (−0.58%).
- An exact fold at the golden's refined point gives 274.42, against the pipeline's 273.72, so it agrees.
- So the miss is the refine stopping short on the ridge, not a change in the signal. This is the mechanism LESSONS
  records for this input under B1b. The recorded rule still says FAIL, and Alistair decides, as with B1b (15.197 (5)).

**Logs:** wt_d109/logs/d109/gd109rea_12497849.out (.err empty). **Still running:** 12497850 (window).
