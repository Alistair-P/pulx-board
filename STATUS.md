# PULX status

Updated: 2 Dec 2026 17:15, by the overseer

## Overnight (1 Dec 22:35 to 2 Dec 09:50)
- **merge:** the trial merge 8861261 (main + d63 + cert13) passed the suite, 905/0/5. But d63's tests rewrote two
  tracked staging files in wt_trial. #15 found the same leak and fixed it at cbbea48, after 8861261 was built.
  So the trial merge is redone on d63 cbbea48 (merge instruction 18), with a restore of the two files on your
  yes first. The golden (4 jobs, ~17.5 core-h) then runs on the new commit. The orbit golden reads only the
  frozen banks in stats/orbit_nulls/banks/, untouched since 22 Oct.
- **#15:** your X8 answers are in the review file (recovery set now 2 epochs). Gallery v2 is built on galv2,
  with 3 examples to look at (below). 26 review lines are still blank.
- **#44:** D99 done: every study run uses only stats/detmap46/, with a write guard, and dry runs of all 5 job
  types are clean. Found on the way: the pipeline's orbit search uses the frozen 16 ks bank at every span, so
  no 10 ks bank is needed, and the 100 ks model and 100/75/50/30 ks nulls (about 8 core-h) used the wrong
  banks and are superseded. The total is now about 78 core-h (72-82), over the 75 cap.
- Running now: nothing.

## Waiting at your terminals (cluster policy: your yes, in that window, to the exact command)
- **merge** (merge window): the ADOPTED lines for the combined golden on trial c6fd425, which PASSED (report seq 18;
  live hashes octave_thresholds.py 9ae62854..., survey_pipeline.py 8e0ed7ec...). No job, 0 core-h. Then main is
  fast-forwarded to c6fd425 with the 15.229 / 15.234 records.
- **#42** (window 42), once you've looked at the renders (flowcharts/rendered/ in wt_flow42): delete the
  rendering tool, `rm -rf /cosma5/data/durham/dc-paga3/tmp/claude-22935/-cosma5-data-durham-dc-paga3-ODFs-z-sq-weighting/615b52a3-9593-49aa-b8ac-0cf0ce15b56f/scratchpad/mmdc`
  (5,692 files, 195 MB), and the old flowcharts/png/ renders. Recommended yes.
- **#44** (window 44): the 75 and 50 ks models (~7-8 core-h each). The 100 ks model is done.
- #44's preview for your talk: /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_detmap46/stats/detmap46/preview_130ks_2dec.png
  and preview_130ks_2dec_lam50.png.

## Needs Alistair
- **#15's S check** (seq 34; Alistair 17:51: look into it properly). In flare-dominated fields (0401360301,
  0200670401) the classifier's S, which p uses, is about 1.7x what the data support. Weights: significance
  unbiased, about 1% of N_eff lost. The open risk is a95 and the upper limits, if the injector scales with S.
  Instruction 35 (15.15) asks where S goes, a core-radius S for all 151, the cause in the two fields, the
  three-part clipping, panel (c) fixes on galv2, and a review aid for REVIEW_VERDICTS.txt.
- **Aperture shape and masks** (Alistair, 13:56 and 18:21). On REVIEW targets with a 20" aperture and a masked
  neighbour (0152020101, neighbour ~31", NGC 253's nucleus; 0742490101, NGC 1313 X-1 at ~53"), p = 0.5 sits at the
  aperture edge. King-model estimate: the 20" circle keeps 0.93-0.95 of the ideal N_eff, a 60" circle with the mask
  0.97-0.99, a joint fit 0.999; so a95 is ~3% worse, as D63's own bright-field -3.4%. Overseer: widening D63's 30"
  selection is the principled fix, but it changes p after the golden, so v1.1 unless a target loses far more.
  Offered: a model-only check of N_eff lost to the aperture and the masks for every target (well under 1 core-h),
  for #15 after 15.15 (as 15.16), with the panel's "timing radius 20\"" label fixed (timing_radius is empty).
  Waiting for his yes.
- **The stacked arm's coherent follow-up** (#42, 2 Dec 13:53): the recorded intent (§15.69) is report-only, since
  judging a coherent refold against the stacked threshold "compares the wrong statistic with the wrong number".
  Count it in verdict() or keep it as information? Overseer: keep it report-only for v1.0 (counting it adds
  trials outside the budget, and a true Z1 crossing should be the coherent arm's own); #27 can give it a role
  as supporting evidence. Not blocking the tag.
- **HENDRICS's timing_radius** (#42): §7.11 measured 400 px (20") as better for the unweighted search, but it has
  been empty since it was introduced; nobody ever set it. HENDRICS is production, outside the tag's freeze.
  Overseer: correct CLAUDE.md and tuning_reference.md:69 to say it is empty now; decide the setting separately,
  before any rerun of stage 4. Not blocking the tag.
0. **#42's flow charts** (2 Dec 12:27): 8 Mermaid charts in flowcharts/, renders in #42's scratchpad (to be
   copied into the repo). Your yes in #42's terminal for the CLAUDE.md fixes (QA/a95 order, the floor-model
   file name) and for deleting the rendering tool (5,690 files) once you've looked. Open question: should
   the review-file check warn when your "yes" overrides a tool FAIL? Overseer: yes, a warning, in a small
   follow-up after the merge. The "ULX Pipeline Tuning Reference" page (2 Oct) still has the old charts.
1. **The gallery v2 is drawn** (#15, 2 Dec 12:25): 151 PNGs, 0 failed (12491906, ~0.37 core-h), linked in
   stats/region_review_gallery_d63/v2/. Look through it, fill in REVIEW_VERDICTS.txt (26 blank), and tell #15
   whether to queue galv2.
2. **Your review file**, stats/region_review_gallery_d63/REVIEW_VERDICTS.txt: 26 lines blank. Needed before
   #37's records rebuild, a50 and the list (D96, D99), so it is now on the path to the tag. Best done on the
   v2 plots.

## For overseer
- Seen by the overseer 17:15 (Alistair asked in chat): dispatcher 15:47 wake failed. fire_trigger was refused, and its retry was
  denied by the permission classifier; the 07:47 wake worked. Watch the next wake.
- ALERT (dispatcher 15:50): new terminal ask, merge's ADOPTED lines for the passed combined golden (c6fd425), listed
  under "Waiting at your terminals".
- merge: report seq 18 (15:14), plan merge.3: for overseer (golden result; ADOPTED lines go to Alistair). Combined
  golden on c6fd425 PASSED as pre-registered: 4 jobs rc 0, 17.7 core-h billed (predicted ~17.5, cap 34.5). Coherent
  19/19 bit-identical to s46m; orbit 4/4 identical, recovery PASS; window slot real_0791010101 identical to w46d_r1/r2
  (D66 max rule changed nothing there). wt_trial clean; suite 905/0/5. After his yes: ADOPTED lines, ff main, queue
  entries d63/cert13 done; inform #13, #15, #37. No plan step triggered yet (37.3 needs D63+cert13 on main).
- 15: report seq 34 (14:11), answers overseer instruction 34 (no plan step): for overseer. Panel (c) target
  0401360301 NGC 6946 X-1: the classifier's S (used by p) is ~1.7x what the data support in flare-dominated fields
  (also 0200670401). Panel defects: NGC 1313 X-1 tags took p/S from X-2 products; 7 D63 fields omit fitted
  neighbours. Three-part QA background clips sky to 0 in 92/151. File stats/region_review_gallery_d63/
  panelc_check_20261202.tsv. NEEDS YOU (Alistair): panel fixes + redraw of ~20 targets? New item for classifier-S vs
  QA-net disagreement and the clipping?
- 42: report seq 16 (14:15), plan 42.5: for overseer instead of hold. Scrub done (flow42 fdfd553), but the board's
  docs/flow42/evidence_03_gates.json (lines 10 and 149) still says Z2_BAND_MIN = 25 "sits inside the measured
  21.7-33.7 gap": possibly real-data Z^2_band values; please check. Other remaining numbers look like tests, models
  or injections. NEEDS YOU unchanged (deletions at window 42; stacked follow-up and timing_radius).
- ALERT (dispatcher 07:50): #44 quote overrun (seq 24): budget ~78 (72-82) vs cap 75 (D97). Also the 100 ks model
  (12486600) and the 100/75/50/30 ks nulls are superseded (the pipeline uses the frozen 16 ks bank at every span).
- ALERT (dispatcher 07:50): new terminal asks: #15 galv2 redraw (~0.4-0.8), merge's 4 golden jobs (~17.5) plus a
  restore of 2 tracked files in wt_trial. Listed under "Waiting at your terminals".
- merge: report seq 17 (22:36), instruction 17 answered: merged-tree suite on 8861261 ALL PASS (905/0/5). Exact
  commands for golden (syn, real, window) + orbit golden posted, ~17.5 core-h. Orbit golden reads only the frozen
  banks in stats/orbit_nulls/banks/ (sha-checked), rebuilds/writes no bank. FINDING: d63's tests (test_d63,
  test_intake15 via new_obs_regions.py) rewrote wt_trial's tracked data/params_new_obs_verdict.tsv and
  data/params_new_targets.conf (327 lines deleted); not restored, OK asked of Alistair. #15 fixed the leak in
  d63 (seq 33, HEAD cbbea48) and says 8861261 needs it: trial merge/golden base to decide. 37.3 not triggered.
- 15: report seq 33 (22:44), plan 15.14: for overseer (show Alistair the examples and the redraw price). D98 written
  (recovery set NGC 2403 ULX 0164560901 + X8 0943790101); test leak fixed, d63 queue entry now cbbea48. Gallery v2 on
  branch galv2 (a240532), 3 examples in stats/region_review_gallery_d63/v2_examples/. SUPERSEDED.txt written.
  NEEDS YOU (Alistair): galv2 sbatch yes; REVIEW_VERDICTS.txt 26 lines still blank.
- 44: report seq 24 (23:06), plan 44.12: for overseer. D99 done: all study runs use only stats/detmap46/, dry runs of
  all 5 job types write nothing under stats/ outside it (first guard missed symlinks, fixed); 628e64a, 15.236 (7)(r).
  Valid: 130 ks model and nulls. Stage B lambdas from the superseded model kept unchanged. Budget over cap; trims for
  Alistair: fresh ends 120 draws (-1.9), skip refinement report (-2.9). Next: bank build (~0.03), Stage B noisy (~3.3).
- ALERT (dispatcher 21:50): the overseer didn't wake. wake/fired's last fire is 19:47Z, overseer heartbeat 18:03Z.
- ALERT (dispatcher 21:50): new terminal ask, merge's combined golden (+ orbit golden) on trial 8861261, under "Waiting at your terminals".
- merge: report seq 16 (19:57), merge.2 step 1 of 3: trial merge 8861261 on trial-cd in wt_trial (main 07f8d27 + d63 bf8578b +
  cert13 325eb1b); conflicts run_all_tests.sh (union) and summary.txt (15.234 ordered) only. Suite on merged tree running.
  Golden NOT submitted (waits for Alistair's yes), so 37.3 not yet triggered (needs golden submitted); overseer may still want
  #37's rebuild from 8861261. Slip: a stray `sbatch --test-only` with no script was started and stopped; submitted nothing.
- ALERT (dispatcher 19:50): #44 INCIDENT (seq 23): the study overwrote 3 banks in the shared stats/ cache without
  approval (orbit_bank_He_0.425Hz_14ks, _12ks, _15ks; old contents not kept). _16ks and stats/orbit_nulls/banks/
  untouched; every read checks T, f, m and fingerprint, so no wrong bank used. Fixed: study banks now in
  stats/detmap46/banks/ (pfmodel46.py --build-banks; slurm/submit_bank46.sh, ~0.03 core-h). New terminal asks:
  refinement report (~2.9) and Stage B noisy (~3.3), listed under "Waiting at your terminals". 19.1 of 75 used, priced ~63.
- 15: report seq 32 (18:52), plan 15.13: d63 QUEUED at bf8578b (D96); suite 878/0/3. merge.2 sent (merge instruction 16).
  15.12 now triggered: for overseer (D98, D94). X8 0110900201 FAIL (S 491) with 1.5" shift FLAG (-76/+94%, >30%, for
  Alistair per instruction 32 item 2); 0943790101 REVIEW (S 7955, shifts within +-23%). Neither in params.conf. Item 9
  dropped (both catalogue routes failed). D88 epochs need a qa_obs record and an a50 each, after the merge. a50 red-record
  inputs changed -> #37 rebuild after the merge. NEEDS YOU (Alistair): REVIEW_VERDICTS.txt, 28 blank lines.
- ALERT (dispatcher 17:50): new terminal ask, #15's d63gal5 job (cap 1 core-h), listed under "Waiting at your terminals".
- 15: report seq 31 (16:48), plan 15.11: for overseer. d88prep 12485070 done (~0.08 core-h); D92 code, D91, D93
  (REVIEW_VERDICTS.txt, 27 blank for Alistair), items 7-8 done. D88 survey_list still PENDING (0401360301 needs a
  qa_obs record; 0200670401 no row in this tree's summary copy; both need an a50). Item 7: of the 14 D63-selected only
  0670950101 staged; 7 REVIEW wait for Alistair's REVIEW_VERDICTS; staged files reach params.conf only by hand
  (15.235 iii). Item 9 not done (HEASARC xmmssc returns no rows). NEEDS YOU: d63gal5 yes; REVIEW_VERDICTS.
- 44: report seq 21 (16:35), plan 44.9: for overseer (scored result). 130 ks model 12484577 done (8.11 core-h). 480 A2 +
  fresh draws PASS the committed rule; 60 ends draws FAIL on Z1's interval only (+0.057, 95% to 0.153 > 0.15). D85+D90
  used 10.8 core-h, total priced ~55 (48-66). Proposed for Alistair's yes (no exact commands): 100 ks model (~7-8),
  nulls 75/50/30 ks (~0.6), 10 ks bank then 20 ks nulls (unpriced). D90 item 5 needs a small null job, design to follow.
- ALERT (dispatcher 15:50): new terminal ask, #15's d63gal4 job (cap 1 core-h), listed under "Waiting at your terminals".
- 15: report seq 30 (15:13), plan 15.9: for overseer. D87 and D89 done (post_search fixes + 2 tests, suites pass); D88
  checked (products current, no re-prep), staging waits for the QA verdicts of the d63gal4 job at Alistair's terminal.
  joint_nbrs is written by new_obs_regions.py --stage (line 404) from the pre-D63 store: staging must be re-run on d63
  code from stats/new_obs_regions_d63c after the merge for the 14 selected targets. Waits for KNOWN_PAIRS answer and
  the queue go-ahead; 15.9's (a)-(d) still to add.
- 44: report seq 20 (15:01), plan 44.9: for overseer. Ends job 12483569 done (1.94 core-h, 60/60); step 2 so far 2.72
  core-h. Only the 130 ks model job remains, at Alistair's terminal. No scored result yet.
- ALERT (dispatcher 13:50): overseer wake failed. fire_trigger with text was refused (as in earlier runs), and the
  retry without text was denied by the permission classifier. The overseer was not woken for #15 seq 29 and #44 seq 20.
- 15: checks report (seq 29, 12:55), plan 15.8: for overseer. Items 5-7 reported (COSMA wording "leakage into the target
  falls in every neighbour field"; no a95/leak shift within its noise; one selected target with a >=1x neighbour within
  25", tag 0504780101). NEEDS YOU (Alistair): X-2's position and whether to add NGC 4631 X8/X-2 to KNOWN_PAIRS (CSC finds
  no second bright source within 30" of X8); and whether to fix two post_search.py defects (target picked by ObsID only;
  `converged` ignored) on d63 before the merge. d63 not queued yet.
- 44: D85 step 2 pricing (seq 20, 13:10), plan 44.9: for overseer. Model partly built (refine-from-noisy-winner still to
  build). Total priced ~33-38 core-h, OVER the 30 in instruction 20: Alistair to approve ~38 or cut scope (e.g. 5 orbits
  per period at 100 ks). Nulls (~2 core-h) and ends draws (~2.2 core-h) ready now, each needing his yes (no exact command
  given, so not listed under terminals). No job submitted.
- #15's 0763120401 question: its null now passes (KS p 0.0129) on the vetoed section, so nothing more (plan
  15.7). Tell #15 in the instruction that carries Alistair's D63 decision.
- D86: Alistair adopted D63 despite the failed validation (overseer recommended (B)). The second look
  (max-effort agent) was still running at the decision; pass on anything material it finds.
- merge (30 Nov 19:30) noted other worktrees with main checked out may have stale indexes. Unchecked.
- D73 suspended: the cluster policy file forbids heavy login-node computation. Only the admins can
  change it.

## Items

| ID | Item | Folder of its conversation | Effort | State | Doing | Last report |
|---|---|---|---|---|---|---|
| merge | merge session | root tree | high | needs-you | golden on c6fd425 PASSED (17.7 core-h); ADOPTED lines at Alistair's terminal | 2 Dec 15:14 |
| 11 | #18 (multi-target), was #11 | wt_mt | medium | idle | RA_OBJ barycentring for X-2 bare accepted by Alistair (15.235 (11)); targets18 on main; tag runs wait for D63 | 30 Nov 14:56 |
| 13 | certificate | wt_cert13 | high | done | max rule coded (6849f7c), union 2 -> 2, suite 827/0/5; cert13 re-queued at 325eb1b; waits for combined golden (D65) | 28 Nov 16:36 |
| 15 | survey intake | wt_intake15 | medium | told | instruction 35: the S investigation (15.15), panel (c) fixes, review aid | 2 Dec 18:05 |
| 25 | artefact battery rev3 | root tree | medium | settled | p14a-calib on main (15285f7) | 26 Nov 21:50 |
| 27 | detection policy draft | wt_policy27 | high | paused | window closed (30 Nov); reopen (pulx reopen 27) when C1-C4 report, for REV. 4 and signing | 26 Nov 17:30 |
| 37 | a95 cut | root tree | high | waiting | D41 acknowledged; a95cut READY at 6b015e2; waits for 37.3 triggers | 27 Nov 09:05 |
| 38 | red noise | wt_rednoise | high | settled | 88 records at 1399fad (stale on main); rebuild after the combined merge by #37 (D79); can be closed until 38.4 | 30 Nov 16:46 |
| 41 | quota and packing | root tree | medium | paused | settled; window closed (30 Nov); reopen if the file quota needs work | 27 Nov 19:44 |
| 42 | methods paper (#43, #45) | root tree | medium | needs-you | scrub done (flow42 fdfd553, board docs/flow42 updated); deletions at Alistair's terminal; waits for combined merge | 2 Dec 14:15 |
| 44 | long-period part (#44, #46) | wt_longpext | medium | needs-you | 100 ks model done; 130 ks preview rendered; 75 and 50 ks models at Alistair's terminal | 2 Dec 12:41 |
| 47 | β study | - | high | not started | no conversation found | - |

## Plans
The dispatcher may send only these steps, when their conditions are clearly met. Anything else
goes to "For overseer". A step that starts with "trigger:" is set off by another item's report.

- **merge**:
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
  - `15.15`: instruction 35 (S consumers and the injector's dependence on S; S_core at 10"/20" for 151;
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
  - `27.1`: paused, window closed. When C1-C4 report, or #19 freezes N: for overseer, who asks Alistair to
    `pulx reopen 27`. Also open for it: (k) tests h=1 only, which leaves a gap for Z3 harmonics.
- **37**:
  - `37.1`: while the golden jobs run, hold.
  - `37.2`: done (golden PASS; D41). Hold until 37.3's triggers are met.
  - `37.3`: trigger: a merge report says D63 and cert13 are on main (D79), AND #15 reports Alistair's review
    answers staged into params.conf (D96, D99: a50 checks params.conf's hash), AND the overseer has closed 15.15
    (whether a95 inherits S's error). Then for overseer, who sends
    #37 the records rebuild from that main (`ZSQW_A50_RED_DIR=red_records_<sha> sbatch --cpus-per-task=8
    --mem=48000M --time=01:00:00 slurm/submit_rednoise_records.sh`, about 2.5 core-h, on Alistair's yes),
    then a50 and the list as in D12. Send: "D12: rerun a50 --all --thresholds applied and survey_pipeline --list
    on main, using #38's rebuilt records (folder in #38's report). Apply the near-cut rule (48
    injections within ±20% of 0.25); price it first, and ask if it is above 50 core-h billed.
    Report the list changes before rewriting the live list file."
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
  - `42.5`: instruction 16 (scrub real-data search values from docs/flow42: 03 EX/BB/TT/key fact 2/WARN,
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
  - `44.13`: instruction 25 (D100: cap 82, reruns on the 16 ks bank). While jobs run: hold. Each scored result:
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
