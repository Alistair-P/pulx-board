# PULX status

Updated: 3 Dec 2026 07:50, by the dispatcher

## Today (2 Dec)
- **merge:** done. main is f1eaa0f (d63 + cert13), golden passed as pre-registered, ADOPTED lines written, suite
  905/0/5. Not done: the certificate stamp; every a50 red record is stale (#37 rebuilds later, 37.3). The root
  tree is parked at 07f8d27 because it holds an uncommitted change to signal_summary.csv that isn't the merge's.
- **#15 (seq 35):** the classifier's S is high where the background is large and the background circles sit
  further off-axis than the source: BACKSCAL scales by area only, ignoring the sky's vignetting. NGC 6946 X-1:
  B ~10% low, 79% background in a 100" aperture, so S 1.8x high. But a95 is only ~10% optimistic there
  (the injector pulses a fraction of sum-p photons; a95_true/a95_rep = sum p^2 / sum pq, between 1 and k).
  The QA three-part clipping: the corner rate is taken over the whole exposure, so the flare is counted twice.
  Panel (c) fixed on galv2 (533d014). Now on instruction 36: D103, the verdict staging, scoping (b), the corner fix.
- **#42:** both deletions done. Instruction 17: queue flow42, then the methods text for D63-D97.
- **#44:** the 75 ks model is done (5.4 core-h; ~39 of 82 used). The 75 ks noisy check, the 30 and 20 ks models,
  ends2 and the refinement report each wait for your yes in window 44.

## Waiting at your terminals (cluster policy: your yes, in that window, to the exact command)
- **#15** (window 15), new: `sbatch slurm/submit_d103val.sh` from /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_d103
  now at e274278 (was 8999b72; #15 seq 37: D104 is off by default so output is the same; say if you want 8999b72 exactly) (D103 validation; 2 CPUs, 12000M, 3 h cap = 6 core-h; expected 35-100 min, 1.2-3.3 core-h). Pre-registered
  in logs/d103/validation_set_d103.py. Not yet approved on the board (15.16: overseer takes the price to Alistair).
- **#15** (window 15), new: `sbatch slurm/submit_d103gal.sh` from the same tree (D103 gallery; 1 CPU, 6000M, 3 h cap =
  3 core-h; expected 65-95 min, 1.1-1.6 core-h). Not yet approved on the board.
- **#15** (window 15), both run from wt_d103 at 8999b72. Recommended yes to both:
  - D103's validation, pre-registered (6 D103 fields + 3 controls): `sbatch slurm/submit_d103val.sh`,
    1.2-3.3 core-h (cap 6). Output stats/d103_validation/ only.
  - D103's gallery for the 37 affected targets: `sbatch slurm/submit_d103gal.sh`, 1.1-1.6 core-h (cap 3). New
    store and gallery (…_d103); the d63 ones and REVIEW_VERDICTS.txt are untouched.
- **#44** (window 44), new (seq 26, 3 Dec 00:41): the 30 ks noisy check (exact command not in the board report; it is in
  window 44). ~56.4 of the 82 core-h cap used. 75 ks check, 30/20 ks models, fresh ends test and refinement all done.
- **#42** (window 42), new: yes or no to the CLAUDE.md diff shown there (one bullet in the params.conf paragraph,
  on methods42; D106, rule 15c). No job, 0 core-h.
- #44's preview for your talk: /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_detmap46/stats/detmap46/preview_130ks_2dec.png
  and preview_130ks_2dec_lam50.png.
- Later, not yet: #15's galv2c redraw (0.7-1.7 core-h) is held until D103 and (b) are in, so it is drawn once.

## Needs Alistair
- **D103 is built** (#15 seq 36, d103 8999b72). The rule: a point-like neighbour (>= 0.1x) within 60", and a
  joint-fit N_eff gain of at least 0.01. 14 targets are newly selected and 12 staged (two are tool FAILs). NGC 1313 J031818.4
  (10 epochs): N_eff 0.87-0.92 -> 0.90-0.96. No golden rerun is needed: no certified module or golden input changes.
  Your review file checks clean (29 entries: 25 yes, 4 no; 0 problems).
  - (c) **params.conf update** for your hand merge: data/params_update_d103_20261202.conf on d103 (your verdicts,
    X8 per D92, 0405090101 without its noisy circle, 125 new sections incl. 8 D63 and 12 D103 joint fits).
  - (e) **NGC 253, 0152020101:** its neighbour (the nucleus) is extended (concentration 0.62 against 0.84-1.33
    for point sources), so the rule keeps its mask. Overseer: keep the mask; a point-source fit would be wrong.
  - (f) **The tool's own corner density** (feeds the count gate's estimate for undetected targets): should it
    follow the QA corner fix? #15 is listing which targets would change (instruction 37). Overseer: decide on that list.
- **(d) The S background fix** (D104). Three ways scoped on the 10 testable targets (classifier S / core S
  today 0.56-1.80): (i) sky part by vignetted exposure: depends on the unmeasured soft-proton vignetting
  (0.56/0.81/1.81 for NGC 6946 X-1 under flat/half/photon-like); (ii) fit S and a flat B together in the
  aperture: fitted S / core 0.94-1.03 on all 10; (iii) tighter circle matching: fixes only new regions.
  (i) and (ii) change p everywhere: a pre-registered golden prediction, the orbit golden, the template check,
  red records and a50 again. Overseer: (ii), behind a flag first. #15 is measuring it on every product target
  and drafting the golden prediction (instruction 37), so you can decide on v1 from numbers.
- **The root tree's signal_summary.csv** has an uncommitted change that isn't the merge's. Do you know whose it
  is? Commit or drop it, then the merge session parks the root tree at main.
- Answered 18:37: D105 (follow-up report-only), D106 (timing_radius docs), D107 (review-file warning).

## For overseer
- #15 seq 37 (3 Dec 00:43, 15.18): D107 in; (ii) measured (isolated 0.88-1.003 of core S; crowded fields B x1.3-2.7,
  S -20 to -52%, X8 0110900201 not converging); golden prediction drafted, not recorded; (f) no gate change. Alistair
  in terminal: "(ii) for now, but not committed; test all methods further". NEEDS YOU (a)-(f) restated; (a)/(b) now at
  e274278; asks OK to rerun the soft-proton script (~5 min login) and to price (iii)'s restage.
- #44 seq 26 (3 Dec 00:41, 44.13): 75 ks check PASS, fresh ends test (180 draws) PASS, refinement: no pipeline change;
  17.4 core-h (~56.4 of 82). Open: 30 ks check at Alistair's terminal; figures 181/182, README rows, re-queue.
- #42 seq 18 (3 Dec 00:11, 42.8): D105/D106 docs done on methods42 e8843f4; only the CLAUDE.md yes is open (listed
  under Waiting at your terminals, held).
- 38.4: its condition (D63's weights on main) is met, but the weights may change again (D103's staging,
  the S fix) and #38 is out of the window group. Hold until the weights are final; then ask Alistair to reopen #38.
- Everything else up to 3 Dec 00:15 has been dealt with by the overseer: #15 seq 36 (instruction 37: D107, (ii)
  behind a flag, (f) list), #42 seq 17 (instruction 18: D105, D106).

## Items

| ID | Item | Folder of its conversation | Effort | State | Doing | Last report |
|---|---|---|---|---|---|---|
| merge | merge session | root tree | high | done | main = f1eaa0f (d63 + cert13); next: flow42 when #42 queues it; root tree parked until signal_summary.csv is settled | 2 Dec 18:21 |
| 11 | #18 (multi-target), was #11 | wt_mt | medium | idle | RA_OBJ barycentring for X-2 bare accepted by Alistair (15.235 (11)); targets18 on main; tag runs wait for D63 | 30 Nov 14:56 |
| 13 | certificate | wt_cert13 | high | done | max rule coded (6849f7c), union 2 -> 2, suite 827/0/5; cert13 re-queued at 325eb1b; waits for combined golden (D65) | 28 Nov 16:36 |
| 15 | survey intake | wt_d103 | medium | needs-you | instruction 37 done on d103 e274278: D107, (ii) opt-in and measured, (f) no gate change; (a)-(f) with Alistair | 3 Dec 00:43 |
| 25 | artefact battery rev3 | root tree | medium | settled | p14a-calib on main (15285f7) | 26 Nov 21:50 |
| 27 | detection policy draft | wt_policy27 | high | paused | window closed (30 Nov); reopen (pulx reopen 27) when C1-C4 report, for REV. 4 and signing | 26 Nov 17:30 |
| 37 | a95 cut | root tree | high | waiting | D41 acknowledged; a95cut READY at 6b015e2; waits for 37.3 triggers | 27 Nov 09:05 |
| 38 | red noise | wt_rednoise | high | settled | 88 records at 1399fad (stale on main); rebuild after the combined merge by #37 (D79); can be closed until 38.4 | 30 Nov 16:46 |
| 41 | quota and packing | root tree | medium | paused | settled; window closed (30 Nov); reopen if the file quota needs work | 27 Nov 19:44 |
| 42 | methods paper (#43, #45) | root tree | medium | needs-you | instruction 18 done on methods42 e8843f4; CLAUDE.md diff at Alistair's terminal | 3 Dec 00:11 |
| 44 | long-period part (#44, #46) | wt_longpext | medium | needs-you | 5 jobs done, 75 ks check + fresh ends PASS (~56.4 of 82); 30 ks check at Alistair's terminal | 3 Dec 00:41 |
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
  - `15.18`: instruction 37 (D107; (ii) behind an off-by-default flag, measured on all product targets, with a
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
  - `27.1`: paused, window closed. When C1-C4 report, or #19 freezes N: for overseer, who asks Alistair to
    `pulx reopen 27`. Also open for it: (k) tests h=1 only, which leaves a gap for Z3 harmonics.
- **37**:
  - `37.1`: while the golden jobs run, hold.
  - `37.2`: done (golden PASS; D41). Hold until 37.3's triggers are met.
  - `37.3`: trigger: a merge report says D63 and cert13 are on main (D79), AND #15 reports Alistair's review
    answers staged into params.conf (D96, D99: a50 checks params.conf's hash), AND D103 and Alistair's choice on
    (b) are in (15.16). 15.15 is closed: a95 inherits only part of S's error (~10% in the worst measured field). Then for overseer, who sends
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
