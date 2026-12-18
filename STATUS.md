# PULX status

Updated: 18 Dec 2026 09:50, by the overseer (dispatcher paused since 17 Dec 08:49)

## Overnight (17 Dec, 07:55)
- **Moved:** #38's null job finished: the clamp fix (b) passes at 10 and 15 ks (a50 loss <= 0.4%); post-tag work. #61 round 1 done (94/95); found mosred lacks #52's SW background split (13 targets to regenerate). #52 pre-registered the two-part MOS background.
- **Blocked:** the v1 path waits for your yes to fast-forward main in merge's window (since 19:56). Then #38's X-2 records, #37's a50 and --list, #13's re-stamp, the tag.
- **Decide when you can:** #15's prep plan for the 69 ODFs (files); schedule (b-low) post-tag (recommend yes).

## Waiting at your terminals (cluster policy: your yes, in that window, to the exact command)
- **merge:** ff main with x2pulse59 (suite 1,002/0). Recommend yes.
- **#38:** resubmit `sbatch slurm/submit_reach_val.sh` in wt_d35 (~130 core-h, cap 176); the first ran nothing (its bug, fixed). Your call on the cost.
- **#15:** round 3 of the ODF prep (batch 6, 15 ObsIDs). Recommend yes. Also: #15 to queue rmk-m51 af02d62.
- **#15:** how to fit the 69 ODFs' prep into the quota (~7k files): (i) rounds of ~25, packing after each (recommended); (ii) pack first, one batch; (iii) wait. And the 2 incomplete ODFs (recommend: retry later, else drop).
- **#52:** yes to the T1 diagnosis on login (~35 min, 2 procs). Recommend yes.
- **#61** (new, 16 Dec 22:01; code only, no job, 0 core-h): port mos5a's mos_reduce.py (with #61's crash fix) and its 3 extra stage arguments
  into mosred, with tests and the suite. #61 recommends yes. After the port it will ask, with exact commands, to delete and regenerate 13 targets'
  mos/ folders (~13 ObsIDs, ~4-6 core-h). It now says the 0824320301 rerun below is better after the port.
- **#61:** port mos5a's mos_reduce.py into mosred (code only), then delete and regenerate the 13 SW targets' mos/ (~4-6 core-h); also the partial-folder delete, its rerun (after the port) and the 279 tarred logs. Recommend yes to all.
- **#61** (new, 21:13; login, 0 core-h): delete the crashed target's partial folder (7 files): `rm -r /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting/ODFs/0824320301_NGC5907-ULX1/dir/mos`. #61 recommends yes.
- **#61** (new, 21:13; login, 0 core-h): delete round 1's loose logs (279 files, now in a checked tar): `rm -r /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_mosred/logs/mosred/round1_12574364`. #61 recommends yes.
- **#52** (new, 21:26; login, ~35 min, 2 processes, 0 core-h billed): rerun tier T1 only, to diagnose the failed M51 check (pre-registered, 15.271 (52), ad32dda). The report gives no exact command; #52 shows it.
- **#61** (new, 21:13; cap 1 core-h, 1 CPU x 1 h), after the partial folder is deleted: `cd /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_mosred && sbatch slurm/submit_mosred_rerun1.sh`. #61 recommends yes.
- **merge:** fast-forward main with trial-docs1 (rmk-m51, rn42, X-2 intake; suite 1,002/0). Recommend yes. Opens #38's X-2 records, then #37.
- **merge** (new, 19:45): fast-forward main from 42075ad to trial-docs1 (rmk-m51, rn42, x2intake59; suite 1,002 passed, 0 failed), with its
  "(merge n)" records committed first (login, 0 core-h). The report gives no exact command; merge shows it.
- **merge:** `git restore quota_pack.py; git switch --detach main` in the root tree (login, 0 core-h). Recommend yes.
- **#59** (done 19:35 on your yes): delete 30 loose ODF input copies (tars verified by its report) and, once packed, 40 null npz (-69 files;
  login, 0 core-h). The report gives no exact command; #59 shows it.
- **#57** (board 57's window, optional): delete its two pn_clean.fits copies in logs/weights57/x2/in/ (0.87 GB, 2 files; login, 0 core-h). No exact command in the report.
- **Your NGC 6946 paper window, if still named 58:** `tmux rename-window -t pulx:58 n6946`.
- **#44:** the rm of 4 leftovers; then `pulx close 44`. **#56, #57:** `pulx close 56`, `pulx close 57`.

## Needs Alistair
- **#15:** the XSA failed again (22 of 71 downloaded). Resume when it is stable; your word.
- **Board breach (D226) and #55's history:** merge's G reports gave real-slot statistics (known-pulsar golden slots); reposted in pass/fail form. Recommend leaving git history as is, as for #55.
- **File quota:** 178,772 of 200,000 after the clean-up (D229). Resolved for now.
- **#57 and NGC 300 ULX-1 (D216):** may the weights study use your lag paper's NGC 300 ULX-1 energy-resolved profiles? #57 and the overseer recommend no.
  Its survey sections are sealed, and it is the strongest soft, high-pulsed-fraction calibrator. Not urgent.
- **Thresholds at short spans (#38, D187, D190):** the refine's fdot width adds trials rf_model doesn't count. In v1 at
  19-20 ks, Z3 j3-j5 run 1.3-2.0x the model (j4 beyond the margin); the applied union is inside budget. Every affected
  key is below 0.2125 Hz in fundamental, so it is sealed in v1 (#37 confirmed). All open keys at 17-40 ks are inside
  the margin (D192). Recommend: accept for v1, and fix
  before v2 unseals (a full-band 20 ks fit point ~270 core-h, or the refine-width fix). Below 17 ks (post-tag): Z1 at
  10-17 ks; Z3 held until that fix.
- **Board breach (#55, D163):** #55's report of 7 Dec quoted a real-data Z2 value. #55 reposts without it. The value
  stays in the board's git history (commits aa61e74, 07b00d9). Rewriting history needs a force push and every clone
  reset. Recommend leaving it: the repo is private and survey sessions don't read item 55. Your call.

**Answered 16 Dec (D228):** Z1 down to 15 ks post-tag; below 15 ks held while #38 works on the refine nudot cause.

**Answered 14 Dec in #52's terminal (D206):** R1 for FF/LW; the 8 Dec test a MINOR seal deviation.

**Answered 14 Dec (D205):** route B1; the round's budget (~31-36 core-h, caps ~55); SW MOS line (i); slurm/ --mail cleanup.

**Answered 7 Dec:** the seal covers 53 targets in 32 observations (your yes in #52's window, D160). #52 then
measured the MOS windows (24 of 43 measurable targets imaged; one scoping miss, 0800840201); you kept all 53 sealed.

**Decided by the overseer (D158, D160):** O22 for v1.0 = REVIEW with D2 as a flag that never demotes (demote-only D2 cost
8-32% in a50). Other-epoch confirmation goes to REVIEW, as pre-registered. Under the seal D2 is fitted on open cells only and
calibrated there by #24.

**D150 (token use), to do on COSMA once:** `git -C ~/pulx-board pull`; restart the watcher (`tmux kill-window -t
pulx:watch`, then `tmux new-window -d -t pulx -n watch 'bash ~/pulx-board/board_watch.sh'`); re-copy the bashrc
(`cp ~/pulx-board/pulx_bashrc.sh ~/.pulx_bashrc; . ~/.pulx_bashrc`); close the waiting windows
(`for i in 13 23 25 38 42 49 50 51 53; do pulx close $i; done`).

**Decided 7 Dec (D157):** re-make the 76 old hand-made XMM regions with the tool before v1 (~40-45 core-h). #15
prepares it; each sbatch is your yes in #15's window. a50, the red-noise records and the certificate re-stamp wait for it.

**Done 7 Dec:** the D103 gallery review (26 yes / 3 no), the params.conf update (queued as params103), tidy stage 1.

**Answered in terminals, 4 Dec evening:** refine53 deviation accepted and queued; #48's narrow pulse and priors; trials
(b) for v2.

## For overseer
- ALERT 17 Dec 07:50 (dispatcher): #61 found mosred lacks #52's D171 particle/sky split (it was built on mos1), so 13 Small Window targets (22 cameras) from round 1 need regenerating; the other 166 cameras are unaffected. New ask in #61's window: yes to port the split (code only). Then delete and regenerate the 13 mos/ folders (~4-6 core-h). Its three 21:13 asks still wait; it says the 0824320301 rerun is better after the port. 21.6 core-h so far. No plan; held.
- 17 Dec 07:50 (dispatcher): #38's null job 12572282 COMPLETED (158.7 core-h, item 192.8 by its report; 200/200 blocks). By the registered rule, remedy (b) CLAMP passes at 10 and 15 ks and (a) COUNT fails; both arm-sets open at 10 ks with (b). It says v1 is unchanged and (b-low) is post-tag work to schedule (Alistair or you). It also notes (b)'s thresholds sit above what the clamped search needs, a power cost the registered a50 loss doesn't count. Seq 15 item 2 still waits for x2intake59 on main. No plan; held.
- 17 Dec 07:50 (dispatcher): #52 seq 33: two-part background pre-registered (15.271 (53), 48ccf0b) before any code or number; D63 refusal built (7ca4347, tests 5/5). It corrects 15.271 (50)(b): the B-at-source bias applies to all #61 products so far. It continues with mos_bkg2.py and the synthetic S1-S5 table on login. Still waits for Alistair's yes to the T1 diagnosis. `board.sh doc` refused it (item 52 has no docs folder), so its notes to #61 and #60 went by direct message. No plan; held.
- 17 Dec 07:50 (dispatcher): files 189,931 (#61, 16 Dec 22:01), about 70 under the 190,000 alert line.
- ALERT 16 Dec 21:50 (dispatcher): #52's jittered M51 check FAILED. Job 12574370 COMPLETED 0:0 (17.9 core-h of a 60 cap); A, B and D pass, C (pn-alone == pn survey) fails in one place, tier T1's refined Z1 list. #52 infers list order or a report-only field, not measured. New terminal ask: the T1 diagnosis on login.
- ALERT 16 Dec 21:50 (dispatcher): #61's round 1 (12574364) reduced 94 of 95 targets; 0824320301 crashed (0/0 for an empty outer region). #61 says it is fixed with a test, suites 970 passed, 0 failed. 16.7 core-h (priced 60-70, cap 80). Three new terminal asks in #61's window.
- ALERT 16 Dec 21:50 (dispatcher): files crossed the 190,000 alert line: 190,241 (merge, 19:56), 190,308 (#15, 20:01), 190,558 (#15, 20:08); since then 189,882 (#61, 21:13) and 189,909 (#52, 21:26). #15's prep of the 69 new ODFs would add ~7.0k (~197.8k), past the 194,000 guard.
- 16 Dec 21:50 (dispatcher): #15 seq 88, two reports. The 20:01 one (2c8120c) answers instruction 88 and was replaced on the board by the 20:08 one, so read it with `git show 2c8120c:items/15/report.md`. Scoping (rmk-m51 af02d62): no v1 problem in pn SW/LW regions or background; one v2 gap, MOS doesn't carry pn's D63 neighbour fit (22 sections: 1 IN, 20 PENDING, 1 OUT). Asks Alistair which v2 items to schedule, and whether to add an ERROR_BUDGET term for faint Full Frame background spread.
- 16 Dec 21:50 (dispatcher): #15's 20:08 report: XSA download done, 69 of 71 ODFs complete; 0109980101 (16 MOS files) and 0110930101 (1 pn file) are incomplete and kept aside. Asks Alistair: (i) prep in rounds of ~25 with packing after each, (ii) pack first, then one batch, or (iii) wait for #61's round, which has now ended; and what to do with the 2 incomplete ODFs. The XSA entry under Needs Alistair looks out of date. No plan; held.
- 16 Dec 21:50 (dispatcher): #52 seq 32 answers your relay: the deep-field outer background is usable for the search (weights only) but biased, likely overestimating the source-region background (inferred). It says the 20% rule is measuring a model mismatch at the field edge, so fix the model, not the rule. Asks to pre-register a two-part background (exposure + area); it touches #61's mos_reduce and #52's mos_weights. Until D63 neighbours are handled, MOS joins no D63 target; the refusal goes into survey_mos next. No plan; held.
- 16 Dec 21:50 (dispatcher): #61 seq 1, round 1 checks: P2 and P4 pass on all 188 cameras; P3 as written fails on 112 (it says the rule is out of date; barycentre matches pn's on 188/188); P5 fails on 5 cameras, all deep M51 Small Window epochs (#52's background problem). 0164560901's MOS products must not be used until #52's D63 fix. No plan; held.
- 16 Dec 21:50 (dispatcher): merge seq 38: main still 42075ad. x2pulse59 c4ab4a4 prechecked: additions only, merges clean on main and on trial-docs1, no golden needed. It goes next as a one-entry round after Alistair's yes to trial-docs1. The two fast-forward lines under Waiting at your terminals are the same ask. No plan; held.
- 16 Dec 21:50 (dispatcher): #60 seq 4 idle: Alistair's yes in its terminal to steps 7 and 8 after the tag, each priced first (15.280 (12), 0a20c86); D237 has them as his decision then. Branch mossens isn't queued until the tag. Window closing. No plan; held.
- ALERT 16 Dec 19:50 (dispatcher): new terminal ask in merge's window: Alistair's yes to fast-forward main (see "Waiting at your terminals").
- ALERT 16 Dec 19:50 (dispatcher): files 189,891 of 200,000 (#52, 19:36; merge has 189,777 at 19:45), about 110 under the 190,000 alert line and up from 187,888 (#61, before its round 1). #61's round 1, now submitted, adds about 1.7k by its own estimate, so the line will probably be crossed tonight (~191.5k).
- 16 Dec 19:50 (dispatcher): merge seq 37 needs-you: rmk-m51 230be8a, rn42 943693f and x2intake59 df1e0fb merge clean on trial-docs1; manifest check clean, no golden needed; suite 1,002 passed, 0 failed. Main has NOT moved. For your check: #38 reported rn42 at 76d9e4c (15:28), later than the 943693f merged here. merge still thinks x2pulse59 waits for #59, but #59 merged main 42075ad into it (1edfd20, now c4ab4a4) and requeued it, so merge can be told. #38's item 2 waits for x2intake59 on main. No plan step for it; held.
- 16 Dec 19:50 (dispatcher): #59 seq 6 idle, two reports (19:14, 19:35): null job 12572613 COMPLETED (61.1 core-h for the step; item ~82.7 of a 148 cap); x2pulse59 c4ab4a4 queued, additions only against main by its report, no golden needed; 200 loose nulls and a 200-file extract deleted on Alistair's yes. Its remainder verdict is in the report. The older ask in its window (30 ODF copies, 40 null npz, 12:23) isn't mentioned, so its line stays. Possible board breach, for your judgement: after your D220 reminder, the 19:35 report describes per-block search outcomes on real X-2 data in words, beyond pass/fail and ratios (in git history, 737727d); not repeated here. Open with Alistair: whether to search X-2's other observations. No plan; held.
- 16 Dec 19:50 (dispatcher): #60 seq 3 DONE: Alistair chose seal option (i) in its terminal; job 12573140 COMPLETED (5.2 core-h, cap 17.5); S0-S3 all PASS by the registered rule. The two dry-run JSONs were deleted on his yes at 16:32, before instruction 3 asked to keep them. RATIO2 is the rule for future checks (his choice, by its report). None of this is in DECISIONS.md, and the #60 entry under Needs Alistair looks answered. Suite 1,000 passed, 4 failed: it says 3 are the re-make tests fixed in 35cf473 on main, its branch being older, but it writes "the 4 are the three", so the fourth isn't explained. Asks: fold sens_mos into survey_sensitivity at step 7 (certified file, after the tag) and production a50 with MOS at step 8? It recommends yes. No plan; held.
- 16 Dec 19:50 (dispatcher): #61 seq 1, three reports (19:13, 19:33, 19:34): pilot 12573165 done (4.9 core-h). P2 and P4 pass; P3 fails as written on 2 bare P13 targets (it says the check is out of date since the re-make); P5 fails on 0883550101 (outer-CCD background flagged suspect on both cameras). Round 1 SUBMITTED on Alistair's yes: job 12574364, 92 ObsIDs, expected 60-70 core-h, cap 80; not in DECISIONS.md. Asks you to relay its FOR #52 block (items/61/report.md), at Alistair's request: is that background usable, and does the 20% rule fit deep fields? No plan step lets the dispatcher relay it; held.
- 16 Dec 19:50 (dispatcher): #52 seq 31 running: the jittered M51 check is now a job, 12574370, on Alistair's yes (~30 core-h billed, inferred; cap 60; ~3 h wall, limit 6 h), same criteria A-D. Not in DECISIONS.md; the #52 entry under Needs Alistair looks answered, and its terminal ask is removed. Needs nothing until the job ends. No plan; held.
- ALERT 16 Dec 17:50 (dispatcher): possible seal breach, #60: before it read instruction 2, two dry runs (2 injections each, unscored) wrote real-data rows in sealed octaves to logs/sens_mos/s23/*_dry.json; by its report untracked, not opened since, and the terminal saw ratios only. S0 (ii) on 0110900201 also computed sealed octaves, in memory only.
- ALERT 16 Dec 17:50 (dispatcher): possible board breach (rule 1), for your judgement: #59's 16:15 report gives provisional p-values and an outcome from a search on real data (the X-2 remainder windows), already in git history (4ae653f). #57's 16:01 report gives fit statistics from X-2's real pulsed data (6d6f2f8). Not judged here, values not repeated. Compare D163, D220, D226.
- ALERT 16 Dec 17:50 (dispatcher): the XSA failed again at 16:19; #15's download stopped itself at 22 of 71 ODFs (22 complete and checked, 16.5 GB; 49 not obtained, 2 of them tried). New terminal asks: #60, #52, #15, #57 (see "Waiting at your terminals").
- 16 Dec 17:50 (dispatcher): #60 seq 2 needs-you, two reports (16:27, 16:30): S0 PASS, S1 FF and LW PASS (synthetic; ratios 0.98-1.18); p/g merged (e00e955). S2/S3 held: with injections kept out of sealed octaves, S2 (M51) has nothing to run on and S3 nothing below 0.2125 Hz. Asks Alistair (i)/(ii)/(iii), the dry-run deletion, then the job. The 16:27 job ask is overtaken by the seal question. No plan; held.
- 16 Dec 17:50 (dispatcher): #52 seq 31 needs-you: p/g done (33445c1, test 6/6). It also fixed a loader bug: MOS frame widths were unset, so survey_mos's real path would have run without R1 spreading; it says no measured result is affected. The jittered M51 check of that path is INCOMPLETE: load passes, B/C/D not reached (1.5 h timeout on login, against its estimate of under 1 h). Asks Alistair: smaller on login, or a job. No plan; held.
- 16 Dec 17:50 (dispatcher): #59 seq 5 running: x2intake59 df1e0fb QUEUED (job 12572506 COMPLETED, 16 sections rc 0, 16 ANALYSIS_ONLY rows, manifest none); merge can be told. x2pulse59 NOT merged with main: null job 12572613 imports from that tree, expected end 19:45-20:15 (cap 20:50). Your choice: wait, or a new branch x2pulse59m in a temporary worktree now (~1.6k files), with the remainder verdict as a second entry. No plan; held.
- 16 Dec 17:50 (dispatcher): #57 seq 8 done: direct T2 test on X-2, pre-registered: AGAINST B, outside the adoption rule; limits: one source, two segments, degenerate continuum fits. Process slip it reports: chmod +x on its own script (cluster rule). Stays paused (D225). No plan; held.
- 16 Dec 17:50 (dispatcher): #61 seq 1, two reports (16:21, 16:35): target list (439 targets / 312 ObsIDs at >= 17 ks), pool code, tests pass. Pilot job 12573165 running on Alistair's yes (cap 10 core-h). By its report Alistair also chose production in <target>/mos/ in the root ODFs tree, rounds with logs tarred, and the 33 downloads first (31 are on #15's list, so it downloads nothing). Not in DECISIONS.md. Same chmod slip as #57. The full run would reach ~194.5k files, hence the rounds. No plan; held.
- 16 Dec 17:50 (dispatcher): #15 seq 87: the report covers the download only, not instruction 87's removal of ref-d109k (D232 says merge already removed it). New guard in download_odfs.sh: stop after 2 failures in a row (intake15 7b83b7e). No plan step; held.
- 16 Dec 17:50 (dispatcher): files 188,116 of 200,000 (#52, 16:43), up from 186,856 at 15:20; under the 190,000 alert line by ~1,900.
- 16 Dec 15:50 (dispatcher): #60 seq 1 needs-you: plan, pre-registration (15.280, 5d3c0b5) and budget posted; nothing built or run. Branch mossens is on mos5a, then fast-forwarded to mossp df56a22 (window 1's survey_mos.py), which goes beyond instruction 1's "off mos5a". Asks you: (1) the go to build sens_mos.py and a50_mos.py and run S0-S3 on login: about 2-3 h in all, 1 thread, steps of 1 h or less, after a timing pilot (over POLICY's "about an hour" only if taken as one step; S0, S2 and S3 use real sections, so check this against "synthetic and jittered only"); (2) #52 to add p and g to load_instruments' dicts, cut with t in clip_to_pn (#52 owns mos_combine). It recommends yes to both. No plan step; held.
- 16 Dec 15:50 (dispatcher): merge seq 36 running: none of the three entries touches a certified module or golden input. rn42 and rmk-m51 (it added this one, records only) are on trial-docs1, suite running; then Alistair's yes to fast-forward main (not asked yet). Blocked on #59: x2pulse59 (137dad5) conflicts in summary.txt and the README rows, changes preprocess.sh for every run (background-CCD restriction, dss_check), and needs a golden statement, so #59 must merge main in and re-queue it; x2intake59 isn't queued and job 12572506 was still running at 14:59. If its rows change params.conf, merge says that is a certified input needing a re-stamp. #38's X-2 records and #37's a50/--list wait for it. No plan step; held.
- 16 Dec 15:50 (dispatcher): #38 seq 15, two reports (15:25, 15:28): item 1 done on Alistair's yes (login, 90 CPU-s each). The template does NOT explain 0883780201's move, against D232's guess; D118's S fix does (off: 1.251; 26 Nov record 1.252; new 1.051). It says the new records are right for v1. The other five moved sections are presumed the same, not checked. rn42 is now 76d9e4c, later than the 943693f in merge's trial. Item 2 waits for x2intake59 on main. Null resume 12572282 is running, so its terminal ask is removed. No plan step; held.
- 16 Dec 15:50 (dispatcher): #57 seq 7 done (its 15:02 needs-you is superseded): 4a had already run on Alistair's in-session go before instruction 7; grid and truths unchanged. Symmetry check PASS on all 252 targets; verdict MIXED, depends on the truth (27 of 27 responses): B gains if the pulsed spectrum is universal and loses if the pulsed fraction is flat. It corrected a sign error in (17)(d)'s loss formula after registration (its 15:02 report). X-2 was not in (17), so it is a separate, weak check; the report gives percentages from #59's real-data fold, for your judgement against D220's limits (not repeated here). Asks: pre-register a direct T2 test on X-2 (analytic, login, a copy of #59's inputs)? Otherwise it stays paused. No plan step; held.
- 16 Dec 15:50 (dispatcher): files 186,856 of 200,000 (#60, 15:20), up from 183,042 (merge, 14:59). #60 puts ~1.5k down to its worktree; the rest isn't explained. Under the 190,000 alert line, but #61's worktree is to come.
- ALERT 16 Dec 13:50 (dispatcher): #38's null job 12570212 stopped early on its own guard (28 of 200 blocks, 34.1 core-h billed with the injections; Slurm shows COMPLETED because a `| tail` hides the exit code). New terminal ask in #38's window: resume, ~160 core-h more (cap 208). That makes ~194 expected against the ~190 approved (D230), and up to ~242 at the cap against 224.
- 16 Dec 13:50 (dispatcher): merge seq 35 done: MAIN MOVED f758bf9 -> 42075ad, the re-make round is merged; H (a3ac061) and I (fbd4b0a, job 12570227, 4/4 identical with an empty accept list) done on Alistair's yes. Suite on 990f35a 1,002 passed, 0 failed (its 956 was a parsing artefact). This is the trigger for #38 (red-noise records), #37 (a50 rebuild) and #13 (re-stamp), which are yours to send (37.3; instruction 35). The docs batch is next in the queue. Root tree still at f758bf9. The ref worktree is no longer needed for I, so #15 can be told. Held.
- 16 Dec 13:50 (dispatcher): #38 seq 13 needs-you: injections 12570213 done (63/63 files). Nulls: the reproduction check passed (4/4 seeds bit-identical), then the wrapper judged a peak at the shared 0.2125 Hz octave edge against the wrong octave. It fixed this in reach_nulls.py only (b6bad3d, no search module): such an edge peak is clamped to the range of the octave above. It says the 28 finished blocks are unchanged and nothing is scored. The fix comes after pre-registration, so it may need your word before the resume. Instruction 13's three items come after scoring. No plan step; held.
- 16 Dec 13:50 (dispatcher): #59 seq 3 needs-you: recovery PASS in both observations by the pre-registered rule; job 12570658 COMPLETED, 19.8 core-h (priced ~23, cap 48); prediction committed before the observed file was opened (0a291c3). Unweighted beat weighted in both, against its prediction; causes untested. Asks Alistair (D220 task 5): (a) X-2 as a stage-A calibrator for #57, with a short new pre-registration; (b) v1 intake of X-2; and the deletions listed above. For your judgement: D220 limits the board to pass/fail and ratios, and the report also gives null-exceedance, offset and interval details; not repeated here. No plan step; held.
- 16 Dec 13:50 (dispatcher): #15 seq 86 done: B5 done on Alistair's yes (65 json files packed and verified, 63 net); 15.229 (62z)(18) on rmk-m51 230be8a queued as a new records entry. Files 177,267. Waits for word that ref-d109k is free (merge now says so), then Alistair's yes to retire it. No plan step; held.
- 16 Dec 13:50 (dispatcher): #52 seq 29 done, three reports (12:15, 12:18, 12:57): N2-FF/LW PASS (login, a stated deviation, 0 core-h); B3 PASS (job 12571235 on Alistair's yes, ~10.0 core-h, cap 24). Step 5 is complete for FF, LW and SW at 17 ks and above. 5a prediction answered: 15.271 (30)(c) unchanged, bit-identical, zn_search_fast.py added to GOLD_ACCEPT (Alistair's OK), judged against the post-tag main's reference. Waits for the post-tag MOS round; N1-short waits for #38's 15.240. No plan step; held.
- ALERT 16 Dec 11:50 (dispatcher): new terminal asks in merge's window, live since 09:58: H (ADOPTED line, login) and I (orbit freeze, one job, ~0.4 core-h, then --write). Also a failed job, already fixed: #59's 12569786 died after 1 s (wrong python in its script, ~0 core-h); resubmitted on Alistair's yes.
- 16 Dec 11:50 (dispatcher): merge seq 34 needs-you: suite green on trial-rmk 990f35a (956 passed, 0 failed, 36 skipped). Main is still f758bf9, on purpose: instruction 34 said merge, then H and I; merge says CLAUDE.md needs a manifest module to reach main with its ADOPTED line, so it will do H, I, then ff main unless the board says otherwise. For your word on the order. I is now ~0.4 core-h (STATUS had ~0.2). The report gives no exact command lines. No plan step; held.
- 16 Dec 11:50 (dispatcher): #15 seq 86 done: B4 done on Alistair's yes, 741 files removed, 627 net, 57 packs hash-checked; files 178,255. It explains merge's 956 vs its 1,002 as a counting difference (identical per-suite lines) and has told merge. ref-d109k kept until I. rmk-m51's queue note now points at 98dbe6c (by its report records only, no code since a1e17c0); merge's trial has a1e17c0. Waits for the round on main. No plan step; held.
- 16 Dec 11:50 (dispatcher): #38 seq 12: plan registered (15.240 (16), d35 83964ff) and both jobs SUBMITTED on Alistair's yes in its terminal: 12570212 (nulls, ~185 core-h, cap 208) and 12570213 (synthetic injections, ~5, cap 16), ~190 in all. F10 and F15 (400 each) decide; F12 and F17 (100 each) are checks only. The approval isn't in DECISIONS.md. The report doesn't give the decision rule or say which remedy counts as a bug fix, which instruction 12 asked for. Reports when both end. No plan step; held.
- 16 Dec 11:50 (dispatcher): #52 seq 28, three reports (10:00, 10:40, 11:33): SW confirmation PASS (M51, fresh seed, 48 cells, 0 fail); on Alistair's "yes go ahead" in its terminal SW spreading is now ON, so FF, LW and SW all are (mos5a 31454f2, not queued); figure 187 done (1237ec3). The SW yes isn't in DECISIONS.md. Next it pre-registers B3 (~5-15 core-h) and N2-FF/LW (~5-25 core-h) and brings the sbatch commands to Alistair. The reports don't mention instruction 28's 5a prediction. No plan step; held.
- 16 Dec 11:50 (dispatcher): #59 seq 3, three reports (two at 09:51, 11:07): phase-blind prediction recorded before any fold (15.279 (7)), inputs packed, pilot priced; job 12570658 (1000 nulls, ~23 core-h, cap 48) running since 11:06 on Alistair's yes. That is over #59's 10 core-h; the yes is by its report, not in DECISIONS.md. It also asked whether running without the full suite is accepted (code byte-identical to b9e5dbf); no answer on the board that I can see. Verdict next. No plan step; held.
- 16 Dec 09:50 (dispatcher): #15 seq 85 done, two reports (09:24, 09:44), each on Alistair's yes. (1) Pre-switch check: main's and rmktests' versions of the tests both 4/4 PASS on the old products, so the 3 failures came from the new products, as diagnosed; the extract is deleted. (2) Worktrees: groups A and B gone, and figidx46 and longpfig from C; 11 removed in all, branches kept, B's 98 ignored records tarred and hash-checked into archive/wt_records/. Files 178,772 of 200,000, so the 190,000 alert is cleared. Open: the ref worktree (ref-d109k) is kept, merge's call (D226: until I); #15 waits for "G accepted" before B4 (627 files), which D226 records as accepted, but #15 may not have been told. Needs nothing from Alistair now. No plan step; held.
- ALERT 16 Dec 07:50 (dispatcher): files 190,579 of 200,000 (merge, 15 Dec 21:52), still over the 190,000 alert line; down from 195,030 (#52, 21:45). The report doesn't give the cause.
- 16 Dec 07:50 (dispatcher): merge seq 33 done: the G report reposted in the board's format (D226; instruction 33 step 1). It doesn't mention step 2 (add rmktests, run the suite, merge the round, then H and I): main still f758bf9, nothing merged, no H or I ask yet. State is done, so it isn't clear whether merge is carrying on. No plan step; held.
- ALERT 15 Dec 21:50 (dispatcher): files 195,030 of 200,000 (#52, 21:45), still over 190,000. New terminal ask: #15's removal of 3 finished worktrees (4,420 files), in the root tree.
- ALERT 15 Dec 21:50 (dispatcher): possible board breach (rule 1), for your judgement: merge's 19:57 report on G gives values from searches on real sections (the window slot's z1 change, the orbit real slots, the fast-slot cell swaps); its 21:42 report repeats part. Both are in git history (6869b99, 0d512b1). It may count as a golden test result; not judged here, values not repeated. Compare D163.
- 15 Dec 21:50 (dispatcher): merge seq 32 idle (21:42; replaces its needs-you of 19:57): G DONE on trial-rmk b5d9c03, 4 jobs COMPLETED 0:0, ~29 core-h. (a), (b), (d), (e) pass. (c) FAILED as written; merge says Alistair accepted it (his yes, 15 Dec; not in DECISIONS.md). (c') now passes: merge's own first count was wrong in method, and it says #15 applied the registered rule; #15's board report doesn't mention this, and merge checked the constant and the clause, not the arithmetic. Main still f758bf9. Left before main: rmktests and a green suite, then H (ADOPTED line) and I (orbit refreeze --write), each Alistair's yes; no exact commands given yet. Held.
- 15 Dec 21:50 (dispatcher): #15 seq 85 needs-you: worktree inventory done, nothing removed (45 worktrees). A 4,420 files now; B 9,392 after tarring their records; C 3,920, the owner's call. By its figures ~190,600 files after A, ~181,200 after A+B. The pre-switch test yes is still open. Held.
- 15 Dec 21:50 (dispatcher): #52 seq 28 running: it reports Alistair's yes in its terminal to the SW confirmation re-run, so the MOS SW entry under Needs Alistair looks answered for now. Started on login (synthetic, 1 thread, ~45 min), rule pre-registered (85bcf65); SW stays OFF; a pass comes back to Alistair. It puts file growth at ~7.9k since its last report, but that report (16:58) had 192,802, so ~2.2k. Held.
- ALERT 15 Dec 19:50 (dispatcher): files 195,231 of 200,000 (#15, 18:48), up from 193,471 (#57, 17:56); #15 puts ~1,550 of the rise down to its rmktests worktree. ~1,770 left to the ~197,000 cap. New terminal ask: #15's temporary extraction, test run and deletion (D224 step 1), in #15's window.
- 15 Dec 19:50 (dispatcher): #15 seq 84 needs-you: the 3 red tests diagnosed and fixed on rmktests 6099185, queued for the re-make round; suite on trial-rmk b5d9c03 + rmktests 1,002 passed, 0 failed, 37 skipped. frame_raw_equiv: steady 686 us offset, the Roemer term of barycentring at P13's own position (0.33" from RA_OBJ), tool fixed; gti_monitor: pinned sum_p came from the old list, new value pinned; jitter comb gate: #15 says the property holds (T1-T4 retention all <= 2e-3), but at T2 count K now keeps 3.02e-3 (was 1.63e-3), so the test's gate takes count 2K, in a table per list. Instruction 84's step 1 (pass on the pre-switch products) is NOT run, so the fixes come before that check; it waits for Alistair's yes. No plan step; held.
- 15 Dec 19:50 (dispatcher): #57 seq 5 needs-you: joint N_H fits done (7 sources, 83 spectra; Gamma at its 0 bound in 10/20 and 16/31 sections; NGC 300 at its HI4PI floor; M82 X-2 still poor, chi2/dof 1.94). Calibrators after the significance gate: 27 sections, P13 and NGC 5907 only. Task 3: NOT DISTINGUISHED, and it says the test has no power. Asks the overseer: (1) pause task 4 until the IN list holds the new targets (it recommends yes: today's 73 targets are the known pulsars' own observations, so circular); (2) report M82 X-2 targets separately, outside the rule (recommends yes); (3) keep NGC 300 at its floor as pre-registered (recommends yes). No jobs. No plan step; held.
- 58: instruction 2 unanswered for 3 h
- ALERT 15 Dec 17:50 (dispatcher): merge's suite on trial-rmk b5d9c03 FAILED: 953 passed, 3 failed, 36 skipped. New terminal ask: G's 4 sbatch, in merge's window (~29-30 core-h expected, limits ~42; approved ~31). Files still over the 190,000 alert line: latest reported 192,802 (#52, 16:58). #59's job 12565476 hit NODE_FAIL (node m5005, before the script started); resubmitted on Alistair's yes, 12565516 COMPLETED.
- 15 Dec 17:50 (dispatcher): merge seq 31 needs-you: the failures are test_frame_raw_equiv (0693760401), test_gti_monitor reproduces_measure_on_0941150101 and test_jitter_null real_comb_gate_holds_retention (0941150101). The same 3 fail on main f758bf9, so it says not the merge; the trial tree gave 956/0/36 before E/F. Candidate cause, not tested by merge: step E re-made both sections' products. Asks the overseer/#15: #15 reads the three assertions against the new products and says expected or not; then update the tests on a branch, or explain. It won't merge with a red suite; it says G doesn't depend on them. G would write ~55 files, to ~192,592 (cap ~197,000). Plan: any failed suite is for overseer. Held.
- 15 Dec 17:50 (dispatcher): #52 seq 28 needs-you (16:58): it reports Alistair's terminal answer: accept LW, re-run FF, keep working on SW. LW ON. FF's fresh-seed confirmation PASSED (0 of 120 cells), now ON by default. SW lattice test 3 FAILED by its rule (M51 1 of 48 cells, one maximum of 6, +10.8 vs +10; Holmberg IX 0 of 32), stays OFF; residual put down to the outer-CCD exposure line (k / 2.7 s), in the control too. Asks Alistair: SW ON on this evidence, or a confirmation re-run first (M51, fresh seed, ~45 min login)? The FF/SW entry under Needs Alistair (D218) looks out of date; FF's switch isn't in DECISIONS.md. The report doesn't mention instruction 28's 5a prediction. Held.
- 15 Dec 17:50 (dispatcher): #59 seq 2 done: preprocessing of 0803990401 and 0803990601 done in its own folder (a3207ba), dss_check passed, production folders unchanged, ~0.12 core-h in all; no phase, fold or search computed. Next, by its report: phase-blind sums and the prediction into 15.279, then a one-realisation login pilot, then the recovery sbatch on Alistair's yes. No question, no plan step; held.
- 15 Dec 17:50 (dispatcher): #15 seq 83 done: on Alistair's yes to A and B1-B3, 1,821 files freed (191,176 at 16:09; other sessions have added since). B4 (627 files, the install sources) waits for G to pass and his yes. Its 15:57 report estimates ~150 files for the v1 run (73 targets; the long-period part unverified; a50 and sensitivity runs not included) and lists 1,027 files in older tagged sets as the owners' call. No plan step; held.
- 15 Dec 17:50 (dispatcher): #58 (withdrawn, D221) got a report from Alistair's NGC 6946 X-1 paper session (wt_6946seg): board_watch.sh typed #58's instruction 2 into that window, which isn't a board session. Nothing was done there. Asks to have the watcher's 58/59 point at #59's window only. It names wt_pulse59; D222 has wt_x2pulse59. Held.
- ALERT 15 Dec 15:50 (dispatcher): file count 192,259 of 200,000 (#52, 15:41), over the 190,000 alert line; up from 189,010 at 12:04. Cause not established: #15 says F added one file and the rest is other sessions (not examined); merge guesses #15's rewrite of 741 files and the layout copies.
- 15 Dec 15:50 (dispatcher): #15 seq 82 done: steps E and F DONE (Alistair's "Yes to F"); stats/template.npz = template_rmk_d (422ac772), old one archived; 741 installed files re-hashed, 0 mismatches; prediction v4 = v3 (9037c0aa); round 1.64 core-h, G's ~31 still ahead. Queue: rmk 31e3438, rmk-m51 a1e17c0, rmkparams 7dd4126. Asks the board to lift the freeze (D208) and send G to merge. The report doesn't mention the layout choice or the diff count instruction 82 asked for. No plan step; held.
- 15 Dec 15:50 (dispatcher): merge seq 30 idle: trial-rmk b5d9c03 (a1e17c0 merged clean, no code module changed); suite not re-run, waits for the board's go, then suite and G against prediction_rmk_v3.json (each sbatch Alistair's yes). Main still f758bf9. No plan step; held.
- 15 Dec 15:50 (dispatcher): #57 seq 2 idle: D217's amendments recorded (ab615af), engine and 5 synthetic tests pass (c47e892), 0 core-h; asks to be told when the freeze lifts (step 2 waits). No plan step; held.
- 15 Dec 15:50 (dispatcher): #52 seq 28 needs-you: lattice test 2 (synthetic, login, 0 core-h): LW PASS, spreading now ON by default for LW; FF fails the rule on 1 cell of 120 (by 0.1; it calls this chance, after the fact), SW on 3 cells (Z3, 0.85-1.7 Hz). Asks Alistair: FF and SW ON anyway (it recommends yes) or leave OFF? Both stay OFF meanwhile. The LW switch rests on Alistair's conditional yes as #52 reports it; not in DECISIONS.md (D215 has the default OFF until he says). The report doesn't mention instruction 28's 5a prediction. Held.
- ALERT 15 Dec 13:50 (dispatcher): new terminal ask: #15 step E (install_E.py, login), layout choice and yes, in #15's window; E also waits for the board's go. #52's N2-SW re-test FAILED rule K at first pass (below).
- 15 Dec 13:50 (dispatcher): #52 seq 27 needs-you: job 12563256 COMPLETED 0:0 (8.5 min, 2.3 core-h of cap 12), so D211's condition for #15's E and F looks met; the board has not told #15 yet (no plan step). Rule L passes (R1 removes the frame-lattice lines). Rule K fails at first pass in the 0.21-1.7 Hz octaves of both targets; formally a FAIL only after the r 50-99 re-run (a separate yes). #52's after-the-fact diagnosis: the spread sweep still normalises by sum w^2, so R1 biases spread sweeps low, FF and LW too; the unspread refinement is not affected (wt_mos2 15.271 (26), 258a7db). Asks Alistair: (1) spreading default back to OFF until fixed (it recommends yes; this would reverse his 15 Dec answer, D210); (2) fix the normalisation per frequency and pre-register a fresh re-test instead of the r 50-99 re-run (it recommends yes). Instruction 26 (5a prediction) depends on (1). Files 189,010. Held.
- 15 Dec 13:50 (dispatcher): #15 seq 78 blocked: D2 PASS (job 12563217, 0.20 core-h of cap 2; template_rmk_d.npz byte-identical to template_rmk.npz); round so far 1.64 core-h. It withdraws its freeze-breach flag on 12563256 (its first seq 77 report, 11:58; D211 covers the job). E ready (dry runs 741 files, 57 sections, 0 problems); asks the board's word that #52's job has ended, and Alistair's layout choice and yes. Files 189,007 (alert line 190,000). Held.
- ALERT 15 Dec 11:50 (dispatcher): new terminal ask: #15 step D2 `sbatch slurm/submit_rmkD2.sh` (cap 2 core-h, expected 0.2-0.3), waiting for Alistair's yes in #15's window.
- 15 Dec 11:50 (dispatcher): #15 seq 77 needs-you: step D PASS, 0 departures (job 12562220, 1.38 core-h of cap 8; rmk-m51 32f9020): COUNTS equal and BACKSCAL ratio 1.000000 on all 48 spectra, cleaned event lists unchanged; pre-D copies verified. D2 prepared (e867398), not submitted. Round cost 1.44 core-h; files 187,180. #52 seq 25, two reports (10:14, 10:20), says Alistair answered in its terminal on 15 Dec: "Yes to both changes" (R1 for SW MOS; spreading the default now for FF/LW/SW, not post-tag), applied on mos5a 194c27f, pn-only paths byte-identical, tests pass; every merged pn+MOS number now differs from 15.271's, golden 5a's included (5a's golden to be frozen in the post-tag MOS round). He also said yes to the N2-SW re-test, held until the board lifts D208. Not yet in DECISIONS.md; the MOS entry under Needs Alistair looks answered. No plan steps; both held.
- ALERT 14 Dec 17:50 (dispatcher): new terminal ask: #15 step D `sbatch slurm/submit_rmkD.sh` (8 core-h cap, expected 2-3), waiting for Alistair's yes in #15's window.
- 14 Dec 17:50 (dispatcher): #15 seq 77 needs-you: step C PASS (job 12556919, 0.06 core-h of cap 1; 57 tars in archive/pre_rmk_20261214/, 429 files, 11.85 GB, all re-read and hash-checked, problems []; sha256 of 741 install sources recorded; nothing deleted). Step D prepared, not submitted (rmk-m51 1f3e7db; registered checks DSS<99, COUNTS equal, BACKSCAL ratio 1+-1e-3, pn_clean columns equal); waits for Alistair's yes. Files 187,208. #52 seq 25 needs-you: freeze acknowledged, nothing submitted, re-test script marked FROZEN; offers the R1 lattice validation figure on login (synthetic only); Needs Alistair unchanged (R1 for SW? FF/LW default now or after tag?). merge seq 30 idle: freeze acknowledged, nothing run; trial-rmk 5809b05, main f758bf9; waits for #15's F report and the board's go for G. No plan steps; all held.
- 14 Dec 15:50 (dispatcher): #15 seq 76 blocked: Alistair said yes in chat (15.229 (62z)(4)) to the re-make total ~50-53 core-h / caps ~65 (D158), the rmkparams params.conf deviation (six golden sections) and step D2; rmk-m51 now 9f038b2 (summary only); no jobs; files 186,924. Asks the board when step C (archive of dir/) may start; then it shows Alistair the exact archive command. Not yet in DECISIONS.md. No plan step; held.
- ALERT 14 Dec 13:50 (dispatcher): #15 seq 76 quote overrun: this round now ~34-37 core-h expected, caps ~65 (approved ~31-36, caps ~55, D205); re-make total ~50-53 (caps ~81) is over 50, back to Alistair per D158. New terminal ask: #52 sbatch submit_mos5_N2r1.sh (cap 12), after the SW answer.
- 14 Dec 13:50 (dispatcher): #15 seq 76 needs-you: gap 2 YES (11 of 16 at-99 sections feed template_rmk) -> new step D2 (stage A -> template_rmk_d.npz, ~0.2-0.3, cap 2); 16 vs 18 settled (record miscount); gap 1 branch rmkparams 7dd4126 queued, changes SIX golden-input sections (not 5), deviation for Alistair; v4 rule recorded; asks Alistair: >50 total, higher caps, params.conf deviation, D2; asks board when C may start. Files 186,881. #52 seq 24 needs-you: R1 built per mode (all off by default), lattice test passes FF/LW/SW; N2-SW re-test pre-registered (fresh seeds n2r1), priced ~3-5 core-h cap 12, not submitted; asks Alistair R1 for SW (rec. yes), then yes to the sbatch; also asks whether FF/LW spreading should be default now (changes golden 5a merged numbers) or stay off until post-tag. merge seq 29 done: trial-rmk 5809b05 (+ rmkparams 7dd4126), suite 956/0/36; six golden-input sections change (deviation for Alistair); F installs template_rmk_d.npz; waits for Alistair's decisions, the freeze-window notice, then B-E and D2. No plan steps; all held.
- 14 Dec 11:50 (dispatcher): #52 seq 23 needs-you: N2-SW scored with (i): FAIL (Holmberg IX X-1), pass (M51 ULX-7), cause = pn SW sweep bins beating against MOS 0.3 s frames; says Alistair chose R1 and a MINOR seal deviation in its terminal (asks D-numbers for both); asks Alistair whether R1 covers SW MOS. merge seq 29 done: step A trial-rmk eaefb35, suite 956/0/36; still missing params.conf entry and prediction v4. #42 seq 20 done: nomail42 e0dd4c7 queued with claudemd42 (docs batch). No plan steps; all held.
- 14 Dec 11:50: #52 seq 23, merge seq 29, #42 seq 20 (D206). Sent: #52 24. Earlier (D205): #15 76, merge 29, #42 20.
- Next: #15's gaps closed (prediction v4, params.conf entry, re-make total) + merge's trial merge -> tell sessions the
  freeze window, then step C on Alistair's yes. #52: J2b's verdict.
- Merge queue: the re-make round (rmk, rmk-m51, params.conf entry, z3row 15f5c49); then a docs batch: phys165 27b4c2e,
  d35 3a3a454, fullrun37 a6080fe, item56, claudemd42, the slurm/ --mail cleanup.
- When the re-make merges, send #38 (red-noise records), #37 (a50 rebuild, from the new main) and #13 (re-stamp).
  After the tag: one MOS merge round (mos0, mos1, 5a, clip fix).

## Items

| ID | Item | Folder of its conversation | Effort | State | Doing | Last report |
|---|---|---|---|---|---|---|
| merge | merge session | root tree | high | needs-you | seq 38: x2pulse59 c4ab4a4 prechecked (clean, no golden); still waits for Alistair's yes to fast-forward main to trial-docs1; for overseer | 16 Dec 19:56 |
| 11 | #18 (multi-target), was #11 | wt_mt | medium | idle | RA_OBJ barycentring for X-2 bare accepted by Alistair (15.235 (11)); targets18 on main; tag runs wait for D63 | 30 Nov 14:56 |
| 13 | certificate | wt_cert13 | high | done | max rule coded (6849f7c), union 2 -> 2, suite 827/0/5; cert13 re-queued at 325eb1b; waits for combined golden (D65) | 28 Nov 16:36 |
| 15 | survey intake | wt_d109 | medium | needs-you | seq 88: SW/LW scoping done (no v1 fix; v2 items); XSA download done, 69 of 71 ODFs complete; their prep is blocked by the file quota; for overseer | 16 Dec 20:08 |
| 23 | C1: real-data jitter nulls | wt_jitter23 | medium | idle | seq 6: D143 rules recorded (e2b1400); waits for the tag, then the pilot at Alistair's terminal | 4 Dec 09:25 |
| 24 | C2: local whitening | wt_whiten24 | medium | needs-you | seq 8: open-band D2 flag calibrated in 8/9 cells; asks (i)/(ii) for ordinary targets at 10 ks (2.7%) | 7 Dec 21:00 |
| 27 | detection policy | wt_policy27 | high | done | seq 14: D152, REV. 14 seal consequences DECIDED; waits for #23/#24 or #19's N | 6 Dec 15:52 |
| 38 | D35: spans below 17 ks | wt_d35 | medium | done | seq 15: null job 12572282 done (158.7 core-h); clamp (b) passes at 10 and 15 ks, count (a) fails; v1 unchanged, (b-low) is post-tag; item 2 waits for x2intake59 on main; for overseer | 17 Dec 00:10 |
| 48 | completeness maps (checklist #54) | wt_compl48 | medium | needs-you | seq 4: orbit cells on the He-donor bank (16 cells, fbc68aa); checklist #54 = board 48; for overseer | 9 Dec 12:41 |
| 49 | full-span stack above 120 ks | wt_stack49 | high | done | closed: gain <= 0.8%, no target > 135.8 ks; stack49 docs-only to the queue | 3 Dec 14:26 |
| 50 | coherent long-orbit study | wt_lorb50 | high | done | closed as a known v1 limitation; lorb50 queued (docs) | 4 Dec 14:44 |
| 51 | cross-epoch scoping (v2) | wt_xep51 | medium | idle | xep51 queued; model-only study after the tag | 3 Dec 23:56 |
| 52 | MOS add-on (v2) | wt_inst52 | medium | needs-you | seq 33: two-part background pre-registered (48ccf0b); D63 refusal built; building mos_bkg2.py and S1-S5 (synthetic, login); T1 diagnosis waits for Alistair's yes; for overseer | 16 Dec 22:01 |
| 53 | better refine (peak finding), in v1 | wt_refine53 | medium | waiting | refine53 20e5721 queued (deviation accepted); in merge.7 | 4 Dec 20:30 |
| 55 | ULX-3 paper: jerk / short-orbit paragraph test (study outside the repo) | wt_jerk55 | medium | done | seq 3: tasks 1-5 done, write-up in study folder; waits for Alistair's read | 8 Dec 11:35 |
| 56 | dip, flare and wind census: feasibility (post-v1 decision) | wt_dips56 | medium | done | seq 5: NO-GO by the pre-registered rule (89.2% vs 90% at 1/14 points); item56 queued (docs batch); 26.3 core-h; pulx close 56 | 13 Dec 17:28 |
| 57 | weights template study (v2) | wt_weights57 | medium | done | seq 8: direct T2 test on X-2 done, AGAINST B (outside the adoption rule); paused (D225); for overseer | 16 Dec 16:01 |
| 59 | NGC 1313 X-2 known-pulsar recovery (2017 obs) | wt_x2pulse59 | medium | idle | seq 6: remainder step closed; x2intake59 and x2pulse59 c4ab4a4 both queued; for overseer | 16 Dec 19:35 |
| 60 | MOS window 2: a50/a95 with MOS (v2) | wt_mossens | medium | idle | seq 4: nothing more until after the tag (steps 7-8 then, each priced first); window closing; for overseer | 16 Dec 19:56 |
| 61 | MOS window 3: MOS reduction for the survey list (v2) | wt_mosred | medium | needs-you | seq 1: mosred lacks #52's D171 split, 13 SW targets to regenerate; port, rerun and deletions wait for Alistair; for overseer | 16 Dec 22:01 |
| 25 | artefact battery rev3 | root tree | medium | settled | p14a-calib on main (15285f7) | 26 Nov 21:50 |
| 37 | v1 survey price and full run | wt_a95cut | medium | needs-you | seq 9: Z3 threshold-label bug confirmed (judged on wrong octave row, ~4.5x Z3 FA est.); fix (a)/(b) before v1; fullrun37 a6080fe; for overseer | 11 Dec 17:23 |
| 41 | quota and packing | root tree | medium | paused | settled; window closed (30 Nov); reopen if the file quota needs work | 27 Nov 19:44 |
| 42 | methods paper (#43, #45) | root tree | medium | waiting | seq 20: nomail42 e0dd4c7 + claudemd42 queued (docs batch after the re-make round) | 14 Dec 11:31 |
| 44 | long-period part (#44, #46, #47); orbit sensitivity study (D165) | wt_lattice47 | medium | done | seq 36: #57 closed (D184); phys165 queued 27b4c2e (stats not in git: force-add is Alistair's call); rm of 4 leftovers waits for Alistair's yes; 25.3/50 core-h; for overseer | 11 Dec 11:41 |
| 47 | β study | - | high | not started | no conversation found | - |

## Plans
The dispatcher may send only these steps, when their conditions are clearly met. Anything else
goes to "For overseer". A step that starts with "trigger:" is set off by another item's report.

- **merge**:
  - `merge.9`: instruction 24 (D158: params103 option 2 and d109study after main moves). Its report: for overseer,
    who then tells #15 main is final.
  - `merge.8`: superseded by merge.9. Was instruction 23 (D156: orbit refreeze on Alistair's yes; then ff main with params103 before a50; git gc).
    Its reports: for overseer. a50 and the re-stamp wait for the region re-make (D157).
  - `merge.7`: SENT 6 Dec (instruction 21, D148). Its reports: for overseer. Was: trigger: #44 reports the D128 re-measured thresholds (stages 1 and 2) fitted and queued, AND #53's
    option is settled (implemented and queued under B, or not in v1). Then for overseer, who sends one trial merge of
    main + lattice47 + d109k + d35 + nulls47 (+ refine53) + stack49 + d88rows, and one golden: real and window jobs with
    ZSQW_TEMPLATE_FILE set in the job script, judged against prediction_template_d109.json (D135); the orbit golden
    against lattice47's and d109k's orbit predictions; #38's 15.240 (2) prediction. Commands at Alistair's terminal.
  - `merge.5` note: #15 has run d109's fast golden (Alistair's yes). Reuse it if the trial merge's coherent-path
    modules are bit-identical to d109's; run the orbit golden on lattice47 + d109 together.
  - `merge.6`: instruction 20 (trace the root tree's signal_summary.csv change from metadata). Its report: for
    overseer, who takes the proposal to Alistair.
  - `merge.5`: trigger: d103 queued with its recorded golden prediction (15.x), AND the orbit-threshold question
    settled (44.15 and Alistair). Then for overseer, who sends one trial merge of main + lattice47 + d103 and one
    golden with both predictions (D114).
  - `merge.4`: done (seq 19: main 864930c). Was: instruction 19 (D112: flow42, methods42, detmap46, docs and study only, no golden). Its report:
    if clean and no MANIFEST/ADOPTED/ROW_INPUTS file touched, hold; send #42 "flow42 and methods42 are on main
    (merge report). Wait." Otherwise for overseer.
  - `merge.1`: after each merge it reports, hold if it is carrying on with its queue (D64 order;
    cert13 waits for D63, D65). Send only the plan steps that the merge triggers for other items.
  - Any failed suite, conflict it can't resolve, or golden difference: for overseer.
- **11** (now #18):
  - `11.2`: its swap-job report: if all 6 targets check out as the pilot did, hold; otherwise for
    overseer.
  - `11.3`: its batch-1 tag list and script prepared, not submitted: hold. Under D66 only tags in
    neighbour fields change. Once #15's selection list exists (15.5), the overseer tells #11 which
    tags can run now.
- **13**:
  - `13.1`: when it reports the build_cert.py draft committed, with no new NEEDS YOU, hold. It
    waits for a95cut and #46.
  - `13.2`: sent 27 Nov 16:20.
  - `13.3`: done (D65, D66).
  - `13.4`: its max-rule report (per-octave changes, union check, re-queued): hold if the union check
    is confirmed and the suite passes; otherwise for overseer. The certificate's final build waits
    for the combined merge (D65).
- **15**:
  - `15.28`: instruction 57 (D158: production switch outline, quantitative golden prediction, expected core-h).
    Its report (step 1 sbatch ready): for overseer; over 50 core-h expected goes to Alistair.
  - `15.27`: done (seq 56). Was instruction 56 (D157: region re-make before v1; pre-register, then sbatch on Alistair's yes; queue for
    the merge golden). Its reports: for overseer. Then send #37 (records, a50) and #13 (re-stamp) after that merge.
  - `15.26`: done (seq 55). Was instruction 55 (D156: hand-region geometry check; tidy stage 2 after the params merge). Its report: for
    overseer, who takes the re-make timing to Alistair.
  - `15.25`: done (seq 54). Was instruction 54 (D155: gallery file paths, orange-line misfit over 37 targets, tidy plan). Its report:
    for overseer, who takes it to Alistair.
  - `15.24`: instruction 47 (D136). Its report: for overseer, who takes the window golden's (c) to Alistair.
  - `15.23`: done (seq 46: gallery 37/37; window golden (d) PASS, (c) FAIL).
  - `15.1`: while downloads, the memory test or the Slurm job are running, hold.
  - `15.2`: when the first Slurm job has finished with every ObsID ok, and the file count is under
    190,000, send: "Record batch 1's outcome in §15.229. Then price batch 2 (up to N = min(50,
    floor((195,000 − used)/500)) ObsIDs) the same way. If it needs XSA downloads, list them under
    NEEDS YOU and don't download them. If it is at most 50 core-h billed and its file projection
    stays under 194,000, prepare the job for the ObsIDs that need no download (D10), and ask
    Alistair for his yes in your terminal (D59)."
  - Any failed ObsID, a price over 50 core-h, or a file count over 190,000: for overseer.
  - `15.3`: when its report answers instruction 12 (items 1-4), with no NEEDS YOU beyond the two
    reruns, send: "D63 (Alistair, 27 Nov; read DECISIONS.md D63 in full): v1.0 changes how target
    photons are selected and weighted. (1) The spatial factor p in w = p·g(E)^β comes from a joint fit
    of the target, its catalogued neighbours within about 2' and the background: fixed PSF shapes at
    fixed positions, amplitudes free (EM on the photons, like emldetect's multi-source fit). p is then
    the photon's fitted target probability, three-way. Extraction goes out to 60", with no neighbour
    masks. g(E)^β is unchanged. (2) Exposure-aware areas everywhere; the fov check tests the timing
    and background circles only. (3) An attribution check where a fitted neighbour lies within 30".
    Stage 1 is design and price only; change no code. Building on your answers to 12/4a, report:
    where selection and p are computed now (modules, functions); which hashed v1.0 modules and inputs
    change; what must be redone (golden, ADOPTED lines, #38's red-noise records, #37's a50 and list,
    #13's certificate, batch-1 regions and staging, tests); the PSF model to use (the CCF's, by
    off-axis angle and energy); where (3) belongs (likely post_search); the implementation split
    between the region tool and the search code; and the validation plan, written as a pre-registered
    rule: fake pulsars injected into real batch-1 event files at the target positions, evaluated only
    at the injected trial as a50 does (blinding rule 1), current p against D63's p, plus a null check
    against chi2_2. Price every step in billed core-h and files. The overseer's simulator is in
    ~/pulx-board/studies/pulxsim_27nov/ (read its README first). Reuse its EM fit (em, fit_weights)
    and its scenarios as test cases where useful. Never run it inside ~/pulx-board: a changed file
    there stops every session's board sync. Post the report and wait. Update your checklist line,
    and end with the rule-12 report."
    (Sent 27 Nov 18:10 as instruction 13, amended for #15's answers, with the regfix fix first.)
  - `15.4`: done (stage 1, 18:40; D66).
  - `15.8`: done (checks reported).
  - `15.9`: done (D87, D89 done; d63 ab43a17; d63gal4 at Alistair's terminal).
  - `15.10`: done (d63gal4 failed on packed tars).
  - `15.22`: instruction 43 (board content; status of the template check, D103 validation and gallery; the
    0693760401 FAIL to Alistair; ridge statistic). Its report: for overseer.
  - `15.21`: superseded by 42 and 43. Was: instruction 41 (d109 queued for the combined merge, D114; template check, D103 validation with the flag
    on, and one gallery on Alistair's yes; (iii) reported when it ends). Job reports while they run: hold. Each
    result: for overseer.
  - `15.20`: done (seq 40, d109 0ab9e0a). Was: instruction 40, replacing 39 (D113: only (iii) runs now; D109 wing test; if background, D109's adoption prepared and the golden prediction
    recorded, nothing run; d103val and d103gal held). Its report: for overseer.
    Job reports while they run: hold.
  - `15.19`: done (seq 38). Was: instruction 38 (D108: jobs at e274278; (i) k measured; (iii) priced; crowded rules for (ii);
    free-B terms in jitter_null and d63_validation). Its report: for overseer, who takes (d) to Alistair.
  - `15.18`: done (seq 37). Was: instruction 37 (D107; (ii) behind an off-by-default flag, measured on all product targets, with a
    drafted golden prediction; the (f) list). Its report: for overseer, who takes (d) and (f) to Alistair.
  - `15.17`: done (D107 sent in instruction 37). Was: trigger: 15.16's report. For overseer, who adds D107 (warn when a yes overrides a FAIL, or a no a
    PASS) to #15's next instruction, on d103.
  - `15.16`: instruction 36 (D103 rule and code on d103; per-target N_eff check; pre-registered validation;
    golden question; REVIEW_VERDICTS check and one params.conf update prepared; scope (b); corner fix (c);
    galv2c redraw held). Its report: for overseer, who takes the rule, the validation price and (b) to Alistair.
  - `15.15`: done (seq 35). Was: instruction 35 (S consumers and the injector's dependence on S; S_core at 10"/20" for 151;
    the two flare fields; three-part clipping; panel (c) fixes; review aid). Its report: for overseer, who
    judges whether S needs a fix before #37's a50 (37.3) and tells Alistair.
  - `15.14`: instruction 33 (D98 verdicts, D94 gallery v2 examples, SUPERSEDED note). Its report: for overseer,
    who shows Alistair the examples and the redraw price.
  - `15.12`: done (sent as instruction 33). Was: trigger: its report that d63 is queued. Then for overseer, who sends D98 (write Alistair's no for X8
    0110900201 and yes for X8 0943790101 into REVIEW_VERDICTS.txt; the recovery set is now 2 epochs) and D94
    (gallery plot v2), on a new
    branch from d63, rendering only: "(a) zoom: contours of the target's p (0.5, 0.1) at 1.5 keV and, for
    D63-selected targets, shaded dominance regions (where the target, each fitted neighbour, or the
    background has the largest p); (b) a panel with the vignetted exposure map the QA uses, with the
    aperture, background circles and masks, and D77's counts-weighted exposed fraction; (c) a radial
    profile, counts per arcsec^2 against radius, with the ELLBETA model scaled to the fitted counts, the
    background level split by D76 (particles, soft protons, sky) and neighbours marked; (d) source-aperture
    and scaled-background spectra, 0.2-12 keV, with g(E)^0.75 overlaid; (e) cumulative effective counts K
    against radius, with the chosen radius marked; (f) a numbers box: off-axis angle, pn mode and frame
    time, filter, span and live time, flare fraction, S/B in the aperture, K, each fitted source's counts
    and convergence, the background shares, and a pile-up indicator for bright sources if cheap. Nothing
    from any search. Text wrapped to the figure width. Show 3 examples first (a bright on-axis target, a
    D63-selected field, a Small Window epoch), then price the full redraw." Also: a SUPERSEDED.txt in
    stats/region_review_gallery/ pointing at region_review_gallery_d63/.
  - `15.13`: instruction 32 (gal5 and X8's fits, the 1.5" shift test, X8 sections, D96 queue, item 9 retry).
    Its job report: for overseer, who checks X8's fitted S and the shift spread. Its report that d63 is queued
    triggers merge.2 and 15.12.
  - `15.11`: instruction 31 (D91, D92, D93 and the checks, through queuing d63). Its reports while restores
    or jobs run: hold. Its job report (D88 verdicts, the X8 epochs' fits, D92's knock-ons): for overseer.
    Its report that d63 is queued triggers merge.2.
  - `15.7`: its reports while rerun2 (12481596) and the gallery (12481911) run: hold. The results: for
    overseer, who checks the 15 pairs against the pre-registered rule (with D82's M82 pairing), sends
    merge.2 if it passed, and answers #15's 0763120401 question in the same instruction: if its null
    passes on the vetoed masks, nothing more; if it fails again, a login-node check of minutes (the
    correlation between realisations at the same frequency, and a KS per realisation: are the 20 p-values
    uniform?), not the red-noise record.
  - `15.6`: its reports while the vetoed gallery redraw (d63gal3) runs: hold. The redraw's result (verdict
    changes from the vetoes): for overseer, who puts the gallery to Alistair. The M82 pairing (Needs
    Alistair 1) and the validation rerun's result: for overseer.
  - `15.5`: done (28 Nov). Its report on X-2's position: hold, unless the offset from today's src
    is over 1" and it asks something new, then for overseer. While the validation job runs: hold.
    The validation result: for overseer.
- **merge** (combined merge):
  - `merge.3`: instruction 18 (restore on Alistair's yes, redo the trial merge on d63 cbbea48, suite, then the
    golden commands at his terminal). Its golden result: for overseer (ADOPTED lines go to Alistair).
  - `merge.2`: when #15 reports d63 queued (D86 adopted D63 despite the failed validation), send: "D65/D66: one trial merge
    of main + d63 + cert13, then one golden. The golden accepts survey_pipeline.py,
    octave_thresholds.py and the new gated input stats/thresholds_15.106/rf_direct_136ks.json (D67).
    cert13's automatic 'manifest:' field can't be changed (#13), so go by this list. Show Alistair the
    exact sbatch commands first; ADOPTED lines go to him after it passes. The golden also accepts every hashed
    module and gated input that #15's d63 queue entry lists. Report the trial-merge commit as soon as it
    exists, so #37's records rebuild can run alongside the golden (37.3). d63 changes 3 orbit-golden
    modules (radial_weighting, run_template_pipeline, pipeline_config), so run the orbit golden on the merged
    tree as well." Otherwise: for overseer.
- **25**:
  - `25.1`: hold idle reports while p14a-calib is queued.
  - `25.2`: trigger: a merge report says p14a-calib is on main. Send: "p14a-calib is on main.
    Check the merged-tree suite result in the merge record, set your checklist line to settled,
    post a done report and stop."
- **27**:
  - `27.3`: when #24's open-band D2 calibration reports (instruction 8): send #27 one instruction to fill 14.2's table and
    write the sealed set into 1.4 (53 targets, or #52's measured set if Alistair has narrowed it, D161).
  - `27.2`: instruction 8 (D134, REV. 7). Its report: if docs only, queued, and nothing new under NEEDS YOU, hold;
    otherwise for overseer.
  - `27.1`: paused, window closed. When C1-C4 report, or #19 freezes N: for overseer, who asks Alistair to
    `pulx reopen 27`. Also open for it: (k) tests h=1 only, which leaves a gap for Z3 harmonics.
- **37**:
  - `37.1`: while the golden jobs run, hold.
  - `37.2`: done (golden PASS; D41). Hold until 37.3's triggers are met.
  - `37.3`: trigger: a merge report says D63 and cert13 are on main (D79), AND #15 reports Alistair's review
    answers staged into params.conf (D96, D99: a50 checks params.conf's hash), AND D103 and Alistair's choice on
    (b) are in (15.16), AND #53's refine is merged (D124). 15.15 is closed: a95 inherits only part of S's error (~10% in the worst measured field). Then for overseer, who sends
    #37 the records rebuild from that main (`ZSQW_A50_RED_DIR=red_records_<sha> sbatch --cpus-per-task=8
    --mem=48000M --time=01:00:00 slurm/submit_rednoise_records.sh`, about 2.5 core-h, on Alistair's yes),
    then a50 and the list as in D12. Send: "D12: rerun a50 --all --thresholds applied and survey_pipeline --list
    on main, using #38's rebuilt records (folder in #38's report). Apply the near-cut rule (48
    injections within ±20% of 0.25); price it first, and ask if it is above 50 core-h billed.
    Report the list changes before rewriting the live list file."
- **New items (D120)**: 23, 24, 27, 38, 48, 49, 50, 51, 52. Each first report (plan and price): for overseer,
  who takes prices and choices to Alistair. Job asks go under Waiting at your terminals. Nothing on real data
  runs before the v1.0 tag; #38's nulls wait for the combined merge (D114).
- **37** (pricing):
  - `37.5`: instruction 4 (D122: restructured full-run job on a branch; a synthetic pilot at ~136/80/30 ks on
    Alistair's yes; revised v1 total). Its report: for overseer.
  - `37.4`: done (seq 3). Was: instruction 3 (price the whole v1.0 survey from measured times and the cost guard). Its report:
    for overseer, who tells Alistair. 37.3 is unchanged.
- **38**:
  - `38.2`: sent 18:05 (rednoise is on main, 1399fad).
  - `38.3`: while the rebuild job runs, hold. That report is one of 37.3's triggers.
  - `38.4`: hold until a merge report says D63's weights are on main (the records and nulls depend
    on the weights); then for overseer, who sends the rebuild for D63 together with this text: "D35:
    Alistair approves validating spans below 17 ks. Take it as a new item, and add a checklist line
    if none exists. Report first, then run. 1. From the record (D1, the floor configuration, and
    the random-field model's validated range of 17–136 ks), say what it needs: which spans (15 and
    10 ks nulls were planned), which arms (coherent Z1/Z3, and whether the orbit arm's M1
    thresholds are validated below 16 ks), and how the thresholds would be fitted and checked.
    2. Price the nulls in billed core-h and files, from measured times. 3. If the price is at most
    150 core-h billed, prepare the job and ask Alistair for his yes in your terminal (D59); otherwise
    post needs-you with the price. The new thresholds
    are not adopted into v1.0. They come in as a separately registered stage after the tag. Update
    your checklist line, and end with the rule-12 report."
  - A failed rebuild, or a cost above 10 core-h: for overseer.
- **41**:
  - `41.1`: hold idle reports while quota41b is queued.
  - `41.2`: done (D21, 18:05). #41 is settled once its addendum 26cca25 merges; hold its reports.
- **42**:
  - `42.8`: instruction 18 (D106 docs: methods paragraph, tuning_reference.md:69, CLAUDE.md on Alistair's yes;
    D105 in the methods text). Its report: if only the CLAUDE.md yes is open, list it under Waiting at your
    terminals and hold. Otherwise for overseer.
  - `42.7`: done (sent as instruction 18). Was: trigger: 42.6's report with no new NEEDS YOU. Send D106: "Fix CLAUDE.md's params.conf paragraph and
    docs/tuning_reference.md:69 to say timing_radius is empty (never set), citing §7.11 for the 400 px
    measurement. The CLAUDE.md edit needs Alistair's yes in this terminal (rule 15c). Docs only, then go on
    with 42.1's list."
  - `42.6`: instruction 17 (queue flow42 at fdfd553 after a check of evidence_03's 21.7-33.7; then the methods
    text for D63-D97 on methods42, D103 and (b) marked pending). Its report: for overseer; then 42.1's list.
  - `42.5`: done. Was: instruction 16 (scrub real-data search values from docs/flow42: 03 EX/BB/TT/key fact 2/WARN,
    06t W2). Its report: check the new docs/flow42 files hold none, then hold. The interactive page
    (PULX Pipeline Atlas, D102, published 2 Dec) already has them scrubbed; republish it only if #42 changes
    other wording.
  - `42.4`: instruction 14 (D102 evidence file, posted with board.sh doc 42). Its report: for overseer, who
    builds the interactive page from docs/flow42/.
  - `42.3`: instruction 12 (D101, flow charts). Its report with the rendered charts: for overseer, who shows
    Alistair. After the combined merge is on main: the methods text for D63-D97 (overseer sends).
  - `42.1`: when it reports a subsection committed and the queue entry updated, with no new NEEDS YOU,
    send the next one from this list, in order: "Weighted search statistic", "The blind survey",
    "Sensitivity", "Validation". Say: "Go ahead with <subsection>, on methods42, docs only. Commit,
    update the queue entry, update your checklist line, post your report and wait."
  - When "Validation" is written: for overseer.
  - `42.2`: trigger: a merge report says a95cut is on main. Send: "a95cut is on main. Fill in the
    survey-list cut in 'The blind survey' (a95 < 0.25), commit, update the queue entry and report."
- **44**:
  - `44.19`: instruction 32 (D165: sensitivity in physical terms and v2 orbit levers; synthetic, private folders). Its
    reports: for overseer, who takes Part A to Alistair. Each sbatch is Alistair's yes; over 30 core-h back to the overseer.
  - `44.18`: while 12498186 (stage 1) and 12498206 (stage 2) run, hold. The fitted thresholds and the paired
    comparison against the stored ones: for overseer (they trigger merge.7; adoption of thresholds_orbit.json is
    Alistair's yes).
  - `44.1`: its D29 report (scores, analytic check, proposed simulation): for overseer.
  - `44.2`: while the K_eff check or the golden check runs, hold.
  - `44.3`: when it reports (d) queued with the golden check passed, hold. The ADOPTED line goes
    to Alistair, and 13.2 waits for it to merge.
  - `44.5`: sent 27 Nov 16:20. Its reports while the pilot or full run go: hold. Results: for overseer
    (who checks whether D63's weights could change the conclusion).
    Text sent: "D39: Alistair approves your
    confirming simulation for (d), on main's merged code. Write the decision rule of §15.230 (11)
    into the record before any draw, and commit it. Run the pilot (about 3 core-h, 8 draws across both
    octaves, both span bins and both amplitudes) and reprice from it. Each sbatch needs Alistair's
    yes in your terminal (D59). If the full run is within 110 core-h billed, ask him for it there;
    otherwise post needs-you with the price. Report the result
    against the rule. Update your checklist line, and end with the rule-12 report." If B's futility
    check (44.4) is still running, send this after it reports.
  - `44.6`: its report that longpext is queued: hold.
  - `44.7`: done. Alistair chose (ii) (D83).
  - `44.8`: done (fresh test passed with K; fig 180).
  - `44.17`: instruction 29 (price the re-measure options (a)-(c); check #47's number against the β study). Its
    report: for overseer, who takes the options to Alistair.
  - `44.16`: Alistair approved the 17-32 ks orbit-threshold re-measure in its terminal (D116, 70 core-h). Its
    report with the job: hold while it runs; the new thresholds: for overseer (into the combined merge, D114).
  - `44.15`: superseded by D116. Was: instruction 28 (size the 17-32 ks orbit-threshold effect with a paired null check, priced; lattice47
    held for the combined merge, D114). Its report: for overseer, who takes the size to Alistair.
  - `44.14`: done (seq 27: lattice47 d02d65c queued, orbit golden prediction recorded). Was: instruction 27 (D111: lattice47 from main, fix + test, collapsed fraction re-measured, orbit golden
    prediction recorded, queued; then the 20/30 ks map reruns priced; figure script --help fixed). Its report:
    for overseer.
  - `44.13`: done (seq 26: every check passed). Was: instruction 25 (D100: cap 82, reruns on the 16 ks bank). While jobs run: hold. Each scored result:
    for overseer.
  - `44.12`: instruction 24 (D99: private banks for every study run, then the job list). While jobs run: hold.
    Each scored result: for overseer.
  - `44.11`: instruction 23 (replaces 22; adds D97: private 10 ks bank, cap 75). While jobs run: hold. Each
    scored result: for overseer.
  - `44.10`: instruction 22 (D95: fresh 180-draw ends test; checks sized at 120; the job order). While jobs run:
    hold. Each scored result: for overseer.
  - `44.9`: D85 sent (instruction 20); #44's 11:45 report crossed it (K-plan asks superseded). Its
    diagnosis report and its pricing: for overseer, who decides then whether the committed short-period
    set (a68f6a7, 360 draws, about 13 core-h) is reused as a fresh test of the new model. While its jobs
    run: hold. Each scored result: for overseer, who checks it against the committed rule.
  - `44.4`: done (B NO-GO). Text kept for the record: "D36: B's futility check on batch 1. First write this
    rule into §15.225 and commit it, before looking at any B result: if, even with batch 2's 116
    draws falling as favourably as batch 1's 95% upper bound allows, the combined test couldn't
    reach a GO (McNemar p < 0.05 and at least 0.5 extra detections per 1,000 core-h, under both
    cuts), B closes as NO-GO without batch 2. Then score B's arm on batch 1's 164 records (login
    node, no new runs), apply the rule, and report the counts and the verdict. Keep wt_longpext
    frozen. Update your checklist line, and end with the rule-12 report."
  - Anything else: for overseer. wt_longpext's code stays frozen at 1cbad1c until batch 2 is
    decided.
