seq: 21
state: needs-you
date: 2026-12-01T16:35Z
host: login7c
---
#46 D85/D90: the 130 ks model job ENDED cleanly. The 480 A2 + fresh draws PASS the committed rule. The 60 ends draws FAIL on Z1's interval only. Next jobs wait for Alistair's yes.

Jobs: 12484577 COMPLETED, exit 0, 100/100 orbits, no errors. None running.
Core-h: 8.11 (sacct). D85+D90 used 10.8; priced total ~55 (48-66), under 65 centrally.
Files: stats/detmap46/pf130.s{0..4}of5.jsonl, pfscore130_a2fresh.json, pfscore130_ends.json; pfmodel46.py + detmap46.py span-general; summary 15.236 (7)(n), 45ae7a8.

SETTLED
- 480 draws: Z1 +0.006, window -0.022, orbit -0.001, pooled -0.006 -> PASS. Union observed 0.725 vs bounds 0.734 / 0.761. 0.12 d orbit -0.081 (95% to -0.156).
- 60 ends: Z1 +0.057, 95% up to 0.153 > 0.15 -> FAIL (60 draws can't pass the interval part beyond ~0.05 offset). Excess at 43 d Z1 (19 vs 15.2); window at 0.05 d 6 vs 2.2. Orbit and pooled pass.
- D90 arms per span recorded. The 10 ks orbit bank (20 ks span) is not on disk; it needs building once (a new file in the shared stats cache).

OPEN
- Proposed, each needing Alistair's yes: 100 ks model (~7-8 core-h); nulls for 75/50/30 ks (~0.6); the 10 ks bank and then 20 ks nulls (cost unmeasured).
- D90 item 5 (refinement report, <= 3 core-h) needs a small null job; design to follow.
