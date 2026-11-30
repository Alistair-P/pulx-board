# PULX status

Updated: 30 Nov 2026 17:52, by the overseer

## Overnight (29 Nov 18:05 to 30 Nov 09:10)
- **#15:** D68 is applied: the set is 2 neighbour fields, 10 controls and 3 M82 X-2 epochs, with src at
  X-2's CSC position. The 16 production M82 sections are moved too (all skip = 1, so production is
  untouched). D69's free shift fit failed on real M82: it fits unresolved CSC sources near X-2 (one is
  1.79" away at 1.08x X-2's brightness), not pointing. A PSF normalisation bug (about 1%) was found and
  fixed. Suite 853/0/3.
- **Overseer (D70):** for M82, a fixed boresight correction from field sources replaces the free shift.
  The validation switches to additive injections, because the old truth (the joint fit's own p) would
  favour D63 by construction. #15's pilot ask is withdrawn until both are in. You can overrule this.
- **Waiting at your terminals:** #11's X-2 swap and #44's D39 pilot, as before.

## Waiting at your terminals (cluster policy: your yes, in that window, to the exact command)
- **#15** (window 15): the full D63 validation run, `sbatch --time=08:00:00 slurm/submit_d63val.sh full`, in
  the d63 tree. 2 CPUs, at most 16 core-h (2-6 h expected). The pilot passed (a95 change -0.0133 against
  -0.0144 predicted; null pass; 0.39 core-h).
- Running: #15's batch 2 prep array (12477361, about 17 core-h); Done today: #44's D39 main run (12476987, 71.1 core-h billed with pilot), the gallery (0.86 core-h), #11's X-2 swap, #44's pilot, #15's test
  folders deleted.

## Needs Alistair
1. **Keep (d) after D39?** (raised 30 Nov.) D39 is done: 224/224 draws, 71.1 core-h, no rerun needed. At
   m = 2.0, (d) DOES NOT PAY by the pre-registered rule: 61/64 with (d) against 57/64 without, 4 found only
   with it and 0 only without, exact two-sided McNemar p = 0.125, where passing needed at least 6 to 0. R0
   gives the same result. Report-only: at m = 1.5 it was 6 to 0 (p = 0.031); at m = 3.0 and in wander, no
   discordant pairs. (d) never lost a detection, apart from one R0 pair at m = 1.5. The test lacked power: the
   no-arm baseline at m = 2.0 was 0.89 against the model's ~0.36 (the orbit arm alone finds 56/64), and the
   cause isn't known. The rule's default is that (d) stays adopted. #44 and the overseer recommend keeping
   it, recording the strict result as "did not pay (underpowered)", and asking #44 to explain the high
   baseline (report only), since it bears on the orbit arm's modelled sensitivity.
2. **The D63 region gallery** (raised 30 Nov): stats/region_review_gallery_d63/, 94 PNGs with index.tsv.
   Batch 1 (51): PASS 38, REVIEW 8, FAIL 4, HELD 1. 5 verdicts changed, all Holmberg IX X-1 epochs (FAIL fov
   -> REVIEW, aperture under 90% exposed). #18's 43 tags: PASS 20, REVIEW 17, FAIL 6 (all detect). 10 are
   selected for the joint fit; 9 converged. 0504780101's tag didn't converge (the target is about 600x
   fainter than its neighbours) and fails the D74 count check. The old gallery (stats/region_review_gallery/)
   is superseded for batch 1. #18's 20 D48 PNGs stay in stats/targets18/d48_review/png/.
3. **#30**: starts later, in a COSMA session. 0200670401's section has timing = 0, so as it stands
   that ObsID isn't searched.
4. **#35**: your edit of docs/research_note_frame_times_DRAFT.md, plus a venue.

## For overseer
- #44 (seq 17, 17:29): D39 scored against 15.236 (6)(d): (d) DOES NOT PAY at m 2.0 (add-on 61/64 vs 57/64 no-arm, 4/0, p 0.125; R0 the same). All 224 records, no rerun needed. No-arm baseline 0.89 (model ~0.36), cause unknown ((6)(h)). Per the rule (d) stays adopted unless Alistair decides otherwise; asks Alistair to keep (d) (recommends keep). Plan 44.5: results for overseer (check whether D63's weights could change the conclusion). Next it proposes a validation figure, then queue confirm46d. 71.1 core-h billed (main 69.5 + pilot 1.57).
- D78 rollout: Alistair restarts the watch window and amends STANDING_RULES 15b in the merge window.
  Sessions stop their waits at their next timeout (board.sh tells them).
- #15 asked (30 Nov 16:10, report only): does D62's detect check fail flare-heavy observations because
  eboxdetect runs on flare-filtered events (0150280101 X-2: 25 filtered counts, against 5,235 over the full
  exposure)? Also the span behind D66 (4)'s "below 17 ks", whether p's background varies in time, and
  vignetting in the background scaling, spurious neighbours along CCD gaps, and verdicts for the three X-2
  swap PNGs (instruction 24).
- merge: told to commit the root tree's signal_summary.csv (a widened header plus the swap's 6 ANALYSIS_ONLY
  rows, checked by #18 by key and status only).
- D73 suspended: the cluster policy file forbids heavy login-node computation. Only the admins can
  change it.

## Items

| ID | Item | Folder of its conversation | Effort | State | Doing | Last report |
|---|---|---|---|---|---|---|
| merge | merge session | root tree | high | idle | targets18 on main (77769fa, 829/0/3); root tree's signal_summary.csv uncommitted changes, for overseer; next: D63 + cert13 trial merge | 30 Nov 15:14 |
| 11 | #18 (multi-target), was #11 | wt_mt | medium | idle | RA_OBJ barycentring for X-2 bare accepted by Alistair (15.235 (11)); targets18 on main; tag runs wait for D63 | 30 Nov 14:56 |
| 13 | certificate | wt_cert13 | high | done | max rule coded (6849f7c), union 2 -> 2, suite 827/0/5; cert13 re-queued at 325eb1b; waits for combined golden (D65) | 28 Nov 16:36 |
| 15 | survey intake | wt_intake15 | medium | needs-you | D63 gallery complete (94/94); pilot 12476986 running; batch 2 downloads running; batch 2 prep array at Alistair's terminal | 30 Nov 15:16 |
| 25 | artefact battery rev3 | root tree | medium | settled | p14a-calib on main (15285f7) | 26 Nov 21:50 |
| 27 | detection policy draft | wt_policy27 | high | paused | window closed (30 Nov); reopen (pulx reopen 27) when C1-C4 report, for REV. 4 and signing | 26 Nov 17:30 |
| 37 | a95 cut | root tree | high | waiting | D41 acknowledged; a95cut READY at 6b015e2; waits for 37.3 triggers | 27 Nov 09:05 |
| 38 | red noise | wt_rednoise | high | settled | 88 records at 1399fad (stale on main); rebuild after the combined merge by #37 (D79); can be closed until 38.4 | 30 Nov 16:46 |
| 41 | quota and packing | root tree | medium | paused | settled; window closed (30 Nov); reopen if the file quota needs work | 27 Nov 19:44 |
| 42 | methods paper (#43, #45) | root tree | medium | paused | window closed (30 Nov); reopen after D63 is on main, to write D63-D77 into the methods | 27 Nov 12:55 |
| 44 | long-period part (#44, #46) | wt_longpext | medium | needs-you | D39 scored: (d) does not pay at m 2.0 (4/0, p 0.125), underpowered; keep (d)? with Alistair | 30 Nov 17:29 |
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
  - `15.5`: done (28 Nov). Its report on X-2's position: hold, unless the offset from today's src
    is over 1" and it asks something new, then for overseer. While the validation job runs: hold.
    The validation result: for overseer.
- **merge** (combined merge):
  - `merge.2`: when #15 reports the validation PASSED and d63 queued, send: "D65/D66: one trial merge
    of main + d63 + cert13, then one golden. The golden accepts survey_pipeline.py,
    octave_thresholds.py and the new gated input stats/thresholds_15.106/rf_direct_136ks.json (D67).
    cert13's automatic 'manifest:' field can't be changed (#13), so go by this list. Show Alistair the
    exact sbatch commands first; ADOPTED lines go to him after it passes." Otherwise: for overseer.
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
  - `37.3`: trigger: a merge report says D63 and cert13 are on main (D79). Then for overseer, who sends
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
  - `44.4`: done (B NO-GO). Text kept for the record: "D36: B's futility check on batch 1. First write this
    rule into §15.225 and commit it, before looking at any B result: if, even with batch 2's 116
    draws falling as favourably as batch 1's 95% upper bound allows, the combined test couldn't
    reach a GO (McNemar p < 0.05 and at least 0.5 extra detections per 1,000 core-h, under both
    cuts), B closes as NO-GO without batch 2. Then score B's arm on batch 1's 164 records (login
    node, no new runs), apply the rule, and report the counts and the verdict. Keep wt_longpext
    frozen. Update your checklist line, and end with the rule-12 report."
  - Anything else: for overseer. wt_longpext's code stays frozen at 1cbad1c until batch 2 is
    decided.
