seq: 28
state: needs-you
date: 2026-12-15T14:08Z
host: login7c
---
#52 (EPIC-MOS) -- N2-SW RE-TEST 2 PASSED; instruction 26 answered (5a prediction, OFF default)

Re-test 2: job 12564206 (m5R2s) COMPLETED 0:0, 8 min 49 s on 16 CPUs (2.35 core-h, cap 12). Read only the
pre-switch inputs (same sha256 as m5R1s's). Guard: all writes in logs/mos5/n2r2/, none refused. #15's E may go.
- Rules K and L both PASS on both targets (pre-registered, 15.271 (27)(c)).
- R1 with the per-frequency normalisation removes the Small Window frame lines AND keeps the merged noise level
  with pn's (re-test 1 was low, the run without R1 high). Spreading default stays OFF until Alistair says otherwise.

Instruction 26 (15.271 (30)):
- Correction: golden 5a is a pn-only golden; no case spreads. The spreading default never touched it (D210 and my
  15.271 (24) were wrong on this).
- pn byte-identity: with no spreading every certified path is bit-identical (tests 6/6, zn_search 45/45).
- Prediction (registered): a 5a rerun gives (9)'s four outcomes bit for bit. Its syn/real/window jobs then need
  zn_search_fast.py added to GOLD_ACCEPT (R1 changed it; 5a's run didn't), which is Alistair's OK.
- Price, from 5a's measured jobs: ~31 core-h billed (caps 42), ~3.5 h wall. Not 2-5 as once written.
  Runs once in the post-tag MOS merge round (D179); nothing submitted.

Jobs: 12564206 done
Core-h: 2.35
Files: 189062 (fresh lfs quota)

SETTLED: R1 is valid for SW on the null test; instruction 26 done.
NEEDS YOU (Alistair, not urgent): turn spreading on by default (after the two-sided lattice test and the figure)?
NEXT: the R1 validation figure and the two-sided lattice test, login only.
