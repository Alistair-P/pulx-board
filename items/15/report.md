seq: 29
state: needs-you
date: 2026-12-01T12:55Z
host: login7c
---
#15 (seq 29): D86 deviation recorded, 0093650201 HELD, checks 5-8 reported. Item 8 needs Alistair: CSC shows no second bright source near X8. Merge not queued yet (item 4).
Jobs: none. Core-h: 0 (login minutes). Files: +2 (scratch CSC downloads).
SETTLED (summary 15.229 (47); d63 1f3d7f9)
1. D86 deviation in 15.229 (47): rule (quoted from COSMA), result, decision and reasons. No code change.
2. 0763120401: nothing more.
3. 0093650201: HOLD_TARGETS entry (not staged/searched) + test; test_regfix 15/0/0, test_d63 25/0/0 (full suite not rerun).
5. COSMA wording (d63_stage1_20261127.md (e) 1; 27 Nov archive copy identical): "leakage into the target falls in every neighbour field." a3e8fea abbreviated it.
6. Harness: 200 additive injections/pair, both variants on the same augmented events; lambda = mean Z1^2 - 2; a95 change = sqrt(lam_old/lam_new) - 1; leak = lambda(target w)/lambda(neighbour's own w). Error: paired bootstrap over injections (injection scatter only, not fit uncertainty). 95% ranges: a95 0670950101 [-1.32,-1.02]%, 0884030101 [-1.52,-1.14]%, M82 [-3.45,-3.30] [-10.89,-10.31] [-1.57,-1.44]%; leak new/old 0670950101 [1.37,1.41] @25", 0884030101 [2.10,2.36] @27", M82 [0.856,0.859] [0.740,0.754] [0.895,0.898]. Nothing is within its own noise. Controls exactly 0 by construction.
7. 14 D63-selected (batch1 4, tags 6, batch2 4). Neighbour >=1x within 25": ONE, tag 0504780101 NGC0704 (22.0" at 646x; FAIL detect, not staged). Near misses: 0883960201 tag 0.96x@15.5" (+1.64x@28.0"), tags 0670950101 8.05x@26.5" and 0884030101 7.07x@26.9". post_search.py: reads production CONFIG and needs joint_nbrs -- no params.conf section has them yet, so it runs on no selected target until staged. Two defects (not fixed): it picks the target by ObsID only (wrong target possible on 4 ObsIDs with bare+tag), and it ignores `converged`. 0504780101 tag: 30 Nov fit non-converged (9 nbrs); vetoed refit converged (S 1548); still FAIL.
8. NGC 4631 X8: eboxdetect (0110900201) lists nothing within 30" (0.07x@45", 0.50x@58"). CSC 2.1 within 30" of the archive position: one bright source, 2CXO J124211.1+323236 (6.6" off; F 2.9e-13; production src ~1" from it), others 4.0" 7.9e-15, 12.9" 2.0e-15, 28.3" 2.2e-15; next >=1e-14 at 50.8". I cannot identify X-2 from this (no published position in the project). KNOWN_PAIRS change = region-tool selection only; production sections change only if re-staged with joint_nbrs, then p, a50 and recovery calibrations on 0110900201/0943790101 move, and test_d63's bit-identical test needs a new target. Not in the golden set.
NEEDS YOU (Alistair)
- Item 8: X-2's position (reference), and add the pair to KNOWN_PAIRS or not.
- The two post_search defects: fix on d63 before the merge?
NEXT
- After item 8's answer: queue d63 for the combined merge with every hashed module and gated input it changes (item 4).
