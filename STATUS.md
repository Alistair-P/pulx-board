# PULX status

Updated: 7 Dec 2026 16:25, by the overseer

## Overnight (3 Dec 19:00 to 4 Dec 09:00)
- **#44:** the orbit-null re-measure is complete (870 of 2,500 core-h). Only M2 0.01-0.0133 Hz moves (threshold 49.24 ->
  50.43). P2's failed part is explained (seq 31): the fix's extra templates score the same as the centre at 16-17 ks.
  nulls47 queued (f83119e). Adoption is your yes at the trial merge.
- **#15:** rule (c') drafted for the merge golden's window slot (seq 48), accepted in form (D142). Two corrections to seq
  47: its high-k windows were chance, and the "ridge" is the chirp fan. Under (c') the old slot has 1 stacked change
  beyond margin, against a stand-in RMS; a small null job (3.4-5 core-h) measures the real one.
- **#23:** C1's selection, runner and job script coded (seq 5); your budget yes recorded; two added rules accepted (D143).
- **#27:** REV. 8 with O22 (seq 9); "demoted" defined; whether O22 also scales the other epochs' p2 is being weighed (D144).
- **#52:** checklist.py add --number N, queued (cl52). **#51:** xep51 queued; idle until the tag.
- **Silent since their 23:49 instructions:** #24 and #37. Both were about to ask for your yes at their terminals.
- **Nothing is running on COSMA.**

**The combined trial merge now waits on:** #53's A/B (yours), and (c') registered with c_st (#15, after your yes to its
job). Everything else is queued: lattice47, d109k, nulls47, d35, plus docs branches.

## Waiting at your terminals (cluster policy: your yes, in that window, to the exact command)
- **merge:** the combined golden on 6e4022e is done (31 core-h). In the merge window, in order (D154; recommend yes to each):
  1. accept lattice47 (d) as a deviation: long_0824320601 moved because the old lattice overflowed there (z2 up on 4
     rows, none down, verdict unchanged);
  2. accept the 0693760401 miss (1.9% / 1.65% against 1%) as the refine-ridge deviation already accepted on 3 Dec (D121);
  3. the ADOPTED lines for pulx_recovery.py and survey_pipeline.py;
  4. the per-input refreeze of the 3 real orbit slots from oa1 (oa1 = oa2);
  5. fast-forward main to the trial;
  6. adopt template_d109.npz and thresholds_orbit.json (archive the stored files first).
  Then #37's a50 rebuild and #13's certificate re-stamp.
- **#24:** the one-line CLAUDE.md trap (rule 15c); later the D2 power-cost run (2-4 core-h).

## Needs Alistair
- **C2's consequence (#24, D154):** the local noise scale (D2) is validated at no (f, T) at 10-40 ks, so under D145 a
  candidate's other epochs can't be rescaled automatically, and other-epoch confirmation goes to human REVIEW in
  practice. The alternative (use the scale only to drop an epoch where it flags a QPO, else max(c, 1)) would confirm
  automatically but leave weak QPOs (L 1.1-1.2) unguarded. Recommend REVIEW for v1, as pre-registered.
- Later: the D103 gallery review and the params.conf hand merge (blocks the v1 run, not the merge). Alistair started it on 7 Dec; #15 is answering his questions on the file paths and the model-line fit (D155). Tidy plan for z_sq_weighting to follow.

**D150 (token use), to do on COSMA once:** `git -C ~/pulx-board pull`; restart the watcher (`tmux kill-window -t
pulx:watch`, then `tmux new-window -d -t pulx -n watch 'bash ~/pulx-board/board_watch.sh'`); re-copy the bashrc
(`cp ~/pulx-board/pulx_bashrc.sh ~/.pulx_bashrc; . ~/.pulx_bashrc`); close the waiting windows
(`for i in 13 23 25 38 42 49 50 51 53; do pulx close $i; done`).

**Later:** review the D103 gallery, then the params.conf hand merge with part E; after the merge golden, adopt the new
template and orbit thresholds (archive first), the ADOPTED lines, the certificate re-stamp. `pulx close 25 49 50`.

**Answered in terminals, 4 Dec evening:** refine53 deviation accepted and queued; #48's narrow pulse and priors; trials
(b) for v2.

## For overseer
- ALERT (15:50): overseer wake failed again (fire_trigger denied by the permission check). merge seq 22 golden result waits below.
- merge seq 22 (14:49): golden on trial 6e4022e done, NOT a clean pass. Six jobs COMPLETED 0:0, ~31 of 52 core-h; main
  unchanged (864930c). PASS: coherent syn 15/15, real pass 1 = d109k golden, window (c'), refine53, fullrun37 guard,
  lattice47 (a)(b)(c). FAIL as written: (1) lattice47 (d) long_0824320601 not bit-identical (20 rows, z2 up only, verdict
  unchanged; old code overflow, inferred); (2) d109k (b)/(c) 0693760401 pulsar ratio off 1.9%/1.65% vs 1% rule (refine
  ridge, as D109); (3) refine53 (e) fails by design, replaced by (c'). Held: merge.7 says for overseer. NEEDS ALISTAIR:
  accept/refuse (1) and (2); ADOPTED lines at 6e4022e; per-input orbit refreeze of 3 real slots (guard-only refreeze
  would refuse); then fast-forward main, template/threshold adoption, a50 rebuild, cert re-stamp. Terminal ask removed.
- ALERT (13:50): overseer wake failed again (fire_trigger denied by the permission check). #24 seq 6 waits below.
- ALERT (13:50): new terminal ask. 24 seq 6 (12:45): C2 PASSES as pre-registered (demote-only D2, 0 FAILs); jobs 12502589,
  12504133, 12511731 COMPLETED, 13.7 of 39 core-h; files 166,321. D145: D2 validated at none of 18 (f, T) at 10-40 ks;
  D1 at 7. whiten24 8686f89 queued (suite 915/0/5). Process deviation: D145 run went in as 15.245 (9). Held: no plan
  step. NEEDS YOU: (1) other epochs go to REVIEW (O8) under D145 (rec. yes); (2) D2 power-cost injection run, synthetic,
  2-4 core-h, before #27 writes (d) (rec. yes); (3) allow D1 where validated (rec. no); (4) CLAUDE.md trap line at
  Alistair's terminal (rule 15c, rec. yes). Under D139 O22 moves to (d): #27 to inform.
- ALERT (11:50): overseer wake failed: fire_trigger with text refused (bound session), and without text denied by the
  permission check. #15 seq 53 and #52 seq 5 are waiting below.
- 15 seq 53 (11:34): D152 cleanup path A done on Alistair's "yes to 1-15": 14 worktrees removed (clean, no --force,
  branches kept), ignored job logs tarred first; stats/d104iii tarred and emptied. lfs 184,993 -> 166,883 (planned
  -22,235; ~4k gap unverified). Nothing under NEEDS YOU; root git gc left to merge, B-D later. Held: no plan step.
- 52 seq 5 (11:31): Alistair said yes to both step-0 options in #52's terminal: 0791010101 MOS2 structure read as RANDOM
  (15.250 (e), mos0 ecffd44); step 1 (MOS branch in preprocess.sh, `mos = yes|no`, off by default) started in wt_mos1
  off main 864930c. Nothing under NEEDS YOU; next a ~10 core-h test sbatch at Alistair's terminal. Held: no plan for 52.
- ALERT (17:50): new terminal ask. merge seq 22: trial 6e4022e = 51a81ea + fullrun37 (one conflict, test list, kept
  both); suite 953/0/5. Six sbatch wait for Alistair's yes (syn_b, real_b x2 passes, window_b, orbit_t1/t2, orbit_ref on
  ref-d109k 87ec5cb). Total cap 52 billed core-h, above D153's ~50 and the overseer's 50 limit (measured ~30). Needs
  overseer: confirm the 52 cap or take it to Alistair. Sessions to inform: #37, #15, #47, #38, #53.
- 27 seq 14: D152 done as REV. 14, docs only, queued; nothing under NEEDS YOU. Held (27.2).
- ALERT (15:50): merge seq 21: three coherent golden jobs (12508743-45) failed at check_reference in 1-6 s (session's
  GOLD_ACCEPT error: octave_thresholds.py is ADOPTED; no compute lost). Orbit 12508746 ran: syn_orbit40 identical and
  recovery PASS; d109k (e) unchanged 3/3; lattice47 (b) PASS; (a)/(c) not separable from the S fix; (d) not testable on
  the combination (needs main + d109k orbit run, ~10 min, 1 CPU). Second catch: --real-7oct ignores ZSQW_TEMPLATE_FILE,
  so real_b.sh adds a second run with template_d109. New terminal ask: 3 sbatch, cap 49. Needs overseer: orbit (d) and
  the real-slot template. Inform #15, #47, #38, #53.
- 37 seq 6: Alistair's yes in #37's terminal to the guard fold pricing (D140) and full-trials alpha under the seal; done on
  fullrun37 46e625d (K = 38.2e-6 s x 1.25), suite 913/0/5, queued; prediction recorded (coherent identical; orbit only
  guard/hours on 3 real slots). Not in the running golden. Needs overseer: tell merge to merge fullrun37 after this golden
  and rerun coherent + orbit golden. Needs Alistair later: --refreeze-fields guard and ADOPTED line.
- 27 seq 13 (14:57): Alistair answered in #27's terminal: keep sealed, no exemption for known-pulsar recoveries (REV. 13,
  15.233 (14), a48b2b5). Needs overseer: accept the PROPOSED seal consequences in 1.4 (O17, O19, O20, O22, P21, sidelobe
  partner).
- ALERT (11:50, superseded by 15:50): new terminal ask. merge seq 21: trial 51a81ea passed the suite (945/0/5); four golden sbatch
  commands wait for Alistair's yes (cap 41.5-45.5 billed core-h). Also lists the ADOPTED lines needed afterwards.
- 15 seq 52: file count 184,993; rise mostly from 21 new worktrees; cleanup list A-D (A + d109j + d104iii + git gc
  ~24k now). Needs Alistair: which of A-D; owners of 8, 13, 38, 41, 42, 46 to confirm merged worktrees idle.
- 27 seq 13: REV. 12 (seal 1.4, check (k) 7.3; a6adc19). Needs overseer: accept the PROPOSED O17-O22 consequences under
  the seal. Needs Alistair: known-pulsar recoveries in sealed octaves sealed or exempt (recommends sealed).
- Dealt with at 12:05 (6 Dec): #15 seq 51, #48 seq 4, #52 seq 5, #53 seq 1, #37 seq 5 (D148, D149). Sent: merge 21
  (merge.7), #27 12, #37 6, #15 52.
- Wake path still failing (4 Dec 21:47, 5 Dec 07:46, 6 Dec 07:47, 7 Dec 11:50, 7 Dec 13:50, 7 Dec 15:50): permission check.

## Items

| ID | Item | Folder of its conversation | Effort | State | Doing | Last report |
|---|---|---|---|---|---|---|
| merge | merge session | root tree | high | needs-you | seq 22: golden on 6e4022e done, not clean: lattice47 (d) and 0693760401 ratio fail as written; accept/refuse, ADOPTED, refreeze with Alistair | 7 Dec 14:49 |
| 11 | #18 (multi-target), was #11 | wt_mt | medium | idle | RA_OBJ barycentring for X-2 bare accepted by Alistair (15.235 (11)); targets18 on main; tag runs wait for D63 | 30 Nov 14:56 |
| 13 | certificate | wt_cert13 | high | done | max rule coded (6849f7c), union 2 -> 2, suite 827/0/5; cert13 re-queued at 325eb1b; waits for combined golden (D65) | 28 Nov 16:36 |
| 15 | survey intake | wt_d109 | medium | done | seq 53: cleanup A done (14 worktrees, d104iii); lfs 166,883; gc for merge, B-D later | 7 Dec 11:34 |
| 23 | C1: real-data jitter nulls | wt_jitter23 | medium | idle | seq 6: D143 rules recorded (e2b1400); waits for the tag, then the pilot at Alistair's terminal | 4 Dec 09:25 |
| 24 | C2: local whitening | wt_whiten24 | medium | needs-you | seq 6: C2 passes (D2); D2 validated nowhere at 10-40 ks; whiten24 queued; 4 asks | 7 Dec 12:45 |
| 27 | detection policy | wt_policy27 | high | done | seq 14: D152, REV. 14 seal consequences DECIDED; waits for #23/#24 or #19's N | 6 Dec 15:52 |
| 38 | D35: spans below 17 ks | wt_d35 | medium | waiting | seq 6: M1 guard below 16 ks (d35 591dd5b) queued with the combined golden; nulls prepared, after the merge | 3 Dec 14:42 |
| 48 | completeness maps (checklist #54) | wt_compl48 | medium | needs-you | pulse and priors approved; orbit arm above 0.425 Hz with Alistair (~0.7k + 1.5k) | 4 Dec 20:28 |
| 49 | full-span stack above 120 ks | wt_stack49 | high | done | closed: gain <= 0.8%, no target > 135.8 ks; stack49 docs-only to the queue | 3 Dec 14:26 |
| 50 | coherent long-orbit study | wt_lorb50 | high | done | closed as a known v1 limitation; lorb50 queued (docs) | 4 Dec 14:44 |
| 51 | cross-epoch scoping (v2) | wt_xep51 | medium | idle | xep51 queued; model-only study after the tag | 3 Dec 23:56 |
| 52 | MOS add-on (v2) | wt_inst52 | medium | running | seq 5: step 0 closed (PASS, CENTRE, RANDOM); step 1 building in wt_mos1, unit tests, then ~10 core-h sbatch ask | 7 Dec 11:31 |
| 53 | better refine (peak finding), in v1 | wt_refine53 | medium | waiting | refine53 20e5721 queued (deviation accepted); in merge.7 | 4 Dec 20:30 |
| 25 | artefact battery rev3 | root tree | medium | settled | p14a-calib on main (15285f7) | 26 Nov 21:50 |
| 37 | v1 survey price and full run | wt_a95cut | medium | needs-you | seq 6: guard fold pricing on fullrun37 46e625d queued; merge + golden rerun after current golden | 6 Dec 15:38 |
| 41 | quota and packing | root tree | medium | paused | settled; window closed (30 Nov); reopen if the file quota needs work | 27 Nov 19:44 |
| 42 | methods paper (#43, #45) | root tree | medium | waiting | seq 19: flow42 and methods42 confirmed on main 864930c; waits for D103/S fix to replace PENDING | 3 Dec 11:55 |
| 44 | long-period part (#44, #46, #47) | wt_lattice47 | medium | waiting | done: P2 explained (seq 31); nulls47 f83119e queued; adoption at the trial merge | 4 Dec 00:37 |
| 47 | β study | - | high | not started | no conversation found | - |

## Plans
The dispatcher may send only these steps, when their conditions are clearly met. Anything else
goes to "For overseer". A step that starts with "trigger:" is set off by another item's report.

- **merge**:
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
  - `15.25`: instruction 54 (D155: gallery file paths, orange-line misfit over 37 targets, tidy plan). Its report:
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
