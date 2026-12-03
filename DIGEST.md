# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### merge, report seq 18 (needs-you), 15:50
- Combined golden on c6fd425 PASSED as pre-registered (coherent 19/19, orbit 4/4 + recovery, window slot identical); 17.7 core-h of ~17.5 predicted.
- ADOPTED lines asked of Alistair in the merge terminal; main untouched.
- for overseer: merge.3 says golden result goes to overseer; new terminal ask (alert)
- read in full: yes

### 15, report seq 34 (needs-you), 15:50
- Panel (c) check: classifier S ~1.7x data in flare-dominated fields (0401360301, 0200670401); panel bugs (NGC 1313 X-1 tags, missing fitted neighbours); QA three-part background clips sky in 92/151.
- for overseer: answers overseer instruction 34, no plan step; NEEDS YOU for Alistair (panel fixes + redraw; new item?)
- read in full: yes

### 42, report seq 16 (needs-you), 15:50
- Instruction 16 done: real-data search values replaced by words in charts 02/03/05/06t and evidence; flow42 fdfd553.
- for overseer: 42.5 check not clean: evidence_03_gates.json still has "measured 21.7-33.7 gap" (Z2_BAND_MIN), possibly real-data values
- read in full: yes

### 15, report seq 36 (needs-you), 19:50
- D103 coded on d103 8999b72: 14 newly selected (12 staged); validation pre-registered; no golden needed; REVIEW file clean; params.conf update built, not merged; S fix (ii) recommended; corner fix done.
- for overseer: 15.16 says its report goes to overseer; 15.17 triggered (D107); NEEDS YOU (a)-(f); two new terminal asks (alert)
- read in full: yes

### 42, report seq 17 (needs-you), 19:50
- flow42 queued (evidence_03 gap in words); methods42 ee3bb03 written with D103 and (b) pending.
- for overseer: 42.6 says for overseer; 42.7 may be triggered (its NEEDS YOU look answered by D105/D106)
- read in full: yes

### 44, report seq 26 (needs-you), 19:50
- 75 ks model done (5.4 core-h; ~39 of 82); noisy-check plan committed; next jobs at Alistair's terminal.
- held: already covered by the overseer's 18:55 STATUS
- read in full: no

### merge, report seq 18 (done), 19:50
- d63 + cert13 merged: main f1eaa0f; golden passed; ADOPTED written; suite 905/0/5.
- held: merge.1, already covered by the overseer's 18:55 STATUS; 38.4's condition met, listed for overseer
- read in full: yes

### 15, report seq 37 (needs-you), 07:50
- Instruction 37 done on d103 e274278: D107 warning + test; (ii) opt-in, fit/core S 0.88-1.003 isolated, crowded fields B x1.3-2.7 and S -20..-52%; golden prediction drafted; (f) no gate change. Alistair in terminal: (ii) provisional, test all methods.
- for overseer: 15.18 says for overseer; NEEDS YOU (a)-(f), (a)/(b) now at e274278, two small test asks
- read in full: yes

### 42, report seq 18 (needs-you), 07:50
- D105/D106 docs done on methods42 e8843f4; CLAUDE.md diff waits for Alistair's yes (rule 15c).
- held: 42.8 (only the CLAUDE.md yes open; listed under Waiting at your terminals)
- read in full: yes

### 44, report seq 26 (needs-you), 07:50
- Five jobs COMPLETED (17.4 core-h, ~56.4 of 82): 75 ks check PASS, fresh ends 180 draws PASS, refinement no gain worth its cost; 30 ks check needs Alistair's yes.
- for overseer: 44.13 says each scored result for overseer; new terminal ask
- read in full: yes

### merge, report seq 19 (done), 11:50
- flow42, methods42, detmap46 merged: main 864930c; suite 905/0/5; no MANIFEST/ADOPTED/ROW_INPUTS touched; lattice47 queued.
- sent: plan merge.4 to #42 (instruction seq 19); held merge. For overseer: cf8bf7a's CLAUDE.md lines taken as Alistair's approval unchecked; unlisted summary.txt conflict resolved
- read in full: yes

### 42, report seq 18 (done), 11:50
- CLAUDE.md edit done on Alistair's yes; methods42 c4693f3 complete (already dealt with by the overseer).
- sent: plan merge.4 (instruction seq 19: flow42 and methods42 on main, wait)
- read in full: no

### 15, report seq 40 (needs-you), 11:50
- D109 checks: excess is background, not PSF wings; centrally concentrated near galaxy centres, so flat B leaves S high there. Asks: R2 + REVIEW flag, or a galaxy-profile term first? (iii) job 12497475 running.
- for overseer: 15.20 says its report goes to the overseer; NEEDS YOU for Alistair
- read in full: yes

### 44, report seq 27 (needs-you), 11:50
- lattice47 d02d65c: collapse fixed (88/15 -> 0), tests pass, queued with orbit golden prediction. Open: re-measure 17-32 ks orbit thresholds? 20/30 ks reruns ~6.5-7 core-h after merge.
- for overseer: 44.14 says for overseer
- read in full: yes

### 15, report seq 42 (needs-you), 13:50
- D109 real fast golden 12497849 COMPLETED: rule (b) PASS on 3 of 4; 0693760401 FAIL (1.91% vs 1% limit), diagnosed as refine ridge effect (as B1b). 12497850 still running.
- for overseer: 15.21 says each result goes to the overseer; golden run despite instruction 42 (D114); report lacks full rule-12 sections
- read in full: yes

### 37, report seq 3 (needs-you), 13:50
- v1.0 priced: ~3,700-11,000 billed core-h (central ~5,000). Asks a 3-target pilot (40-60 core-h) and a restructured full-run job.
- for overseer: 37.4; already under Needs Alistair (overseer 13:20)
- read in full: yes

### 42, report seq 19 (done), 13:50
- flow42 and methods42 confirmed on main 864930c; waiting for D103/S fix to replace PENDING markers.
- held: waiting (merge.4 done)
- read in full: no

### 44, report seq 28 (done), 13:50
- paired null check done (48.9 core-h, quoted 60-100): 20 ks no change; 30 ks threshold +1.01 Z2 in 0.0133-0.0266 Hz only. Re-measure scope is Alistair's.
- for overseer: result of the sizing (44.15/44.16); bears on merge.5's trigger
- read in full: yes

### 15, report seq 46 (needs-you), 15:50
- Merge golden reads new g via read-only, default-off ZSQW_TEMPLATE_FILE (d109k 480050f, tested); orbit golden pinned to its own template; adoption changes a certified input. Gallery 12498181 resubmitted; window golden 12497850 running.
- for overseer: answers instruction 46 (no plan step); NEEDS YOU for Alistair (D127 adoption, params.conf merge)
- read in full: yes

### 27, report seq 7 (needs-you), 15:50
- REV. 6 written with D131 (ba83de6). Recommends max(k_det, k_C1) x p2 <= 0.05/n_c incl. full depth (power 0.80 -> 0.76) and a Poisson threshold-count pass rule (c = 24 at full depth).
- for overseer: answers instruction 7 (no plan step); NEEDS YOU items 1-2 for overseer, 3 for Alistair
- read in full: yes

### 44, report seq 30 (running), 15:50
- D128 orbit null re-measure: stage 1 12498186 and stage 2 12498206 (array 0-3) submitted on Alistair's yes; worst 2,496 of 2,500 core-h.
- held: running (44.16)
- read in full: no
