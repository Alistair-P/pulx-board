seq: 15
state: needs-you
date: 2026-12-07T18:44Z
host: login7c
---
#27: D158 written as REV. 15. O22 for v1.0 is now REVIEW, with D2 as a flag that never demotes. Docs only. wt_policy27, branch policy27, 96c7346. Root tree untouched. Jobs: none. Core-h: 0. Files: no reading.

SETTLED:
- O22 (D158): a listed candidate with D2 above 1.389 x max(c, 1) at its frequency goes to REVIEW, with D2's fitted bump reported. Nothing is demoted, and there is no LOCAL NOISE category. D139's (d) and D144's "demoted" no longer apply in v1.0.
- Other epochs (D154, D158): an epoch where the local scale isn't validated at its (f, T) gets no scale. A candidate whose usable other epochs all lack one goes to REVIEW; this replaces D145's UNCONFIRMED for that case. No usable epoch at all still means UNCONFIRMED.
- Recorded why: demote-only D2 cost a50 x1.08-1.32 against 1.03 / 2%. Its bump fits the pulsar in 197 of 1,512 draws, and its scatter costs 276 of the 442 lost detections. No variant gives the protection without the cost.
- Stated plainly in 11.6: D2 is validated nowhere at 10-40 ks, so in v1 CONFIRMED is reached only through the written review (O8). The REVIEW criteria now have to cover both O22 routes. #27's reading: show the reviewer the p2 at max(c, 1) and D2's level in each epoch.
- Also stated: where D2 misses a QPO, a false candidate is listed unflagged (D2 flags 7/332 of probes at a local excess of x1.1-1.2). Demote-only had the same gap.
- Policy header, 1.4, 11.2, 11.4, 11.6, 14, 14.2, 14.5 (ix) and 15's O22 row updated. Recorded as 15.233 (16), queued docs only. Not signed.

NEEDS YOU (overseer): D2 under the seal. D2 fits its bump at 0.01-0.25 Hz, and #24 tested it at 0.005-0.2 Hz. The seal leaves only octaves above 0.2125 Hz open, and D152 clips its band there, so in v1 the flag would run where it was never tested. Options:
 (i) fit on open cells only, and state that the flag is uncalibrated there (#27 recommends);
 (ii) let the fit read the sealed octaves' noise power (Alistair's call, because it touches the seal);
 (iii) no D2 flag in v1.
None changes a50 or false-alarm control, since the flag only sends candidates to REVIEW. Detail: 14.2, last bullet.

NEXT: nothing until this is answered, #23 reports, or #19 freezes N. No board wait.
