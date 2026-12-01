# PULX status

Updated: 1 Dec 2026 07:50, by the dispatcher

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
Shortest first.
- **#15** (window 15): vetoed gallery redraw, `sbatch slurm/submit_d63gal3.sh` on d63 (keep files 87/88).
  #15 shows the price there; the last redraw cost about 1 core-h (5 h cap). Recommended yes.
- **#15** (window 15, new 1 Dec 00:32): D63 validation rerun with the fresh M82 [obsid:d63cur] sections,
  `cd wt_d63veto; sbatch slurm/submit_d63val_rerun2.sh` (cosma5, 2 CPU, 12000M, 4 h; cap 8 billed core-h,
  expected 2-5). Not yet reviewed by the overseer.
- Done 30 Nov/1 Dec: #44's Stage A2 12479693 (240/240, ~7.7 core-h billed); #44's Stage A1 12478396 (100/100, 4.6 core-h); confirm46d on main (07f8d27); #15's validation
  rerun 12478395 (FAILED, ~0.7 core-h, see Needs Alistair 1); wt_merge's restore; #44's D39 (71.1 core-h);
  #15's gallery redraw 12478039 and the 6-ObsID prep 12478040.

## Needs Alistair
1. **M82 pairing in the D63 validation** (raised 30 Nov 19:57 by #15, to you by name; it changes a
   pre-registered validation rule, D68/D70). The rerun 12478395 failed two ways. (a) #15's script lacked
   preprocess -f, so the 7 changed controls reused old products (fixed, 88b52df / 6a56954). (b) The 3 M82
   pairs can't be paired: the production "current" section (prepped 29 Sep) has every photon 0.116 s later
   or earlier than today's d63new section, with E, X, Y identical. Pairing matches on time, so it fails.
   - Option A (recommended): build M82's "current" variant fresh, as a tagged [obsid:d63cur] section with the
     production settings, prepped now. Both variants then share one time axis, and the comparison still
     isolates current p against D63's p, which is what D68/D70 meant. Then one rerun (7 controls with -f, 3
     M82 pairs) and collect, priced at your terminal; the last estimate was at most 8 core-h.
   - Option B: match M82 photons on (E, X, Y) and time within 0.2 s. It keeps the 29 Sep section but is
     fragile, since pn photons can share E, X, Y.
   - Either way the overseer will ask #15, report only, to pin the 0.116 s: compare both sections'
     barycentring position, ephemeris and SAS/CCF clock inputs, and check that the offset is constant from
     the first to the last photon. A constant offset is a phase shift and can't hurt a single-observation
     search. A barycentring position about 50" or more off would give about 0.1 s. A drift would matter.
   - Blocks merge.2 (the combined merge) and so 37.3, 38.4 and the certificate.
2. **The D63 region gallery**: best left until the vetoed redraw (at #15's terminal). The current redraw
   (stats/region_review_gallery_d63/, no vetoes yet): batch 1 PASS 44, REVIEW 1, FAIL 3, HELD 1; tags PASS
   21, REVIEW 17, FAIL 5; batch 2 (41) PASS 31, REVIEW 6, FAIL 4, and 0093650201's NGC5128 target flagged.
3. **#30**: starts later, in a COSMA session. 0200670401's section has timing = 0, so as it stands
   that ObsID isn't searched.
4. **#35**: your edit of docs/research_note_frame_times_DRAFT.md, plus a venue.

## For overseer
- ALERT (dispatcher 07:50): new terminal ask at #15's window: the D63 validation rerun2 (cap 8 core-h,
  expected 2-5). See "Waiting at your terminals".
- #15 (seq 27, 00:32): M82 "cur" rebuilt as fresh [obsid:d63cur] sections (Option A, Alistair 1 Dec). Cause of
  12478395's M82 failure: tagged sections barycentred at their own src, the bare 29 Sep one at RA_OBJ (same
  TIME_RAW, shifted TIME). Preflight 0 errors, test_d63 25/0/0, d63veto merged into d63 (de58c55). Asks
  Alistair's yes for rerun2. Instruction 27's items 1-5 (D75, D76, gaps/PSF-wing counts, D77) are not
  reported on, nor the d63gal3 redraw.
- #44 (seq 19, 01:02): Stage A done (A2 12479693, ~7.7 core-h; Stage A ~12.3). The shortcut FAILS its committed
  test on the orbit arm (+0.103, 95% [0.051, 0.156]); Z1, window and pooled pass; union 0.746 above both
  bounds. All offsets positive (shortcut under-predicts, so curves conservative). No Stage B, per the rule.
  Alistair's choice (i) accept as lower bound and run Stage B (~6-8 core-h), (ii) add a max-over-trials term
  and test on fresh draws, (iii) stop at the 130 ks map. detmap46 not queued until then. 44.7: for overseer.
- #44's next instruction (after its A2 report) should say confirm46d is on main (07f8d27, 15.236 (merge 2),
  figure 178 indexed). Not sent alone, to save #44 a turn while it waits for Alistair.
- merge (19:30) noted that other worktrees with main checked out may have the same stale index after
  50cf948. Unchecked; git allows main in only one worktree unless forced.
- #44 (19:14): Z1 beat its model on D39's orbits (34 vs 24.4), unexplained. A1's rho per arm should show
  why: Z1 keeps under 0.25 below 1.5 d and 0.93-1.0 from 8 d; the orbit arm 0.6-0.86 at all periods.
- #15: if the rerun's 0763120401 null still fails on the new masks, its candidate cause is KS overstating
  (20 realisations reuse the same 500 frequencies); its check is a KS of the per-frequency means.
- D73 suspended: the cluster policy file forbids heavy login-node computation. Only the admins can
  change it.

## Items

| ID | Item | Folder of its conversation | Effort | State | Doing | Last report |
|---|---|---|---|---|---|---|
| merge | merge session | root tree | high | idle | confirm46d on main (07f8d27, 829/0/3); wt_merge clean; waits for merge.2 | 30 Nov 20:04 |
| 11 | #18 (multi-target), was #11 | wt_mt | medium | idle | RA_OBJ barycentring for X-2 bare accepted by Alistair (15.235 (11)); targets18 on main; tag runs wait for D63 | 30 Nov 14:56 |
| 13 | certificate | wt_cert13 | high | done | max rule coded (6849f7c), union 2 -> 2, suite 827/0/5; cert13 re-queued at 325eb1b; waits for combined golden (D65) | 28 Nov 16:36 |
| 15 | survey intake | wt_intake15 | medium | needs-you | M82 cur rebuilt as [obsid:d63cur] (Option A); validation rerun2 at Alistair's terminal (cap 8 core-h); vetoed gallery redraw at his terminal; files ~143,000 | 1 Dec 00:32 |
| 25 | artefact battery rev3 | root tree | medium | settled | p14a-calib on main (15285f7) | 26 Nov 21:50 |
| 27 | detection policy draft | wt_policy27 | high | paused | window closed (30 Nov); reopen (pulx reopen 27) when C1-C4 report, for REV. 4 and signing | 26 Nov 17:30 |
| 37 | a95 cut | root tree | high | waiting | D41 acknowledged; a95cut READY at 6b015e2; waits for 37.3 triggers | 27 Nov 09:05 |
| 38 | red noise | wt_rednoise | high | settled | 88 records at 1399fad (stale on main); rebuild after the combined merge by #37 (D79); can be closed until 38.4 | 30 Nov 16:46 |
| 41 | quota and packing | root tree | medium | paused | settled; window closed (30 Nov); reopen if the file quota needs work | 27 Nov 19:44 |
| 42 | methods paper (#43, #45) | root tree | medium | paused | window closed (30 Nov); reopen after D63 is on main, to write D63-D77 into the methods | 27 Nov 12:55 |
| 44 | long-period part (#44, #46) | wt_longpext | medium | needs-you | Stage A done (A2 12479693, ~7.7 core-h); shortcut fails test on orbit arm (+0.103); no Stage B; options (i)-(iii) for Alistair | 1 Dec 01:02 |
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
  - `15.6`: its reports while the vetoed gallery redraw (d63gal3) runs: hold. The redraw's result (verdict
    changes from the vetoes): for overseer, who puts the gallery to Alistair. The M82 pairing (Needs
    Alistair 1) and the validation rerun's result: for overseer.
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
  - `44.7`: while A2 runs: hold. Its A2 report: for overseer, who checks the score against 15.236 (7)(c) and
    sends Stage B (100 ks) if it passed, with the note that confirm46d is on main.
  - `44.4`: done (B NO-GO). Text kept for the record: "D36: B's futility check on batch 1. First write this
    rule into §15.225 and commit it, before looking at any B result: if, even with batch 2's 116
    draws falling as favourably as batch 1's 95% upper bound allows, the combined test couldn't
    reach a GO (McNemar p < 0.05 and at least 0.5 extra detections per 1,000 core-h, under both
    cuts), B closes as NO-GO without batch 2. Then score B's arm on batch 1's 164 records (login
    node, no new runs), apply the rule, and report the counts and the verdict. Keep wt_longpext
    frozen. Update your checklist line, and end with the rule-12 report."
  - Anything else: for overseer. wt_longpext's code stays frozen at 1cbad1c until batch 2 is
    decided.
