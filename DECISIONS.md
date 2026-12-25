# Decisions

Each entry has a number, a date, who decided, the decision and the reason. Instructions cite
entries by number, for example "D3". Never rewrite an entry; add a new one that replaces it.

## Alistair's answers
Alistair writes answers to "Needs Alistair" items here, or tells the overseer, which records them.
The next overseer wake acts on them.

- 26 Nov 17:06: keep #38's CLAUDE.md line under rule 9 (recorded as D6).
- 26 Nov 17:55: #18 yes, to #11's session (D19). Retire the merged worktrees (D20). Delete
  archive/q41fix/ (D21). The three CLAUDE.md edits (D22). Merge policy27 after methods42 (D23).
  Add rule 15 to STANDING_RULES (D24). #46 and #44 batch 2 are still open; Alistair asked for more
  detail.
- 26 Nov 18:18: Q4 yes (D28). Inclusion works by data a95 after download (D27). Leaning towards
  option (d) for #46, a stacked arm on a 120 ks window, and asking whether a harder test should
  come first. #46 is not yet decided.
- 26 Nov 18:28: Q3 yes (D30). The union (K_eff) check for (d) is approved, 20–40 core-h (D31). No
  stacked calibration for longer segments, so (a), (b) and (c) are out; the choice is between (d)
  and keeping the gap (D32). Alistair leans towards including (d) as justifiable.
- 3 Dec 14:30: agrees with the overseer on the template refresh (D127), the orbit null re-measure (D128), the orbit arm
  below 16 ks (D129) and signal_summary.csv (D130). He has opened #53's window.
- 3 Dec 14:19: wants the better peak finding (refine) in v1 (D124); asked the overseer to answer #27 (D126).
- 3 Dec 13:57: accepts d109's golden run, with 0693760401's rule (b) miss as a recorded deviation (D121); yes to
  #37's restructure of the full-run job (D122); confirms flow42's two CLAUDE.md lines (D123). Doesn't know where
  the root tree's uncommitted signal_summary.csv change came from.
- 3 Dec 12:44: set up the eight extension items (D120); he will open the windows.
- 3 Dec 12:38: R2's background also where no flat B fits, with REVIEW (D117); the flag becomes v1's default in
  code (D118); NGC 253 keeps its mask and the tool's corner density follows the QA fix (D119); yes to #15's
  three jobs (template check, D103 validation with the flag on, one gallery), given in its terminal.
- 3 Dec 12:20: approved R2 (D115) and the re-measure of the orbit nulls at short spans, up to 70 core-h (D116).
  Asked how much compute the whole survey will take (priced by #37).
- 3 Dec 10:40: yes to the overseer's plan for the S fix (D109), to (iii)'s restage for a couple of core-h
  (D110), and to the orbit lattice fix (D111).
- 3 Dec, in #15's terminal: "(ii) for now, but not committed; test all methods further" (D104 follow-up).
- 2 Dec 18:37: look into S's background vignetting (D104). Yes to the stacked follow-up staying report-only
  (D105), the timing_radius docs fix (D106) and a warning when a yes overrides a FAIL (D107).
- 2 Dec 18:31: widen D63's neighbour selection in v1 (D103). REVIEW_VERDICTS.txt is filled in. Earlier today:
  ADOPTED lines approved in the merge window (main f1eaa0f); yes in #42's window to both deletions.
- 2 Dec 12:41: yes to the board route for an interactive pipeline page with a quiz (D102).
- 2 Dec 11:35: asked for a session to update the pipeline flow charts to the current pipeline (D101).
- 2 Dec 09:51: raise #44's cap to 82 and go ahead with the reruns (D100). Will review the gallery and fill in the
  review file.
- 1 Dec 18:45: "I agree, no then yes": no for X8 0110900201, yes for X8 0943790101 (D98).
- 1 Dec 18:15: "Yes go with option a" (D97): keep the 20 ks span, with a private 10 ks orbit bank; cap 75.
- 1 Dec 16:18: asked for more detail on the gallery plots: dominance regions around fitted sources, an
  exposure map, and anything else informative (D94).
- 1 Dec 16:09: "Yes add them and go ahead": NGC 4631 X8 / X-2 into KNOWN_PAIRS, X8's src moved (D92).
- 1 Dec 16:05: yes to the map over all observation lengths (D90). Gave the NGC 4631 X-2 / X8 positions from
  the literature (D92 pending). Records 0152020101 NGC 253 as his PASS (D91). Asked for a review text file in
  the gallery folder (D93).
- 1 Dec 12:55: stage 0401360301 too (D88). Both were set aside only so they wouldn't be grouped with the
  known pulsators.
- 1 Dec 12:47: drop the NGC 5128 target 0093650201 (D87); remove 0200670401's timing = 0 (D88); the
  watch window is restarted (D84 live). Asked what #35 is.
- 1 Dec 12:39: "I think I want to go with option A, as it does seem to perform better" (D86): adopt D63
  as is despite its failed validation.
- 1 Dec 11:39: "Go ahead with both of these" (D85): the 0.12 d diagnosis, then the parameter-free model.
- 1 Dec 11:34: yes to the two watcher changes (D84). Asked how the overseer's version of (ii) differs from
  #44's K correction, given he wants the full map for the paper.
- 1 Dec morning, in #44's terminal (per #44's report): option (ii) for the detectability map (D83), and
  yes to the fresh-draw test 12481671.
- 1 Dec about 00:30, in #15's terminal (per #15's report): build M82's "current" variant as fresh
  [obsid:d63cur] sections (D82).
- 30 Nov 18:03: "Yes go with the shortcut and a test" (D81), for the detectability figure.
- 30 Nov 17:51: "Let's keep d then" (D80). Asked for a new detectability figure: each search arm's detection
  against orbital period (x) and lambda (y), about 10 draws per grid point.
- 30 Nov 17:13: yes to stopping the background board waits (D78). He switched merge and #11 to Sonnet,
  and #13, #37 and #38 to medium effort. Asked whether sessions can compact before they sleep (D78).
- 30 Nov 16:30: "Yes to both" (D77), plus the background idea in D76 (b): use the 10-12 keV monitor to
  separate particles from sky, then vignetting-correct the sky part only.
- 30 Nov 16:23: "Yes to both" (D76).
- 30 Nov 12:07: the admins say under a quarter of a login node is fine; login7c has 28 cores and 4-5
  users. So sessions may run work on the login node within 3 cores for the account, at most about 2 h
  a run (D73).
- 30 Nov 11:52: asked that runs happen only when there is an update (D71); asked how the new region
  selector is doing, for the regions to be redone with it plus more targets to review (D72); proposed
  running jobs on the login node while his account uses fewer than 3 cores (not adopted; see the
  conversation, 30 Nov 12:10); asked for the shortest job to go first.
- 29 Nov 17:42: "Yes to all 3" (D68), and asked how to approve jobs from his phone.
- 27 Nov 22:29: "Yes to all 4" (D66).
- 27 Nov 19:50, in the dispatcher's session, on #13's golden: "Let's wait until D63 is in then." (D65)
- 27 Nov 16:59: "go ahead with the changes" after the labelled-photon study (D63). Read as v1.0,
  since the search layer freezes at the tag (rule 11).
- 27 Nov 16:28: yes to the QA rule (D62). Asked whether approvals can be given remotely, and for ideas
  to improve the source finding.
- 27 Nov about 16:00, in the terminals: yes to (d)'s ADOPTED lines and fast-forward (merge, main
  57974c9); yes to #11's pilot (job 12448511) and the 2 stale folders; yes to #41's 11 retirements and
  the tmp/ clean-up after testshim-tmp.
- 27 Nov 16:08: #17 review of five gallery PNGs (D61). Asked why a neighbour that outshines a target
  should matter (M82 X-2 was found blended with X-1), and whether anything corrects for off-axis sources.
- 27 Nov 16:03: "happy with all decisions": exclude 0400560301's target for this epoch (D60); (d)'s
  merge goes ahead once he says yes in the merge terminal.
- 27 Nov 14:21: he approves every Slurm job himself, in the terminal (D59).
- 27 Nov 14:18: yes to all six terminal asks (each still needs his yes in its own terminal). Job
  tiers (D57). A flat gallery of review PNGs, and a readable flaring panel (D58).
- 27 Nov 12:48: (d)'s ADOPTED lines approved on conditions (D46). Bare slots, names and the
  0693760101 rename (D47). The 16 skipped targets go to a review list (D48). Retire wt_p14a and
  wt_regrev (D49). #18's pilot yes (D50; his yes is also needed in #11's terminal). Option A closed
  (D51). #30's candidate details were given to the overseer in chat; they're kept off the board.
- 26 Nov 18:52: the overseer's morning wake moves to 09:00 (D40).
- 26 Nov 18:50: run #44's confirming simulation on (d)'s merged code (D39).
- 26 Nov 18:45: B futility check after (d) (D36). Review PNGs and a region override tool for #17
  (D37). #30 waits for #42's description.
- 26 Nov 18:41: Alistair confirmed D24 and D22 (b), (c) in the merge terminal.
- 26 Nov 18:35: the leaner schedule (D34). Run the nulls below 17 ks (D35). Go with (d) (D33).

## Standing decisions
- **D1** (≈19 Nov, Alistair): targets with spans under 17 ks are deferred to a later stage with
  15 and 10 ks nulls, not dropped. Reason: no validated thresholds below 17 ks.
- **D2** (Alistair): the long-period part is on in v1.0 (+3.9% compute). Extending it down to
  48–57.5 ks was measured and rejected.
- **D3** (Alistair): the Z1 common factor R = 1.231 (+0.44 in Z²) is adopted (z1-adopt).
- **D4** (25 Nov, Alistair, confirmed by #44): finish #44's batch 1 (about 110 core-h billed, cap
  200). Hold batch 2 until #46 is decided. Reason: #46's rule needs all 164 draws, and B isn't on
  the v1.0 path.
- **D5** (25 Nov, Alistair, confirmed by #15):
  - seeding happens per batch, just before prep;
  - SMC X-3 stays out;
  - 0890710101 leaves the fixed recovery set, and recovery epochs must pass survey QA (§15.229 (20));
  - the four NGC 2403 prep folders are kept for batch 4;
  - 0831790101's prep folder is deleted;
  - 0890710101 stays as a margin-band observation.
- **D6** (26 Nov, Alistair): keep the line #38 added to CLAUDE.md under rule 9 on 25 Nov, saying
  where a50 takes its sensitivity folder from. Reason: it documents #38's new a50 safeguard.
- **D7** (26 Nov, overseer): #38 holds after queueing. Once rednoise is on main, the overseer
  decides whether #38 or #37 rebuilds the production red-noise records and reruns a50 and the
  list. Reason: both had it in their plans, and it must be done once.
- **D8** (26 Nov, overseer): #11 is settled. The multi-target code and both checks are on main.
  ULX-8 (0830191601) goes to #18.
- **D9** (25 Nov, Alistair, via his terminal; confirmed by #15): download batch 1's 14 ODFs from
  the XSA, each checked for read-back and completeness, with its source, date and sha256 in
  INTAKE.md. From batch 2, seeding and prep run as Slurm jobs.
- **D10** (26 Nov, overseer): batch 1's 25 unprepped ObsIDs go into the first Slurm job with the 14
  downloads, not back onto the login node. A submission of up to 50 core-h billed needs no
  further approval, if the file projection stays under run_batch.py's 194,000 stop.
- **D11** (26 Nov, overseer; Alistair approved it on 19 Nov): #37 runs a95cut's golden check now
  that mcseed is on main (cap 42.3 core-h, expected about 11.5).
- **D12** (26 Nov, overseer; replaces D7): once rednoise is on main, #38 rebuilds the production
  red-noise records (about 3 core-h). Then #37 reruns a50 and --list on them, once a95cut is also
  on main, and reports before rewriting the live list. Reason: each step goes to the session
  that knows that code.
- **D13** (26 Nov, overseer; WITHDRAWN by D16): the (k) catch rate is 85.8–95.6%, from
  24 distinct lattice lines (§15.228 (11)). It replaces S5's 84–95.6%.
- **D14** (26 Nov, overseer): rule 15e clarified. Simulations, injections, nulls and tests may be
  reported with numbers. Only results of searches on real data are barred.
- **D15** (26 Nov, overseer): #13 writes the v1.0 build_cert.py draft now (validated = false, no
  compute), then waits for a95cut and #46.
- **D16** (26 Nov, overseer): D13 is withdrawn. The detection policy's content is Alistair's
  (POLICY.md), and his 25 Nov choice of 84–95.6% is in the record: 84% counts the extension's 21
  lines, 85.8% all 24, and 95.6% the 82 forgeries (§15.228 (11)). The draft keeps his wording,
  and O10 spells out both lattice-line figures. #27 was right to refuse.
- **D17** (26 Nov, overseer): the merge session finishes quota41b from its passing trial
  (9a4d34c, suite 744/0/3) without rerunning the suite. The suite ran on exactly that tree.
- **D18** (26 Nov, overseer): the merge order after quota41b is rednoise, intake15, p14a-calib,
  longpext, then methods42. a95cut follows once #37 marks it ready, and policy27 if Alistair
  approves. Reason: rednoise is on the v1.0 path (#38's rebuild, then #37's list rerun), and its
  merged-tree suite has already passed on main 2513b12.
- **D19** (26 Nov, Alistair): start #18 (ULX-8 and the 138 multi-target ObsIDs), run by #11's
  session. It reports first, with scope, plan and price, and changes nothing until then.
- **D20** (26 Nov, Alistair): retire wt_mcseed now. Retire wt_mt once #11's session no longer
  needs it, because its conversation lives there. No --force; check clean, merged, no ignored
  files, no job and no session in it first.
- **D21** (26 Nov, Alistair): delete archive/q41fix/ (4 folders, 8 files) now that quota41b is on
  main (818b683). #41's check of 26 Nov shows all four superseded.
- **D22** (26 Nov, Alistair): three CLAUDE.md edits. (a) #13's "Known gaps" change arrives with
  cert13. (b) Fix the stale line saying the golden check doesn't cover the orbit arm. (c) The
  params.conf note's timing-radius pointer becomes summary 7.11, not 7.10. The merge session
  makes (b) and (c) with its next merge. (#38's D6 line arrives with rednoise.)
- **D23** (26 Nov, Alistair): merge policy27 (#27's unsigned REV. 3 draft, docs only) after
  methods42.
- **D24** (26 Nov, Alistair): the merge session adds rule 15 to docs/STANDING_RULES.md with its
  next merge, using RULE15.md's text from "15." to the end, as it now stands.

- **D25** (26 Nov, overseer): #18 works in wt_mt, on a new branch targets18 off main. That saves
  287 new links, and the session's conversation lives there. Its step 1, the target table (about
  1 h on the login node, no compute), starts now.
- **D26** (26 Nov, overseer): #18's 2-tag pilot (about 6–10 core-h) is approved, once its tooling
  is queued and Alistair has answered the tag QA and analysis-only questions. Full runs (160–490
  core-h over all batches) need Alistair's approval per batch.

- **D27** (26 Nov, Alistair): inclusion is decided by each target's data a95, not the catalogue
  estimate. The catalogue a95 chooses what to download and prep, including a margin band just
  outside 0.25. After prep, a95 is recalculated from the data, and a target is searched only if
  its data a95 meets the cut. The same holds for #18's extra targets ([obsid:tag]).
- **D28** (26 Nov, Alistair): #18's extra targets stop after run_analysis (a new analysis-only
  switch), so no production-search output exists for them before the v1.0 certificate. The P30
  pilot's existing search outputs stay unopened (rule 1).

- **D29** (26 Nov, overseer; Alistair asked whether a harder test should come first): #44 scores
  option (d) on the 164 draws under R0 and as an add-on beside R1 (under 0.3 core-h, post-hoc),
  makes an analytic comparison of no arm and (d) for signals that lose coherence, and proposes
  and prices a small confirming simulation. #46 stays undecided until Alistair has seen these.

- **D30** (26 Nov, Alistair): #18's extra targets get the same QA as bare targets, including
  MIN_COUNTS = 1000 and HOLD_SOURCES, as well as the data-a95 inclusion of D27.
- **D31** (26 Nov, Alistair): #44 runs the union (K_eff) check for option (d), 20–40 core-h billed,
  priced first, after the D29 scoring.
- **D32** (26 Nov, Alistair): no new stacked calibration for longer segments above 120 ks. So (a),
  (b) and (c) are out. #46's choice is between (d), a stacked arm on one 120 ks window with the
  existing calibration, and keeping the gap. Alistair leans towards including (d).

- **D33** (26 Nov, Alistair): #46 adopts option (d), recorded as a post-hoc option. That's a stacked
  arm at M = 4 on one 120 ks window of each observation above 120 ks: the first or last 120 ks,
  whichever the flare monitor scores better, fixed before any search. It uses the existing
  120 ks calibration. Reasons: a robust arm for the 63 longest targets at no new calibration cost,
  and the orbit arm already windows long observations (best 128 ks). The budgeting (R0, or the
  add-on beside R1) is whichever scores better on the 164 draws. If both have 95% intervals
  entirely below zero against no arm, it comes back to Alistair. It's implemented on a new
  branch off main, not in wt_longpext, with a golden slot above 120 ks, before #13. The ADOPTED
  line needs Alistair.
- **D34** (26 Nov, Alistair): to save his usage, the overseer wakes at 12:00 and 18:00 only,
  without "ultrathink" on routine wakes, and the dispatcher runs every two hours from 07:45 to
  21:45.
- **D35** (26 Nov, Alistair): validate spans below 17 ks now, with the 15 and 10 ks nulls (the
  record's estimate is 50–150 core-h; approved up to 150 core-h billed, priced first). #38's session
  takes it after its records rebuild. The new thresholds come into the survey only as a
  separately registered stage after the v1.0 tag, not in v1.0.

- **D36** (26 Nov, Alistair): B gets a futility check on batch 1's existing 164 draws once (d) is
  queued, with the rule written into the record before any look. Rule: if, even with batch 2's 116
  draws falling as favourably as batch 1's 95% upper bound allows, the combined test couldn't reach
  a GO (McNemar p < 0.05 and at least 0.5 extra detections per 1,000 core-h, under both cuts), B
  closes as NO-GO without batch 2. Otherwise batch 2 runs after the tag, with wt_longpext frozen
  until then.
- **D37** (26 Nov, Alistair): for his #17 review, one PNG per observation (and per extra target)
  showing all regions and the surrounding diffuse emission, plus a script to enter corrected
  region values. The corrections go in an override layer that the staging step applies over the
  automated regions, keeping both on record. #15 builds both, with support for #18's tags. #18
  reuses them. PNGs stay on COSMA, in the region cache that is packed after review, never on the
  board.

- **D38** (26 Nov, overseer, applying D33): (d) uses the add-on budgeting beside R1. On the 164
  draws at a50 it was identical to no arm (40 vs 40, 0 discordant), while R0 was worse (−0.024,
  95% −0.049 to −0.006). Analytic (§15.230 (11)): no gain for steady pulsars or wander up to 1 rad,
  but strong-Doppler binaries reach 50%/95% at 1.63/3.02 × a50 against no arm's 3.25/13.5. The
  record supports wander only up to about 0.3 rad, so the case rests on binaries. Condition: the
  +0.71 applies only above 120 ks.

- **D39** (26 Nov, Alistair): run #44's confirming simulation for (d) once (d) is on main, using the
  merged code, so it also tests the implementation end to end. Approved: a pilot of about 3
  core-h, then 55–110 core-h billed, with the decision rule of §15.230 (11) fixed before any draw.
  Ask again if the pilot's price comes out above 110.

- **D40** (26 Nov, Alistair): the overseer wakes at 09:00 and 18:00, replacing 12:00, so the morning
  pass is done when he starts work. The 09:00 wake writes an "Overnight" summary and sends one push
  notification.

- **D41** (27 Nov, overseer): #37 doesn't rerun a95cut's golden. The merge session reruns it on the
  exact merged tree under its own rule, priced first.
- **D42** (27 Nov, overseer): merge order a95cut, then stacked46d. a95cut uses the ADOPTED line
  f9f49373 approved on 18 Nov, if the live hash matches. stacked46d gets a trial merge and a golden
  check on the merged tree, but no ADOPTED line or fast-forward until Alistair approves its lines.
  Reason: both change survey_pipeline.py, so the second needs a combined hash, and adopting
  a95cut's already-approved hash first keeps one approval cycle.
- **D43** (27 Nov, overseer): #15 proposes a fix for 0884030101's pn-exposure selection failure but
  doesn't apply it yet.

- **D44** (27 Nov, overseer): #15 applies its pick_pn_events.py fix for 0884030101 (a bug fix in
  prep, not the search layer), with tests and a header-only replay. The stricter no-EXPOSU option
  goes in only if the replay shows it changes no other ObsID.

- **D45** (27 Nov, overseer): #44 adds the validation figure for B's futility result (B is NO-GO,
  §15.225 (15)(d); batch 2 isn't run, which saves about 270–280 core-h). Option A goes to Alistair.

- **D46** (27 Nov, Alistair): approve the ADOPTED lines for stacked46d, option (d): octave_thresholds.py,
  and survey_pipeline.py at its combined hash on top of a95cut. Conditions: the merge session's
  golden on the merged tree passes as predicted (19/19 coherent bit-identical, orbit identical,
  the 0791010101 slot identical to stacked46d's own run), and the live hashes match. If anything
  differs, it comes back to Alistair.
- **D47** (27 Nov, Alistair):
  - (a) known pulsars take the bare slot in their ObsIDs: P13, and NGC 1313 X-2 (X-1 becomes a tag
    there);
  - (b) a section's name is the host plus the literature name where the survey list gives one
    (e.g. HolmbergIX-X1), otherwise the host plus the Jname (e.g. UGC05336-J095753.3+690348). The
    name is the stacking key and never changes between epochs. The DR14 ID may stay as the
    internal [obsid:tag] key;
  - (c) rename 0693760101's section (named NGC7793P13, but its circle is on NGC 7793 ULX-4) to a
    ULX-4 name, keeping skip = 1 until reviewed.
- **D48** (27 Nov, Alistair): the 16 skipped bare sections that are survey targets go into a review
  list for his #17 review: each with its original skip reason and date, counts, catalogue a95 and a
  review PNG. He decides keep or unskip one by one.
- **D49** (27 Nov, Alistair): retire wt_p14a and wt_regrev, with the usual checks and no --force,
  keeping the branches. Any run records only in those trees are copied to the root tree first.
- **D50** (27 Nov, Alistair): #18's 2-tag pilot goes ahead (2 CPUs, 4 h cap, 8 core-h). The cluster
  policy also needs his own yes in #11's terminal.
- **D51** (27 Nov, Alistair): option A (the long part on the full span above 80 ks) is closed. It is
  recorded as a known limitation, alongside B's NO-GO.

- **D52** (27 Nov, overseer): #41 fixes testshim so each test's tmp_path is removed after the test,
  on a small branch with a test (a bug fix in test infrastructure). It stops a leak of about 15,000
  files a day into tmp/.
- **D53** (27 Nov, overseer): #15 applies its one-line fix to new_obs_regions.run_one's folder lookup
  (glob `<obsid>_*/dir`, else `<obsid>/dir`), then runs the other 31 batch-1 regions and draws
  their PNGs.
- **D54** (27 Nov, overseer): #15 adds the filter rule to pick(): a Closed or CalClosed exposure is
  never the primary while an open-filter one exists. It gets tests and a replay. 0150280101's re-prep
  needs Alistair's sbatch yes.
- **D55** (27 Nov, overseer): NGC1313-X2 comes out of new_obs_regions.HOLD_SOURCES. Alistair released
  it on 18 Nov (§15.229 (8)), and the list wasn't updated.
- **D56** (27 Nov, overseer): D48's keep-or-unskip review is mostly moot. #18 found that survey_list()
  ignores skip, so those sections already reach #19. #18 draws PNGs for the 20 rows with a
  params-section mode of region_review (about 1 h on the login node, no SAS), so Alistair can
  check their regions in his #17 review.

- **D57** (27 Nov, Alistair): job approval tiers. Up to 10 core-h billed, a session submits within its
  item's scope without asking. From 10 to 50 core-h, the overseer approves on the board. Above 50,
  Alistair. The cluster policy (sbatch and deletions need his yes in the terminal) is separate. It
  stays in force until he changes it at its source.
- **D58** (27 Nov, Alistair): one flat gallery folder of review PNGs named `<obsid>_<name>.png`,
  updated whenever PNGs are drawn. The flaring-consistency panel gets distinct colours and a
  legend, or goes.

- **D59** (27 Nov, Alistair): he approves every Slurm job (and every deletion) himself, with his yes in
  the session's terminal, as the cluster policy requires. D57's tiers decide who approves the plan
  and price before that. The dispatcher alerts him for each new terminal ask.

- **D60** (27 Nov, Alistair): NGC4258-J121903.0+471722 is excluded (held) in 0400560301. It isn't
  detected, a brighter neighbour 15" away outshines it to its core, contamination is 6.4%, and the
  diffuse emission is +323%. No region can separate it, so its net counts aren't source counts. The
  only other target with both "not detected" and "outshines" (0674210601) already fails the count
  gate. Whether that combination becomes a hard QA rule is still open.

- **D61** (27 Nov, Alistair, #17 review): 0111800101 NGC3031-J095533.0+690034 passes, overriding its fov
  FAIL. The fail is on the 40" count aperture at the Small Window's edge, not on the 20" timing circle,
  and its counts are far above the gate. #15 records the override after checking the timing circle is
  at least 90% exposed. 0504780101 NGC0703-J015239.6+361025: FAIL agreed. 0670950101
  NGC0891-J022233.5+422027: passes (REVIEW flags seen). 0674210601 NGC0224-J004247.1+411615: FAIL
  stands; it fails on non-detection and the count gate, not on the bright neighbour. 0763120401
  NGC0224-J004545.6+413941: PASS stands; how the pipeline handles off-axis PSFs goes to #15 as a
  question. Principle he raised: a brighter neighbour doesn't stop a detection (its photons act as
  background), so "outshines" stays a REVIEW flag and is never a FAIL on its own.

- **D62** (27 Nov, Alistair): in the region review, "not detected by eboxdetect within 10 arcsec" is a
  FAIL check of its own, which he can override per observation. "outshines" stays a REVIEW flag and
  never fails on its own (D61: a neighbour's photons act as background). In both D60 and 0674210601
  the non-detection is the real problem, because the aperture counts then measure something else.

- **D63** (27 Nov, Alistair): v1.0 changes how target photons are selected and weighted, from the
  overseer's labelled-photon study (simulation; STATUS, Needs Alistair 2). (1) The spatial factor p
  in w = p·g(E)^β comes from a joint fit of the target, its catalogued neighbours and the background
  (fixed PSF shapes at fixed positions, amplitudes free, like emldetect's multi-source fit), so p is a
  three-way probability. Extraction goes out to 60", with no neighbour masks. The energy factor
  g(E)^β is unchanged (#47 owns β). (2) Exposure-aware areas everywhere, with the fov check on the
  timing and background circles only. (3) An attribution check where a fitted neighbour lies within
  30" of a target. In the study, (1) lowered a95 by 15-25% against 20" two-way weights beside a
  neighbour 3x brighter at 5-15", stayed within 2% of the oracle with 1.5" position and PSF-shape
  errors, and lowered a95 by 4% (on-axis) and 8% (off-axis) for bright isolated sources. (2) changed
  K by 0.5%; it is a QA fix. Before ADOPTED: a design and price report (stage 1), then an injection
  validation on real batch-1 event files evaluated only at the injected trial, a null check, the
  golden, and rebuilt red-noise records (#38), a50 and list (#37) and certificate (#13).
  - Overseer's note (27 Nov 18:10), from #15's answers: the survey already searches the whole
    aperture (masks cut; timing_radius is empty, and the 20" circle on the PNGs is only drawn), with
    w = p·g(E)^0.75 and the ELLBETA PSF (off-axis and energy-dependent). So the study's relevant
    baseline is its "weighted 60"" (two-way, masks), not "weighted 20"". Against that baseline,
    the joint fit lowers a95 by 11%, 23%, 17% and 6% beside a neighbour 3x brighter at 5", 10", 15"
    and 25", and by about 0 for isolated targets. The off-axis and radius gains don't apply. The
    scope question (all targets, neighbour fields only, or after the tag) is with Alistair once
    stage 1 has priced it (Needs Alistair 2).
- **D64** (27 Nov 18:10, overseer): merge order methods42, testshim-tmp, targets18 3b851cc,
  longpext, figidx46, then regfix (re-queued by #15 after merging main), intake15 and pickfix.
  These are independent of regfix, and its conflict is code, so it goes back to its owner.
  longpext is queued because B is NO-GO, which lifts its freeze. #18's full tag runs wait for D63's
  stage 1, because D63 may change the region products. 0111800101's shrunk<60" flag is accepted
  under D61 (Alistair judged the whole PNG fine). 0150280101 X-2's detect FAIL stands for now; it
  is below the 17 ks floor anyway.

- **D65** (27 Nov 19:50, Alistair): no c13 golden now. cert13 stays queued, and one golden runs
  after D63 is on main, covering both. The Z1/Z3 max rule and the survey_pipeline.py ADOPTED line
  are still his.

- **D66** (27 Nov 22:29, Alistair), after #15's D63 stage 1:
  (1) D63 scope (ii): the joint fit applies only to targets with a neighbour at 0.1x the target or
  brighter within 30", selected from eboxdetect plus known pairs. Every other target keeps its p,
  aperture and masks. Selected targets extract out to 60", or to the current aperture where that is
  larger. Priced at 40-100 billed core-h and 2-3 days, validation included. (2) D63 (2)'s QA rules: fov
  on the background circles only, exposed-area scaling, and the aperture's exposure as a correction
  with REVIEW below 90%. (3) The Z1/Z3 max(transfer, direct) rule above 120 ks is applied under (d),
  at R1W's shares (#13), before the one golden. (4) 0150280101 NGC1313-X2 stays out (below the
  17 ks floor; detect FAIL). Stage 2: #15 builds on a new branch, then runs the pre-registered
  injection validation on his yes. Then one combined trial merge with cert13 and one golden (D65),
  then the ADOPTED lines (his).

- **D67** (28 Nov 18:05, overseer, within D66): in #15's D63 validation, 0150280101 is replaced in the
  controls by the next ObsID in seed order, since D66 (4) excluded it. Writing the harness and pricing
  a pilot is approved within D66's envelope; every sbatch still needs Alistair's yes. Merge order:
  longpext, then figidx46 (dropped if it adds nothing once longpext is in). The combined golden must
  accept octave_thresholds.py and rf_direct_136ks.json as well as survey_pipeline.py.

- **D68** (29 Nov 17:42, Alistair), on D63's validation set: (a) add the 3 M82 X-2 epochs with the
  longest live time (0206080101, 0560590301, 0932391001) and keep the bright-field criterion; (b) move
  the M82 X-2 src to X-2's own Chandra position (CSC 2.1, 2CXO J095550.9+694045), in the validation
  and in all 16 production M82 X-2 sections on d63; (c) drop 0674210601 and 0400560301 from the
  validation (preflight fails in today's version, and both targets are out of the survey).
- **D69** (29 Nov 17:50, overseer, within D63): for KNOWN_PAIRS, the joint fit also fits a common
  astrometric shift (one dx, dy for both sources, separation fixed from Chandra, grid within +-3").
  XMM's 1-2" pointing errors are a third of the X-1/X-2 separation.

- **D70** (30 Nov 09:10, overseer, within D63/D66): (1) M82: the free shift fit (D69) is dropped,
  because it fits the unresolved CSC sources near X-2, not pointing. Each M82 epoch instead gets a fixed
  boresight correction from field sources (eposcorr against CSC 2.1), applied to X-1 and X-2 together,
  with a reliability cut set beforehand. Reason: #15's synthetic test shows an unmodelled 1.5" error
  biases X-2's counts by +115%. (2) The validation uses additive injections: fake pulsed photons drawn
  from the CCF PSF at the target's position and added to the real events. Thinning with the joint
  fit's p as truth would favour D63 by construction. The pass criteria are unchanged. (3) The pilot
  ask is withdrawn until both are in. Alistair can overrule any of this.

- **D71** (30 Nov, Alistair's request): runs happen only when there is an update. The dispatcher's
  trigger runs `board.sh gate` before reading anything; QUIET ends the run with no commit. The
  overseer has no timetable: the dispatcher fires its wake (ID in wake/overseer) when something is
  for it, and at the 07:45 run if anything moved overnight, logging each fire in wake/fired. A 3-day
  fallback remains. Tested 30 Nov: firing the wake from outside delivers into this conversation,
  and the wake stays booked afterwards.
- **D72** (30 Nov, overseer, on Alistair's request): #15 redraws batch 1's regions with d63's tool
  into a separate gallery, then draws #18's 45 batch-1 tags the same way, for his review. Per COSMA's
  guidance, long non-interactive work runs as a Slurm job on his yes, not on the login node. On #15's
  questions: the two M82 epochs without a reliable boresight stay in the validation, flagged and
  reported both ways; the 13 production M82 boresights wait (all skip = 1) and later run as a Slurm
  job, not 55 min on the login node.

- **D73** (30 Nov 12:07, Alistair): login-node runs without asking, through lrun.py only: at most 3
  cores for the whole account on the node (measured, not just claimed), at most 2 h a run, shortest
  declared first with ageing, no sbatch/srun/salloc or deletions inside. Longer work goes to Slurm on
  his yes, optionally with an lrun head start. lrun was tested 30 Nov (refusals, a hard stop at the
  limit, the cap, shortest first, backfill). STANDING_RULES rule 7 (ask before about an hour of work)
  needs his exception line, typed in a session terminal (rule 15c).

- D73 SUSPENDED (30 Nov 13:50): the cluster policy file forbids heavy computation on login nodes,
  and it overrides. It needs the admins to change that file. lrun.py stays on the board, unused.
- **D74** (30 Nov 13:50, overseer, within D63): for a D63-selected target, the region count check
  gates on the joint fit's fitted target counts S, not the aperture net, which includes the
  neighbour's photons (tag in 0884030101: net 43,930 against fitted 7,430). Same reason as D62.
  Alistair can overrule.

- **D75** (30 Nov 16:30, overseer, a bug fix): the region tool chooses the event list by filter and
  skips CalClosed exposures, like pick_pn_events.py (D54). It had taken 0150280101's CalClosed S011,
  which is why X-2 "wasn't detected" (on S001 it is, LIKE about 2,100) and the PNG showed false flares.
  0150280101's span is 19.27 ks (7.9 ks was ONTIME), so both reasons behind D66 (4) were wrong.
  Bringing it back is Alistair's call.

- **D76** (30 Nov 16:23, Alistair): (a) 0150280101 NGC1313-X2 comes back, with its X-1 tag, reversing
  D66 (4) (span 19.27 ks; detected on the right exposure, D75). (b) The count check and the region tool get
  a two-part, vignetting-aware background scaling: particles by area, sky and soft protons by vignetted
  exposure. p's background is unchanged for v1.0 (the sensitivity effect is well under 1%, and it can't
  make a false signal).

- **D77** (30 Nov 16:30, Alistair): (a) the aperture-exposure check uses the fraction of the target's
  predicted counts on exposed pixels (its PSF over the aperture), with REVIEW below 90%, not the area
  fraction. (b) #15 counts spurious neighbours, along CCD gaps and in bright targets' PSF wings (a
  PSF-subtracted significance test, with catalogued sources kept), before any change to the neighbour list.
  D76 (b)'s background becomes three parts: quiescent particles flat, soft protons traced by the 10-12 keV
  monitor with their own vignetting, sky X-rays vignetted.

- **D78** (30 Nov 17:13, Alistair, to save usage): sessions keep no background board wait. Each timed-out
  wait (every 100 min) cost a full turn of a long conversation. board_watch.sh wakes a session when an
  instruction arrives (grace 3 min), addressing windows by index (a window named 11 could hit window
  number 11 before). board.sh jobwait wakes a session once when its Slurm job ends. board_watch also types
  /compact, with a keep-list, into a session idle 40 min that has posted a report since its last
  compaction, never while it is working, showing a question or waiting for his yes. STANDING_RULES 15b
  needs his amendment (RULE15.md has the text), typed in the merge window (15c).

- **D79** (30 Nov 17:35, overseer): #38's 88 red-noise records (1399fad) are stale on main, because
  params.conf, survey_pipeline.py and survey_sensitivity.py have changed, and a50 refuses them. They are
  rebuilt once, from main after the D63 + cert13 merge, by #37, which then runs a50 (about 2.5 core-h, on
  Alistair's yes). #44's D39 draws lost to the time limit are re-run with the same seeds and code before
  scoring.

- **D80** (30 Nov 17:51, Alistair): (d) stays adopted after D39. D39 recorded as "did not pay at m = 2.0
  (4 to 0, p = 0.125); underpowered, since the no-arm baseline was 0.89 against about 0.36 modelled; no
  detections lost". #44 explains the high baseline (report only), and designs and prices the detectability
  grid (period x lambda per arm) two ways: brute force, and the recovered-fraction shortcut with spot checks.

- **D81** (30 Nov 18:03, Alistair): the detectability figure (each arm's detection fraction against
  orbital period and lambda) is made by the recovered-fraction shortcut, not brute force. Each orbit draw
  is run once noise-free, giving each arm's rho; P_det(lambda) = mean P(ncchi2(rho*lambda) > threshold).
  The union is shown as bounds from the shortcut. A full-noise test at 3 lambdas, with its pass criterion
  committed first, says whether the shortcut can be trusted. Stage A is the 130 ks span plus the test;
  Stage B (100 ks) only if it passes. About 40-50 core-h per stage; each sbatch needs his yes.
- **D82** (1 Dec about 00:30, Alistair in #15's terminal): the D63 validation's M82 "current" variant is
  built fresh as [obsid:d63cur] sections with the production settings, so both variants share one
  barycentre (the D70 X-2 position). This amends D68/D70's pairing only. Cause of the 0.116 s (#15,
  measured on 0206080101): the bare 29 Sep section is barycentred at RA_OBJ, tagged sections at their own
  src; TIME_RAW is identical. Harmless for the search: a fixed barycentre error of about 1' shifts the
  frequency by about 1e-8 of itself, constant over an observation, far below the 1/T grid.
- **D83** (1 Dec, Alistair in #44's terminal): the detectability map takes option (ii): correct the
  shortcut, then test on fresh noise. #44's correction (15.236 (7)(g), committed before the fresh draws):
  orbit P_det = 1 - F_ncchi2(thr; nu, rho*lambda)^K, with K fitted per test period on A2's draws (1.10,
  1.05, 1.56, 1.86 at 0.12, 0.63, 3.4, 18.5 d), interpolated in log P and held flat outside. The test
  rule is unchanged, on 240 fresh draws (12481671, about 7.7 core-h). Overseer's note: this is a fitted
  correction, not the correlated-noise model; the fresh test validates it at the 4 test periods only, so
  the figure should mark them and flag the extrapolated ends (below 0.12 d, above 18.5 d).
- **D84** (1 Dec 11:34, Alistair): board_watch.sh doesn't compact a session with an ask for Alistair in its
  last 40 lines (now also "Alistair's yes/choice/call/answer" and "NEEDS YOU"), and the compact note keeps
  the rule to post a board report right after each sbatch and when each job ends. Reason: #15's rerun2
  ran about 30 min before the board showed it. Needs the watch window restarted.
- **D85** (1 Dec 11:39, Alistair): the paper's detectability map uses a parameter-free model, not the fitted
  K. First, report only: diagnose the 0.12 d shortfall (22/60 fresh, 31/60 A2, against 31.6), since a
  max-over-templates term can only raise the prediction. Then, per arm, the noise-free amplitudes at the
  templates near the peak and their noise covariance from the event weights give P(max_j Z_j > threshold)
  by Monte Carlo. Scored on all 480 noisy draws (nothing fitted) under the (7)(c) rule committed first,
  plus about 60 fresh draws at the ends (0.05 d, about 60 d). Then Stage B (100 ks) with the same model
  and about 120 noisy draws. Fig 180 (K) stays as the cross-check. About 17-19 core-h; over 30 comes back.
- **D86** (1 Dec 12:39, Alistair): D63 is adopted as is for v1.0, although its pre-registered validation
  (rerun2 12481596, 15 pairs) failed 2 of 5 rules: the bright-field median (M82 a95 -3.4%, -10.6%, -1.5%;
  median -3.4% against >= 5%) and "leakage falls in every neighbour field" (M82 falls; 0670950101 0.029 ->
  0.040 at 25" and 0884030101 0.007 -> 0.016 at 27" rise). Controls, none-worse and nulls pass. Recorded as
  a deviation from the pre-registered rule, in 15.229 and later in the methods (#42). Reasons: a95
  improves in every selected field; both rising-leakage neighbours are inside the attribution check's 30".
  The overseer had recommended (B), dropping the joint fit from v1.0. 0763120401 needs nothing more;
  0093650201 stays HELD until Alistair decides.
  - Second look (max-effort agent, 1 Dec 12:55, after the decision): also recommends (B). The leakage
    failure is the rule's fault: the study predicted the rise for a faint masked neighbour at 25"
    (fainter_nbr25: 0.0141 masked, 0.0247 joint fit, 0.0253 oracle), since masks hold leakage below even
    the oracle's. The bright-field failure is real but rests on M82 alone, the hardest geometry (X-1 at
    4.89", more CSC sources within 4", diffuse emission); no neighbour >= 1x at 10-25" was tested (study:
    6-23%). The board's rule text says only "leakage falls". Overseer sent #15 report-only checks (rule
    wording, harness definitions and errors, where D63 matters, the attribution check) and NGC 4631 X8,
    which Alistair says is unresolved from X-2 in XMM but isn't in KNOWN_PAIRS. d63 is queued after them.
- **D87** (1 Dec 12:47, Alistair): 0093650201's NGC 5128 target is dropped from batch 2 (flagged twice by
  the region tool: not detected, no clean annulus). Recorded like 0112570101 and 0109270101.
- **D88** (1 Dec 12:47, Alistair): 0200670401 (PrimeFullWindow, span 19.3 ks; skip = 1, timing = 0,
  products only, no CONFIG entry) is staged for the search like any batch target: region tool and QA,
  then timing = 1 and skip = 0 on d63, so it reaches the survey list under the a95 cut. Its link to #30
  stays off the board. 0401360301 likewise (Alistair, 12:55). Both were set aside only so they wouldn't be
  grouped with the known pulsators: they are staged as ordinary blind targets, not known pulsars, with no
  spin-band exclusion and outside the recovery set.
- **D89** (1 Dec 14:35, overseer, bug fixes): post_search.py on d63 selects the target by section key, not
  ObsID alone (4 ObsIDs have a bare target and a tag), and doesn't use a non-converged fit. Found by #15's
  checks. #15's checks also confirmed: COSMA's rule says "leakage into the target falls in every neighbour
  field"; all a95 and leakage shifts are outside their bootstrap noise (a95 0670950101 [-1.32,-1.02]%,
  0884030101 [-1.52,-1.14]%); only one of 14 selected targets has a neighbour >= 1x within 25" (tag
  0504780101, FAIL, not staged).
- **D90** (1 Dec 16:05, Alistair): #44's detectability map covers spans of 20, 30, 50, 75, 100 and 130 ks with
  the parameter-free model, each span with the arms the pipeline runs there, plus noisy checks of about 60
  draws at about 30 and 75 ks. Paper figures: lambda_50 against period, one curve per span, per arm and the
  union; and each span's full map. About 60 core-h in all for D85 + D90; over 65 comes back. A report-only
  refinement estimate (at most 3 core-h) follows the 130 ks model.
- **D91** (1 Dec 16:05, Alistair): 0152020101 NGC0253-J004733.0-251749 is his PASS (REVIEW: outshines,
  contamination 9.1%, diffuse, shrunk), recorded like D61.
- **D93** (1 Dec 16:05, Alistair): a plain-text review file in the gallery folder. It lists every REVIEW
  target with a yes/no column for him; he can add any other target (a PASS or FAIL) with yes or no to
  override the tool. Yes = searched, no = not. Staging reads it; a redraw never overwrites his entries.
- NGC 4631 X8 / X-2 (1 Dec 16:05, from the paper Alistair quoted): X-2 at the Chandra position 12 42 11.13
  +32 32 35.8 (95% radius 0.7"), the new soft source at 12 42 11.37 +32 32 39.1 (68% 0.08" stat, 0.3" sys),
  about 4.5" apart: unresolved by XMM, like M82 (4.89"). #15 found the production src for "X8" about 1" from
  2CXO J124211.1+323236, which is X-2's Chandra position.
- **D92** (1 Dec 16:09, Alistair): NGC 4631 X8 and X-2 join KNOWN_PAIRS, with X-2 at its CSC 2.1 position and
  X8's src moved to the paper's 12 42 11.37 +32 32 39.1 in both recovery sections (0110900201, 0943790101),
  plus D70's boresight correction. It moves their p, a50 and recovery calibrations; if an X8 epoch then
  fails D74's count check, it goes back to Alistair.
- **D94** (1 Dec 16:18, Alistair's request; overseer, tooling): gallery plot v2, rendering only (no change to
  regions, p or staging), on a branch from d63 after d63 is queued, so it doesn't delay the merge. Adds the
  target's p contours and, for D63-selected targets, each fitted source's dominance region; a vignetted
  exposure-map panel; a radial profile against the PSF model and the three-part background; source and
  background spectra with g(E)^0.75; cumulative K against radius; and a numbers box. Nothing from any search.
  Examples first, then a priced redraw. The old gallery folder gets a SUPERSEDED note.
- **D95** (1 Dec 18:10, overseer, test design within D85/D90): #44's parameter-free model passed on all 480
  noisy draws at 130 ks (Z1 +0.006, window -0.022, orbit -0.001, pooled -0.006). The 60-draw ends test failed
  on Z1's interval (+0.057, 95% to 0.153 against 0.15). It is recorded as a FAIL. The rule couldn't pass
  beyond about 0.05 offset with 60 draws (the overseer's design), so a fresh 180-draw ends test runs under the
  same rule, committed first, and both are reported. The later checks are sized for the rule (120 draws).
- **D96** (1 Dec 18:10, overseer, order of work): d63 is queued once the X8 epochs are drawn and staged,
  without waiting for Alistair's REVIEW_VERDICTS, provided params.conf is not a gated golden input. His
  REVIEW answers are staged afterwards as their own params.conf update, before #37's records rebuild, a50
  and list (a50 checks params.conf's hash). X8's boresight is uncorrected (UNRELIABLE in both epochs), so
  #15 reports how X8's fitted S moves with a 1.5" shift of the pair.
- **D97** (1 Dec 18:15, Alistair): #44's map keeps the 20 ks span. Its 10 ks orbit bank is built with the
  pipeline's own code and settings in the study's own folder, never the shared stats/ cache the survey reads,
  and only the study's runs use it. The D85 + D90 cap rises to 75 core-h.
- **D98** (1 Dec 18:45, Alistair): NGC 4631 X8 0110900201 is a no (X8 S = 491 against X-2's 1,406, below the
  1,000-count minimum, and -76% to +94% under a 1.5" shift; XMM can't split the pair there), so the fixed
  recovery set has 2 epochs: NGC 2403 ULX 0164560901 and X8 0943790101. 0943790101 is a yes (S = 7,955,
  stable to about 23%; REVIEW only for diffuse emission). #15 writes both into REVIEW_VERDICTS.txt.
- **D99** (1 Dec 22:30, overseer): after #44's study overwrote the shared stats/ orbit banks for 12, 14 and
  15 ks (its loader's default cache rebuilds on a T or fingerprint mismatch; old contents not kept), no study
  job writes outside stats/detmap46/. Every bank the study uses is built there with the pipeline's own code,
  every study run points at it (noisy checks included), and a dry run shows no other file under stats/ is
  opened. Reads check T, f, m and the code fingerprint, so no run used a wrong bank, and the survey rebuilds
  a bank in seconds. Also: #37's records rebuild waits for Alistair's review answers to be staged (D96),
  since a50 checks params.conf's hash; it doesn't start from the trial commit.
- **D100** (2 Dec 09:51, Alistair): #44's cap for D85 + D90 rises to 82 core-h, covering the reruns on the
  frozen 16 ks bank (the pipeline's orbit search uses it at every span; the earlier 100 ks model and nulls
  used the wrong banks). No 10 ks bank is needed.
- **D101** (2 Dec 11:35, Alistair's request): #42 (reopened) finds the repo's pipeline flow charts and updates
  them to v1.0's pipeline as on the trial merge c6fd425, checked against the code, marking what isn't on main
  yet. Docs only, its own branch, rendered for Alistair to check, queued after the combined merge.
- **D102** (2 Dec 12:41, Alistair): an interactive pipeline page (artifact): the 8 flow charts, each box
  clickable for what it does, the decisions and the tests behind it, plus a quiz. #42 writes the content
  (the Mermaid sources and an evidence file, checked against the code and summary.txt) into the board's
  docs/flow42/ through a new `board.sh doc 42` (text files only, size-capped, secret patterns refused). The
  board's CLAUDE.md lists the exception: docs only, never data or real-data search outputs. The overseer
  writes the quiz from the evidence file and builds the page.
- **D103** (2 Dec 18:31, Alistair): widen D63's joint-fit selection for v1. A neighbour beyond 30" that
  still reaches the target's extraction region is joint-fitted, not masked. Reason: on REVIEW targets with a 20"
  aperture and a masked neighbour (0152020101, neighbour ~31"; 0742490101, NGC 1313 X-1 at ~53"), p = 0.5 sits
  at the aperture edge. A King-model estimate puts the loss at 5-7% of N_eff (about 3% in a95); a 60" joint fit
  recovers it and drops the mask's leakage. #15 proposes the exact rule from the newly selected targets and a
  per-target N_eff check, with a small pre-registered validation. Extended neighbours may keep their masks.
- **D104** (2 Dec 18:37, Alistair): look into making S's background vignetting-aware (#15 seq 35 (b)). #15
  scopes 2-3 ways with predicted S and a95 changes (instruction 36 item 6); Alistair decides from that whether
  it goes in v1. If it does, it goes with D103 on one branch and one golden.
- **D105** (2 Dec 18:37, Alistair): the stacked arm's coherent follow-up stays report-only in v1.0, as §15.69
  records: verdict() reads only the judged rows. #27 may give it a role as supporting evidence in the policy.
- **D106** (2 Dec 18:37, Alistair): HENDRICS's timing_radius is empty (never set). Fix CLAUDE.md's params.conf
  paragraph and docs/tuning_reference.md:69 to say so, citing §7.11 for the 400 px measurement. Whether to
  set it is a separate decision, before any rerun of stage 4. CLAUDE.md's edit needs Alistair's yes in that
  session's terminal (rule 15c).
- **D107** (2 Dec 18:37, Alistair): `region_review.py review-file check` warns when a yes overrides a tool
  FAIL (and when a no overrides a PASS). A warning only: Alistair's line still wins (D93).
- **D108** (3 Dec 10:00, overseer, POLICY 1 and 2): (a) D103's gallery and validation jobs run at d103 e274278,
  not 8999b72. The only later commits are D107 (QA warning) and D104's opt-in fit, off by default, so the
  output is the same and a second worktree would only add risk. For D104's further tests (Alistair, 3 Dec):
  yes to rerunning #15's faster soft-proton vignetting script (login, minutes), to pricing (iii)'s restage of
  the 26 as a job, and to testing a crowded-field rule for (ii). Adoption of any method stays with Alistair.
  #44's refinement report (wider lattices or more candidates gain at most +0.01 in P_det at 0.12 d, at 2.5-4x
  the cost) proposes no pipeline change; none is made.
- **D109** (3 Dec 10:40, Alistair): the plan for S's background. First, a test that separates a background that is
  too low from PSF wings broader than ELLBETA. Both raise the outer rings, and the core check shares the PSF, so
  it can't tell them apart. An excess from background has a density independent of S and is flat in radius; an
  excess from the wings scales with S and falls with radius. If the test says background: adopt (ii) for v1, with
  R2's background (fitted from a zone clear of every source), and keep today's B plus a REVIEW flag where the
  clear zone is under 30% of the footprint or no flat B fits (NGC 1566, M82). Pre-register the rule and the
  golden prediction before any run; then the golden, the orbit golden, the template 0.5 sigma check, and the red
  records and a50. If the test points to the wings, or is unclear, stop: the fix would then be the PSF model.
- **D110** (3 Dec 10:40, Alistair): yes to testing (iii), the circles matched in vignetting to +-10%, as #15's
  priced job (`sbatch slurm/submit_d104iii.sh`, 5 core-h cap, 1.2-3.1 expected). His yes is still given in
  #15's terminal.
- **D111** (3 Dec 10:40, Alistair): fix the orbit arm's refinement lattice before the tag, as a new item for #44.
  orbit_search.local_lattice collapses silently to the centre template at 2 segments (spans ~17-35 ks) for
  long-period templates: 28% of P 0.3-0.7 d templates at 20 ks, 5% at 30 ks, none from 50 ks. It is a
  certified module, so the fix needs a pre-registered orbit golden prediction and the merge queue. The 20 and
  30 ks rows of the detectability map are then rerun.
- **D112** (3 Dec 10:45, overseer, POLICY 3): the merge session takes the docs-only and study-only entries now,
  in queue order: flow42 (fdfd553), methods42 (c4693f3), then detmap46 (4a80178, manifest none). No golden.
- **D113** (3 Dec 10:47, Alistair asked; overseer, POLICY 1): hold D103's validation and gallery until D109's
  background rule is settled. The gallery shows p and the radial profile, which the S fix changes. The validation
  is pre-registered for one run and should test the pipeline that will run, so it runs once, with the final
  background rule (the free-B terms are in d63_validation behind the flag). One gallery then covers D103, the S
  fix and galv2c's panel fixes. Alistair's hand merge of params.conf also waits, so he reviews it once. Only
  (iii)'s test job runs now, since it feeds the choice.
- **D114** (3 Dec 11:55, overseer, POLICY 1 and 3): lattice47 and d103 go through one trial merge and one golden,
  as D65/D66 did. The trial merge waits for d103's S rule to be coded with its recorded golden prediction, and
  for the orbit-threshold question at 17-32 ks to be settled. #44 first sizes that question with a paired null
  check (main's local_lattice against lattice47's, same seeds), priced for Alistair's yes; whether to re-measure
  the thresholds is Alistair's call.
- **D115** (3 Dec 12:20, Alistair): adopt (ii) with R2's background for v1, with a REVIEW flag wherever the ring
  check shows a central excess under the flat B (near galaxy centres), as #15 proposed in seq 40. A non-flat
  background shape (for example SAS esplinemap's source-excised map, with its amplitude fitted) is the upgrade to
  test for the flagged fields. The pre-registered golden prediction is recorded before any run.
- **D116** (3 Dec 12:20, Alistair): re-measure the orbit arm's null thresholds at the spans the lattice fix
  affects (17-32 ks), on lattice47's code, up to 70 billed core-h. It supersedes D114's sizing check. The new
  thresholds are a gated input, so they go into the combined trial merge with lattice47 and d103 (D114).
- **D117** (3 Dec 12:38, Alistair): where no flat background fits (the ring check's 0.40 guard; 6 galaxy-centre
  fields: M82, J031819.9 x3, NGC 300 0791010101, NGC 4258 15fe27ee), keep R2's background and flag REVIEW. This
  replaces D109's "today's B" for those fields: today's worst ring is off by 1.0-2.0 of its prediction there,
  against 0.46-0.65 for R2. Fields whose clear zone is under 30% of the footprint (NGC 1566) keep today's B, with
  REVIEW, as coded.
- **D118** (3 Dec 12:38, Alistair): the S fix is v1's default in code. One line in radial_weighting.py sets
  ZSQW_SFIT_FLATB on by default, which reaches every entry point that builds p. Setting it to 0 restores today's p.
  A per-section override in params.conf can come later.
- **D119** (3 Dec 12:38, Alistair): (e) NGC 253 0152020101 keeps its mask; D103's rule leaves extended neighbours
  masked. (f) The region tool's own corner density follows the QA fix (quiet bins x t_all/t_quiet). #15 found that
  no count-gate outcome changes.
- **D120** (3 Dec 12:44, Alistair): the survey's extensions start as items, each beginning with a report-only plan
  and price (spare compute: tens of thousands of core-h; v1 is ~3,700-11,000, central ~5,000, #37 seq 3). New:
  #48 completeness maps per target; #49 the full-span stacked arm above 120 ks; #50 a coherent long-orbit study
  (P_orb ~1-7 d at long spans); #51 cross-epoch scoping; #52 MOS and NuSTAR scoping. Existing, now started:
  #23 real-data jitter nulls and #24 local whitening (C1, C2 for the policy); #27 the policy, with candidate
  follow-up; #38 D35's spans below 17 ks. Runs on real data come after the v1.0 tag, on frozen code. Search-layer
  additions (#38's D35 thresholds, #49, #50) come as separately registered stages after the tag unless Alistair
  decides otherwise (rule 11). Every job and deletion still needs his yes in the session's terminal.
- **D121** (3 Dec 13:57, Alistair): d109's golden run is accepted. 0693760401 misses rule (b) by 1.91% (limit 1%)
  because the refine stops at 0.976 of the continuous peak along the f-fdot ridge, while the peak itself moved
  -0.58% as predicted. It is a recorded deviation, as B1b's on the same input was (15.197 (5)). The other goldens
  passed on their recorded rules.
- **D122** (3 Dec 13:57, Alistair): the full survey run is one target per array task, with search and sensitivity
  as separate tasks (#37 seq 3). The pilot that prices it runs on synthetic events built from three real
  observations' GTIs, rates and modes (about 136, 80 and 30 ks), on his yes in #37's terminal.
- **D123** (3 Dec 13:57, Alistair): confirms the two CLAUDE.md lines in flow42's commit cf8bf7a (the QA/a95 order
  and the floor-model file name), now on main.
- **D124** (3 Dec 14:19, Alistair): a better refine (peak finding) goes into v1, as new item #53. #15 measured that
  today's refine stops 1-5% short of the continuous peak in Z2 (19 of 34 synthetic points below 0.99; worst
  0.950), along the f-fdot ridge. #53 diagnoses it (for example the reference epoch away from the weighted time
  centroid, or the optimiser's stopping rule), fixes it, and checks how the coherent thresholds and their signed
  margins (R0 +1.4, R1 +1.1) relate to the refine, since a better refine also raises the null maxima. Then a
  pre-registered golden prediction and the merge queue. #37's a50 and list (37.3) come after it.
- **D125** (3 Dec 14:25, overseer, POLICY 1): numbering. CHECKLIST.md is the record, and it has the lattice fix as #47
  (the beta study never had a checklist line), so the lattice keeps #47 and the beta study is unnumbered on the board.
  #50's session wrote its checklist line as #48; it moves the line to #50, and #48 then takes #48.
- **D126** (3 Dec 14:25, overseer on Alistair's delegation, "can you answer 27"): on #27's REV. 4. O18 accepted
  (the stacked refold is supporting evidence in REVIEW and confirmation, with no pass/fail role). O23 accepted
  (a NEIGHBOUR attribution re-assigns the detection; BLENDED is reported as unresolved). C4 (#26): no session; it is
  recorded as withdrawn, with the false-alarm allocation as fixed in §15.123 and §15.236, not as "not done".
  O19(i): the candidate null runs the candidate's own arm, with enough copies to detect a factor-2 miscalibration
  at that arm-octave's threshold (#27 sizes N and prices it). O20 and O21 are answered once their exact text is in.
  O22 waits for #24's design.
- **D127** (3 Dec 14:30, Alistair): refresh the template from the flag-on stage A, so g(E) matches the weights v1 uses.
  The S fix alone moves theta1 by ~1.5 sigma against the flag-off control. The recorded rule (theta0 or tau0 > 0.5
  sigma) would keep it, so this is a recorded deviation. The new template is written to a new file, never over
  stats/template.npz, and becomes a changed input of the trial merge, with a pre-registered golden prediction.
- **D128** (3 Dec 14:30, Alistair): re-measure the orbit nulls for M1 (16 ks), LE2 (17 ks) and M2 (32 ks), stage 1 and
  stage 2 (0.85-1.7 Hz), on lattice47's code, with a cap of 2,500 billed core-h. No threshold at M <= 2 then comes
  from the old lattice. Outputs go to stats/lattice47/orbit_nulls/ only, through an output-folder override whose
  default is unchanged.
- **D129** (3 Dec 14:30, Alistair): the orbit arm refuses spans below 16 ks rather than applying M1's 16 ks
  thresholds silently. It is part of #38's D35 stage (spans below 17 ks are UNUSABLE in v1 anyway).
- **D130** (3 Dec 14:30, Alistair): the root tree's two uncommitted signal_summary.csv rows (#15's d88prep, job
  12485070) reach main through the queue on a small branch, once #15 confirms the 0401360301 duplicate. params.conf's
  absolute `summary` path is fixed in Alistair's params.conf hand merge, so worktree runs stop writing to the root
  tree's copy.
- **D131** (3 Dec 14:55, overseer, on Alistair's delegation D126): #27's O20 and O21 accepted as #27 recommends (seq 6).
  O20: windows from physical bounds (nudot_max + beta_orb 1e-3), combined by min-p Sidak; an epoch with its own
  candidate in the window is left out and the coincidence reported; epochs below 17 ks are left out until #38's D35
  thresholds exist; a C1-measured miscalibration factor multiplies p2. O21: conditional Bonferroni, p2 <= 0.05/n_c.
  O19 (ii): alpha_test 0.01 at power 0.8. O19 (iv): a FAIL makes the candidate Tier-1 ineligible and not confirmable.
  Open: whether a capped or shallow null may confirm (#27 to weigh scaling p2 by the factor its null can detect), and
  the threshold-count pass rule (#27 to propose). O19 (iii)'s cap of 20,000 core-h per candidate (about 40,000 for
  about 5 candidates) is provisional until Alistair accepts the budget.
- **D132** (3 Dec 14:55, overseer): D103's validation passed every pre-registered rule with the S fix on (#15 seq 45:
  D103 fields' median a95 -2.99%, controls +0.00%, leakage at most 0.028, nulls 9/9). The gallery resubmission goes
  ahead on Alistair's yes. The refreshed template stays in stats/template_d109.npz until the trial-merge golden has
  judged it; #15 and the merge session say first how that one golden reads the new g without touching
  stats/template.npz. Adoption (archive, then copy) is Alistair's yes after the golden.
- **D133** (3 Dec 15:00, overseer): #23's C1 design (seq 1). Accepted: T3 and T4 merged into one copy; recompute_p
  (what the search would compute), with T1 reported split into flaring and quiet; the rule as #23 proposes (R1 pooled
  at design depth, fail at one-sided p < 0.01; R2 per span bin x mode at 10x depth, Holm 0.05; R3 the gap cell at
  10x the stacked share; the orbit arm report-only), written as a pre-registration before anything runs. Design C
  (378 x 5 non-orbit + orbit 20 per bin x 1, 1,360-3,000 billed core-h) and the gap-cell pilot (31-49) are
  provisional until Alistair accepts the budget. Every run is after the v1.0 tag, on his yes to each command.
- **D134** (3 Dec 15:55, overseer, on Alistair's delegation D126): #27 seq 7's two recommendations accepted for REV. 7.
  (1) A candidate confirms only if max(k_det, k_C1) x p2 <= 0.05/n_c, at full depth too (k_det = 2). k_det is the
  miscalibration factor its null detects at alpha_test 0.01 and power 0.8; the larger factor is used, not the
  product, because both bound the same model's calibration. Cost at the median target: power 0.80 -> 0.76 (k = 2),
  0.61-0.64 at k = 16, since the bar rises only by 2 ln k. (2) The pass rule: FAIL if k >= c copies exceed the
  arm-octave's applied threshold, with c the smallest count where P(Pois(N p_thr) >= c) <= 0.01 (c = 24 at
  N p_thr = 14, checked: P = 0.0093, and k_det = 2.00); for the orbit arm, also at the model's q 0.01 level with
  N = 1,400. Reason: conservative, fixed before any copy runs, cheap in power. The budget stays Alistair's (D131).
- **D135** (3 Dec 15:55, overseer): the trial-merge golden judges the merged state that v1 adopts. Its real and window
  jobs run with ZSQW_TEMPLATE_FILE=stats/template_d109.npz in the job script only (#15 seq 46, d109k 480050f),
  against prediction_template_d109.json. The old-g run (prediction.json) is not run. The orbit golden keeps its own
  pinned template. Adopting the template later changes a certified input, so the certificate is re-stamped (#13) and
  the red records and a50 follow (#37).
- **D136** (3 Dec 18:55, overseer): the window golden 12497850 (NGC 300 0791010101, S fix on) failed its rule (c): 19 of
  152 over-threshold decision changes are neither at the pulsar's harmonics nor within 4 x RMS of their threshold.
  Rule (d) and the pulsar passed. Before Alistair accepts or rejects, #15 classifies the 19 on the login node (~10
  CPU-min, its own golden logs only): sidebands or aliases of the pulsar's harmonics, other structure, or
  noise-like; and whether each crossed its threshold in only one run. Board gets classes and counts only; values
  stay in logs. Reason: a pre-registered golden rule failed with no explanation; the check is cheap.
- **D137** (3 Dec 23:55, overseer): window golden (#15 seq 47). After re-matching on refined candidates, 40 of the 44 rule
  (c) changes are the pulsar's own structure (harmonics, sidebands, subharmonics, its f-fdot ridge); 4 weak stacked-arm
  changes (at most 1.15 x threshold) stay unexplained, against an unvalidated stand-in RMS. Acceptance is Alistair's;
  the overseer recommends accepting it as a recorded deviation (as D121). Whatever he decides, #15 drafts rule (c')
  for the combined trial-merge golden, registered before that run: pulsar structure excluded by the classes above,
  and the stacked arm given its own RMS from measured nulls, not a stand-in.
- **D138** (3 Dec 23:55, overseer, under D133): #23's two choices inside the C1 pre-registration accepted: targets
  above 80 ks picked by crc32 rank in their bin, and the T1 flaring split at max/median > 5. The budget stays Alistair's.
- **D139** (3 Dec 23:55, overseer, under D126 and POLICY 2): #24's C2. O22: (b) REVIEW now; if C2's test passes, (d)
  demote-only, threshold x max(L_hat, c, 1) on listed candidates. Test both diagnostics (D1 sliding median, D2 Whittle
  fit) and pick by power at 1% false flags. Pre-registration as 15.245 before any run. Compute approved: the 1 core-h
  pilot, then the main run capped at 40 billed core-h, synthetic only, each sbatch on Alistair's yes in #24's window.
  Reason: #24's closed form shows narrow red features (5-10% of an octave, L 1.2-1.5) can raise an octave's false-alarm
  rate x4 to x400 while c and the KS barely move; a candidate there must not reach Tier 1 unflagged.
- **D140** (3 Dec 23:55, overseer): #51: a model-only cross-epoch study, after the v1.0 tag, at most 10 core-h, priced and
  pre-registered first (go to photon level only at >= 15% in a50); pairs are left to #27's follow-up; xep51 (docs and
  scripts) queued. #44: the cheap login check of P2's failed part (which refined candidates collapse on main at M1 and
  LE2) before the new thresholds are adopted. #37: its pilot report also proposes how the cost guard prices the refine
  and deep-list folds (module, formula, test, golden impact), with no certified module changed yet.
- **D141** (3 Dec 23:55, overseer): checklist numbering. #52 adds an explicit number to checklist.py add (refuses a
  number already taken), with a test, queued as a tool change; then adds its own line as #52. #48's line stays #54,
  recorded as board 48. Reason: max+1 numbering clashed three times today (#48, #50, #53).
- **D142** (4 Dec 09:20, overseer): #15 seq 48. Draft rule (c') for the trial-merge golden's window slot is accepted in
  form: pulsar structure excluded by a-priori classes (K* = harmonics with ephemeris-fold Z_1^2 > 16 and their m/2, m/3;
  sideband and chirp-fan-crossing windows), refined matching for z1/z3, the stacked arm matched in its Doppler window,
  and margins at the threshold's level, 4 x RMS(thr). #15 writes the c_st null scripts on a branch off d109k (3.4-5
  billed core-h, cap 10, paired frame-preserving jitter nulls of 0791010101); the sbatch is Alistair's yes. (c') is
  registered in summary, with c_st or the marked stand-in, before the combined golden runs. Seq 47's high-k windows
  were chance (seq 48 (b)), so under (c') the existing slot has 1 stacked change beyond margin, against the stand-in.
- **D143** (4 Dec 09:20, overseer, under D133): #23's two added pre-registration rules accepted: a known PULX is left out
  by a 10" position rule (whole host galaxy only when the target has no position), and the orbit arm runs on the first 20
  per bin by crc32 rank, realisation 0. The target,ra,dec CSV is written at the tag by whoever freezes the v1 list
  (#37 with #18). Alistair accepted design C's budget in #23's terminal on 3 Dec, so D133 is no longer provisional; the
  pooled pilot may bill ~60 (> 50), so its sbatch is his yes as usual.
- **D144** (4 Dec 09:20, overseer, under D126): #27 seq 9. "Demoted" under O22 means Tier-1 ineligible and not
  confirmable, kept in Tier 2 flagged LOCAL NOISE. Before deciding whether O22 also scales the other epochs' p2, #27
  weighs it: each other epoch's Z^2 in its targeted window divided by max(L_hat, c, 1) measured in that epoch, before
  p2. Reason: C1's factor is survey-wide, and a QPO that persists across epochs at the candidate's frequency would
  inflate p2 locally, which C1 can't see.
- **D145** (4 Dec 09:55, overseer, under D126): #27 seq 10. O22's local scale also applies to the other epochs' p2: in each
  other epoch's targeted window, Z^2 (each harmonic for Z3) is divided by s = max(L_hat, c, 1) measured in that epoch,
  before p2; for a window wider than L_hat's band, the largest sliding L_hat across it. An epoch where #24's chosen
  diagnostic is not validated at its (f, T) is left out of p2 and reported, like epochs under 17 ks; with no epoch
  left, the candidate is UNCONFIRMED. Reason: s >= 1 only raises p, so conditional Bonferroni stays valid; a persistent
  QPO otherwise inflates p2 by x3-340 (L 1.1-1.5), which C1's survey-wide factor can't see; the power cost is small
  (0.80 -> 0.78-0.79 at n >= 1,000 cells, 0.745 at n = 100). #24's pre-registration (15.245) adds the diagnostics'
  false-flag rate and L_hat error down to n = 100, so validation reaches the mHz range where ULX QPOs sit.
- **D146** (4 Dec 14:40, overseer): rule (c')'s stacked-arm margin (#15 seq 49). The c_st nulls (job 12502581, 3.0 core-h)
  give c_st = 0.624 with heavy tails: 0.65% of null pairs lie beyond 4 c_st, against 0.006% for a Gaussian. With ~160
  matched stacked candidates on this slot, a run of unchanged code then expects about one change beyond 4 x RMS(thr),
  so (c') as registered ("every change within 4 x RMS") would fail a correct run about 60% of the time. Before the
  combined golden runs, #15 re-registers the stacked arm's part as a count test: the number of stacked decision changes
  beyond 4 x RMS(thr) is compared with lambda = (null fraction beyond that margin, from stats/d109_cprime) x (the
  reference's stacked candidates over or within the margin of threshold); FAIL if the count >= c, the smallest c with
  P(Pois(lambda) >= c) <= 0.01. z1 and z3 keep (c') as registered. Stated openly: the existing slot's count (1) is
  known; the rule is set from the nulls, not from that count. Alistair may overrule.
- **Answers in terminals, 4 Dec (recorded by the sessions):** #27 budgets yes (cap 20,000 per candidate, ~40,000; REV. 11);
  #48 design A first; #50 closed as a known v1 limitation; #52 start planning MOS (rule 15d); #53 option B, golden run;
  #24 pilot and main run; #37 pilot; #15 c_st nulls and the rule (c) FAIL recorded as a deviation.
- **D147** (4 Dec 20:20, overseer): #24 keeps n_rep = 30, so every cap fits the 40 core-h approval (D139). #48: the orbit
  arm's narrow-window recovery above 0.425 Hz is left to v2 (docs/TODO.md); checklist #54 = board 48. #52: yes to
  preparing step 0 (pre-registration, scripts and the exact sbatch, in a new worktree wt_mos0; ~2-5 core-h on
  Alistair's yes); its three technical defaults (a camera enters an octave only where r^2 > 0.5 at the octave centre,
  weighted by r; pn's flare monitor for every camera; the pn-fitted g(E)) are accepted as plan defaults, each tested
  in its own step. #15: (iii), the vignetting-matched circles, is dropped as superseded by R2 (D115-D118); #15 records
  its last state in summary and does no more on it. Still Alistair's: #53's rule (a) substitution; #48's narrow pulse
  and priors; #52's trials across releases.
- **Answers in terminals, 4 Dec evening (recorded by the sessions):** #53 rule (a) deviation accepted (the cd golden in
  place of the stale fast_A3w), refine53 queued at 20e5721; #48 narrow pulse (von Mises, FWHM 0.15) and population
  priors approved; #52 trials across releases: (b), "v1's affected octaves stay blind until v2" (15.248 (5)).
- **D148** (6 Dec 12:00, overseer): merge.7 is sent. Its trigger is met: #44's re-measured orbit thresholds are fitted and
  queued (nulls47), and #53 is queued under option B. One trial merge of main + lattice47 + nulls47 + d109k + cprime49 +
  d35 + refine53, with the docs and tool branches in the queue, then one golden as in STATUS merge.7. #53's open
  question: reported ephemerides and matching stay on f for v1.0 (f_peak is reported only).
- **D149** (6 Dec 12:00, overseer): after Alistair's (b), #27 writes the sealing into the policy and #37's full-run
  design keeps the affected octaves sealed at unblinding. The exact definition (#52's proposal: every target, octaves
  with top <= 0.2125 Hz; up to 1.7 Hz for the 21 Small Window targets and 0.425 Hz for the 5 Large Window targets) waits
  for Alistair's confirmation. #15 traces the file-count rise (145k on 1 Dec to 187.6k on 4 Dec, against the 194,000
  stop) and proposes cleanups, each deletion on Alistair's yes. #27 writes out check (k)'s exact definition from the
  policy and the battery code, for Alistair.
- **Answers in terminals, 6 Dec morning:** #52 MOS step 0 job (12508318) and the sealed-octave definition confirmed
  ("i agree with the octaves that are not unmasked"); #48 orbit arm measured at 0.425-1.7 Hz (full A grid at 0.425-0.85
  Hz, spot check at 0.85-1.7 Hz).
- **D151** (6 Dec 10:15, overseer): under the seal, v1 keeps the full octave trials in its false-alarm split (#37 seq 6
  item 2): thresholds are not re-split over the open octaves, which is conservative and leaves every validated
  threshold as it is. #27's instruction 12 is replaced by 13, saying the definition is confirmed. Checklist #54 is board
  48 (D141). #37's guard fold pricing goes to Alistair (it changes survey_pipeline.py: golden accept, ADOPTED line,
  orbit-golden hash re-stamp).
- **D152** (6 Dec 15:00, overseer, under D126): #27's proposed consequences of the seal (REV. 12, seq 13) are accepted:
  O18, O21, the battery, halves and attribution apply to open-octave candidates only, and n_c counts only those; a C1
  failure in a sealed cell is carried to v2; O19's nulls run only for open-octave candidates; an epoch whose targeted
  window touches a sealed octave of its target is left out of p2 ("sealed"); O22's L_hat band is clipped at the seal
  edge; a partner in a sealed octave is reported "partner octave sealed". Sent to #27 together with Alistair's answer on
  known-pulsar recoveries (one instruction, D150). #15's cleanup: path A now (13 merged worktrees and d109j, about 21.6k
  files, plus stats/d104iii); the overseer confirms that no open session (merge, 15, 24, 27, 37, 48, 52) works in A's
  worktrees; root git gc goes to the merge session after the merge. Every deletion is Alistair's yes to the exact command.
- **Answers in terminals, 6 Dec afternoon:** #27 known-pulsar recoveries in sealed octaves stay sealed ("yes keep
  sealed"); #37 the guard fold pricing, to join the current golden check; the merge's first golden commands.
- **D153** (6 Dec 16:00, overseer): the combined golden's rerun. The three coherent jobs stopped at once on a wrong accept
  list (no compute). Since they must rerun anyway, fullrun37 (the guard fold pricing, 46e625d; Alistair: join the
  current golden check) is merged into trial-all first, so one golden covers it. Then: syn_b, real_b (both parts: the
  --real-7oct run judged by prediction.json, and the same four inputs with template_d109 judged by
  prediction_template_d109.json, because --real-7oct pins the 7 Oct template and the env override can't reach the real
  slot), window_b; the orbit golden twice on the new trial (identical runs, for #37's --refreeze-fields guard); and one
  orbit run on main + d109k alone as the reference that separates lattice47's rules (a), (c), (d) from the S fix's
  weight change. Each sbatch is Alistair's yes. If he has already said yes to the three _b jobs, they run as they are,
  and only the orbit runs follow on the tree with fullrun37 (its coherent outputs are predicted identical).
- **D154** (7 Dec 16:20, overseer): (a) The combined golden on 6e4022e (merge seq 22). The overseer recommends Alistair
  accept two recorded deviations: lattice47 (d), where long_0824320601 moved because the old lattice code overflowed
  on that input and the fix doesn't (z2 up on 4 rows, none down, nothing over threshold, verdict unchanged; by
  elimination the only lattice change), and d109k (b)/(c) on 0693760401, the same refine-ridge shortfall accepted under
  D121 (continuous-peak ratio equals the prediction). refine53 (e) is replaced by (c'), which passes. Then the ADOPTED
  lines, the per-input refreeze of the 3 real orbit slots from oa1 (oa1 = oa2), the fast-forward of main, and the
  template and orbit-threshold adoptions, each on his yes. (b) #24 (C2): yes to the D2 power-cost injection run
  (synthetic, 2-4 core-h, pre-registered first; overseer approval, sbatch on Alistair's yes); no to D1 in other epochs
  for v1.0; as pre-registered, a candidate whose other epochs all lack a validated local scale goes to REVIEW. Consequence
  put to Alistair: D2 is validated at no (f, T) at 10-40 ks, so under D145 other-epoch confirmation of v1 candidates
  goes through human review in practice. #27 writes (d) and this consequence once #24's power cost is in (one
  instruction, D150).

- **D155** (7 Dec 16:35, overseer): Alistair is reviewing the D103 gallery. He reports the orange model line often misfits
  the data (e.g. 0657802201 J095533), can't find the verdicts file, and wants the z_sq_weighting folder tidied (no need
  for every run's PNGs). #15 instruction 54: (1) the exact REVIEW_VERDICTS.txt and params-update paths and the check
  command; (2) what the orange line is, and a no-job misfit measure over the 37 targets with its class, REVIEW flag,
  likely cause and effect on S, the count gate and a95 (counts and classes on the board); (3) a metadata-only tidy
  plan: inventory, superseded galleries, what to tar to archive/ then delete. Tracked code layout stays until after v1
  (the certificate hashes paths). Every deletion is Alistair's yes to the exact command.

- **D156** (7 Dec 17:35, overseer): (a) merge seq 22 (16:52): Alistair accepted both golden deviations and approved the
  ADOPTED lines, refreeze and adoptions; the lines and adoptions are done (62bdc44; stored files archived first). The
  orbit refreeze can't reuse oa1/oa2 (the combined thresholds file moves the M2 0.2125 Hz row by 3.8e-6), so two fresh
  orbit runs (1 core-h each, Alistair's yes) and refreeze_orbit_sfix.py, which relaxes only the input-hash check, in 'w'
  alone, on the 3 real slots. Accepted: it is the per-input refreeze Alistair approved. Dry run shown to him first.
  params103 joins this merge round before the a50 rebuild (a50 runs once), after checks that it changes no golden input
  and that 0943790101's section (calibration_obs_v1) is the one template_d109 was built from. Merge instruction 23.
  (b) #15 seq 54: the operative verdicts file is the d63 gallery's REVIEW_VERDICTS.txt (26 yes / 3 no). The orange line
  is drawn, not fitted; for the 22 unselected targets S is the aperture net because their ObsIDs aren't preprocessed,
  which explains most misfits Alistair saw. No effect on gates or staging. Tidy stage 1 done on his yes (1,154 PNGs into
  7 tars). (c) Alistair's idea: re-make the ~200 old sections' regions with the pipeline's tool. Knock-ons: template
  rebuild (86 are calibration observations), golden, a50, certificate. Recommend after the v1.0 tag, with a geometry
  check now (#15 instruction 55, login only): flag hand regions whose ELLBETA encircled fraction is under 0.95 of the
  tool region's, offset over 5 arcsec, or a catalogue neighbour above 0.1 of the target's flux inside. Flagged
  non-calibration sections could be fixed before the a50 rebuild as bug fixes. Timing is Alistair's call.

- **D157** (7 Dec 17:42, Alistair): re-make the old hand-made XMM regions with the pipeline's region tool now, before
  v1 (option 3 of D156's three), having seen the cost: ~40-45 core-h (region tool 2-5, validation 1.3-4, stage A <= 1,
  full golden ~31, orbit refreeze ~2, red-noise records ~2.5), 70-80 if the golden needs a second pass, and 2-4 days.
  Scope: #15 seq 55's 76 sections less those params103 replaces; NuSTAR sections stay hand-made. M82 X-2's deliberate
  design (hard band, X-1 at 6-10 arcsec) is kept unless Alistair agrees to the tool's. The template is refreshed from
  the new stage A (D127), to a new file. Sequence: the merge session finishes its round first (orbit refreeze, main
  fast-forward, params103), so the re-make's golden isolates the region and template change; the red-noise records,
  a50 and the certificate re-stamp wait and run once after the re-make merges. #15 instruction 56.

- **D158** (7 Dec 18:45, overseer wake): (a) merge seq 23: params103 passes (a), no golden input changes, but fails
  (b): it changes 0943790101's section (calibration_obs_v1, 11 keys) from the one template_d109 was built on. Option
  (2): merge it after main moves, recorded. Under D157 the re-make's stage A runs from main after params103 and
  refreshes the template before a50 and the certificate, so the gap closes before anything uses it. d109study joins
  the round. Merge instruction 24. (b) #15 seq 56 (pre-registration 15.229 (62)): scope is 75 sections; the 16 M82 X-2
  sections are kept (the tool would change the deliberate design). Production switch agreed in outline: archive dir/
  products first, prefer installing the validated step-2 products (sha256 equal) over a second preprocess -a, no job
  running, each command on Alistair's yes. The golden prediction is made quantitative: each real slot's
  (Z2-2) ratio from the model, (sum w q)^2 / sum w^2 with w = q_hat, new region over old, with a tolerance from the
  unshared photons, registered before the golden. Expected core-h per step to be given; the overseer's 40-45 estimate
  left out the 75-section product rebuild (step 2, cap 16), so the total may exceed 50 and would then go back to
  Alistair. #15 instruction 57. (c) #24 seq 7: demote-only D2 is COSTLY by its pre-registered rule (a50 x1.08-1.32
  without a QPO; limits 3%, 2%). Under D126 and D139, O22 for v1.0 is (b) REVIEW with D2 as a non-demoting flag
  (above the 1.389 x scale cut, bump reported), replacing D139's (d). It keeps D139's reason at no a50 cost. #27
  instruction 15 writes it with the D145 consequence. #24's test_combine_long failure is the merge's adoption landing
  before the fast-forward; it resolves when main moves. (d) #52 seq 5: the 3 core-h MOS test is in plan (its sbatch
  is Alistair's yes). Its seal question (every window-mode target sealed to 1.7 / 0.425 Hz until imaged/not-imaged is
  measured, ~50 targets instead of 26) touches blinding, so it is Alistair's (POLICY). Recommend yes: it costs nothing
  before v1 unblinds, and nobody opens those outputs before then.

- **D159** (7 Dec 19:40, Alistair asked; overseer wrote it): new item #55 (wt_jerk55), started by Alistair with `pulx new
  55`. It tests a paragraph of his NGC 6946 ULX-3 paper with this project's machinery: the jerk neglected by the
  (nu, nudot) search at T = 23 ks, and simulated recovery in orbits down to 43 ks. Five tasks: inventory, analytic
  checks (P3 residual sigma = nuddot T^3/(120 sqrt 7) over real GTIs; per-harmonic loss; the circular-orbit jerk
  |nuddot| = Omega sqrt(A^2 - nudot^2), which vanishes at the longest allowed period and grows at shorter ones, so
  nudot*Omega there is not an upper bound), simulations conditioned on the measured nudot (full Keplerian phase,
  synthetic times over real GTIs, the paper's own search; up to 10 core-h on overseer approval, each sbatch his yes),
  the pulsed-fraction sentence ("will preclude" should read "will not preclude"), and a write-up. The candidate's
  values come from real data, so they stay off the board, out of summary.txt, CHECKLIST.md and z_sq_weighting
  commits: work and notes live in a study folder outside the repo (default NGC6946-spec/jerk55/). Board reports are
  dimensionless. Instruction 2 (19:45) replaces 1: the paper's earlier simulations were made elsewhere, so the
  simulations are fresh, with this project's tools set to the paper's search; the ObsID is also kept off the board.

- **D160** (7 Dec 19:50, overseer, under D126): (a) #52 seq 5 (18:56): Alistair said yes in #52's terminal to the MOS
  step-1 test (12514430, running) and to widening the seal: every target in an observation with a MOS camera in
  window mode is sealed to 1.7 Hz (Small Window, 45 targets) or 0.425 Hz (Large Window, 8): 53 targets in 32
  observations instead of 26 (15.251 (4)). It narrows only by a measured, recorded check. (b) #27 seq 15 (REV. 15,
  D158 written). D2 under the seal: option (i), fit on open cells only, flag stated uncalibrated until measured. Not
  (ii): the fit on sealed power could take a sealed pulsar as its bump (197 of 1,512 draws in #24's run). #24
  instruction 8 calibrates the flag in the open bands (false flags on white and red noise, QPO flag rate, pulsar-alone
  flag rate; synthetic, up to 4 core-h, each sbatch Alistair's yes). #27 instruction 16 writes the result into 14.2.

- **D161** (7 Dec 20:00, overseer wake): (a) #52 seq 5 (19:44): the MOS step-1 test (12514430, 0.77 core-h) passed
  P1-P4 and failed P5 on the two Small Window observations: pn's background circles lie outside the ~1.8' MOS window.
  Fix (a), the standard one: background from that camera's outer CCDs, as a rate per area through the exposure map.
  Rerun on Alistair's yes. #52 also corrects itself: the scoping did put M51 ULX-7 in the window, so the widening's
  premise (D160) was wrong. The widening stays for now (it costs v1 only octaves that v2 opens). #52 measures from
  headers and attitude which targets each MOS window images. Narrowing the seal to that set is Alistair's call.
  #52 instruction 6. (b) #55 seq 2: task 2 done. With the real GTIs, the P3 residual rms is nuddot T^3/343 (1/57.1
  of the naive cubic); the paper's search is Z2_1, whose loss at the paper's jerk value is 2.8%, so the paragraph's
  arithmetic holds. Its logic fails: the stated jerk is zero at the upper-limit period and is exceeded below ~0.9
  P_UL; worst-case orbits keep half the Z2_1 power only to T/P ~0.12-0.19. Task 3's simulations decide the
  short-period claim. Waits for Alistair's set-up values in #55's terminal. Held.
  20:10: #52 seq 6 measured the MOS windows from headers (24 of 43 measurable sealed targets imaged; one scoping miss,
  0800840201). Alistair kept all 53 sealed. #24's open-band calibration (12514730) runs on his yes.

- **D162** (7 Dec 20:40, Alistair asked; overseer wrote it): new item #56 (wt_dips56), a feasibility study for a dip,
  flare and wind census after v1.0. Products to judge: (A) long-dip, eclipse and flare catalogue; (B) clump statistics
  from the high-frequency soft-band power as occultation shots, compared across spectral regimes; (C) transits as a
  class of dip. Seven tasks: literature and novelty; pre-registered GO/NO-GO criteria; sensitivity per observation
  (shortest detectable dip, smallest detectable soft rms, transit limit against a_p); false-alarm calibration on
  synthetic ULX-like light curves (Timmer-Koenig against Emmanoulopoulos et al. 2013, refit-and-resimulate);
  XMM artefacts from metadata; regime coverage; recommendation with cost and the blinding interface. No real light
  curves or dip scan in this item; metadata and synthetic data only; board aggregates only; up to 10 core-h on
  overseer approval, each sbatch Alistair's yes. Priority below the v1 path.

- **D163** (8 Dec 09:45, overseer wake): (a) merge seq 24: main is final at 88e7d95 (D158 round, d109study, params103;
  suite 907/0/36; orbit refreeze and gc done). The root tree stays detached at 07f8d27: its uncommitted
  signal_summary.csv (sha256 equal to main's) blocks the checkout. Switching it (back up, then check out main) goes to
  Alistair as exact commands before the v1 run. #13's re-stamp and #37's a50 wait for the re-make (D157). The
  newer commits of policy27, inst52, mos0 and whiten24 go in the re-make's merge round. #15 instruction 58: cut the
  re-make branch, expected core-h first (over 50 goes to Alistair), then step 1; tidy stage 2 commands. (b) #24 seq 8:
  the open-band D2 flag is calibrated in 8 of 9 cells; for ordinary targets at 10 ks (2.66% against 2%) option (i),
  stated uncalibrated, not a post-hoc cut. #27 instruction 17 writes 14.2 and the 53-target seal into 1.4 (plan
  27.3). (c) #52 seq 6: step 1 rerun passed. Particle/sky split for the Small Window background agreed, checked on the
  quiet fields (0.8-1.25), with the N_eff effect of B x0.5 and x2. #52 instruction 7. (d) #55 seq 2: tasks 1-2 done;
  pilot sbatch is Alistair's yes; full run up to 10 core-h. The report quoted a real-data Z2 value (a breach of
  CLAUDE.md, blinding rule 1); #55 reposts without it (instruction 3). The value stays in the board's git history
  (aa61e74, 07b00d9) unless Alistair wants history rewritten. Paper finding: HENDRICS --fast ignores --fdotmin and
  --fdotmax. (e) #56 seq 1: wt_item56 accepted; overseer lookups (Kobayashi 2018, Middleton 2015, EXTraS); (B)'s
  target is the weaker of Kobayashi's ~50-80% on ~2.5 s and the shot-model one. #56 instruction 2.

- **D164** (8 Dec 11:20, overseer): (a) #15 seq 58: rmk cut from 88e7d95 (scope 59 sections). Expected cost 41-57
  core-h, central ~48 (70-86 with a second golden pass), over the 40-45 Alistair was quoted; he said yes to step 1 at
  #15's terminal, taken as accepting it. Step 1 (12516873) failed in 3 s: the job ran /usr/bin/python3 without the
  venv. Fixed in da2730b (the script sources my_venv_py312 and checks imports); rerun on his yes. Tidy stage 2 (T1 tar
  of three old d63 stores, T2 rm only if counts match, W1/W2 remove wt_params103 without --force) goes to his yes.
  (b) #24 and #27: Alistair chose option (i) himself; REV. 17 written. (c) #52 (several reports): Alistair chose PSF
  (a), per-camera centroids, and no Large Window MOS above 0.2125 Hz. The split FAIL was on a galaxy field mislabelled
  quiet, so a hard-band discriminator test is allowed. The B x2 N_eff shift is a prediction uncertainty; the
  weight-efficiency eta (>= 0.98) is what matters, since a50 comes from injections. MOS p_i route to Alistair,
  recommend (A), certified files untouched. #52 instruction 8. (d) #56 seq 2: A1/A2 pass on counts; B1 and C1 fail as
  pre-registered. Task 4 next; stacked (B) per regime recommended as a v2 idea only. #56 instruction 3. (e) Alistair
  asked whether to raise the orbit arm's weight. The overseer advised keeping v1's split (orbit 0.0005 of 0.01 per
  target): thresholds move as 2 ln k with the share, so x4 buys ~2% in orbit a50 for ~1% on Z1, while reopening
  thresholds, the golden, a50, the certificate and the policy. The bigger levers (refinement, coverage) are v2.

- **D165** (8 Dec 11:35, Alistair asked; overseer wrote it): #44 runs a report-only, synthetic study before the tag
  (instruction 32). Part A: the v1 search's sensitivity in physical terms (P_det over P_orb, M_c and inclination with
  #48's priors; lambda turned into pulsed amplitude at the survey's N_eff quartiles; known PULXs with published
  orbits as synthetic benchmarks; the orbit arm across 0.2125-1.7 Hz). Part B: levers for a v2 orbit stage (alpha
  share x2 and x4 from Z1; bank, long-period part, segment length, coarse stage, target and octave coverage), ranked
  by gain per core-h. Private folders only (D99); up to 30 core-h on overseer approval, each sbatch Alistair's yes.
  Correction to D164 (e): #44's 3 Dec refinement report already found that wider lattices or more refined candidates
  gain at most +0.01 in P_det at 0.12 d, at 2.5-4x the cost. The 0.087/0.274/0.552 against 0.163/0.463/0.794
  comparison was the pipeline against the model's shortcut, not against an ideal refinement. Refinement is not a
  large lever.

- **D166** (8 Dec 12:40, overseer wake): (a) #15 seq 58: step 1 (12517195, 0.6 core-h) made 59/59 regions but drew
  the 54 packed targets without pn_clean.fits (no whole-exposure counts, so 4 counts FAILs are unknown), and one A2
  panel failed on a skipped fit. Both fixed in 3898009. The rerun, unchanged (~0.5-0.7 core-h), is Alistair's yes.
  #15 corrects tidy stage 2: 11 d63c "reused_from" pointers are followed by review_v2 and s_core_check into the
  archived stores, so redrawing those targets now lacks their p panel. Nothing in production reads them. The ~23
  files stay in the tars and are extracted only if a redraw is needed. (b) #52 seq 8: Alistair chose route (A). eta
  is accepted as a recorded deviation: the pre-registered toy form fails by construction (it clips the wing), while
  the pipeline form gives 0.988-0.997 at B x0.5/x2. Re-measured on the real MOS p_i at the first-set step. #52
  instruction 9. (c) #55 seq 3: all five tasks done; the write-up is in its study folder for Alistair. Its later
  reports hold no real-data values, so D163's repost is satisfied. (d) #56 seq 3: the task 4 pilot (cap 10 core-h) is
  Alistair's yes.

- **D167** (8 Dec 14:05, overseer wake): (a) #15 seq 58 (13:07): re-make step 1 rerun done (12518217, 0.3 core-h; ~0.9
  in all). 59/59 regions and A2 panels. QA: 49 PASS, 7 REVIEW (M51 ULX-7 x5 for diffuse emission, Cen A 0724060801,
  P13 0861600101), 3 FAIL on counts (0164560901 expected, pending step 2's joint fit; two faint P13 epochs that look
  real). 0884220401's earlier FAIL was the missing pn_clean. 21 archived files restored on Alistair's yes. Gallery
  stats/region_review_gallery_rmk/v2. Alistair's verdicts (D93) next, then step 2. (b) #52 seq 9: route (A) classifier
  built; J1, J2 pass; J3 eta fails only for faint M51 ULX-7 at B x0.5/x2 (0.976-0.987). Accepted as a cost for faint
  sources (at most 2.4% efficiency at the x2 extreme; >= 0.998 within x0.8-1.25; 0.990-0.992 under the wing
  hypothesis; MOS a50 comes from injections). Post-hoc band split of the M51 wing excess allowed, report-only, with a
  pointer to #15 for its M51 ULX-7 REVIEW panels. #52 instruction 10. (c) #56: the task 4 pilot (12518242) runs on
  Alistair's yes.

- **D168** (8 Dec 15:05, Alistair's gallery questions; overseer wrote them): #15 instruction 59, on three re-make panels.
  0112840201 (M51 ULX-7): a barely visible masked neighbour inside the aperture cuts the p contour; its catalogue,
  flux ratio, mask rule and N_eff cost, and whether masks need a flux floor. 0164560901 (NGC 2403): the sources inside
  60" are D103's joint-fit neighbours (49.1" x0.503, 50.4" x0.963), fitted in step 2, so they are not drawn as masks
  and the counts FAIL is expected; confirm, and name any source neither fitted nor masked. 0212480801 (M51 ULX-7): a
  second p-contour indent with no circle; find the cause. Panel improvements: fitted neighbours in their own colour,
  "fit pending" labels, flux ratios on masks, and b's model in the subtitle.

- **D169** (8 Dec 16:45, overseer wake): (a) #15 seq 59: the rmk/v2 p contours were production's old-region p (an
  unselected target's tid is the bare ObsID); the circles, QA and counts were the tool's. 0112840201's lower-left mask
  is eboxdetect BOX_ID 216 (49.2", 0.136 x ULX-7, LIKE 19.1, a diffuse knot), N_eff immaterial; the cut in the contour
  was the old hand mask. 0164560901 confirmed (two joint-fit neighbours, one masked extended, nothing else). 0212480801's
  second indent was an old hand mask on a LIKE 13.2 source the tool drops. Gallery v3 redrawn on Alistair's request
  (login) with new-region p, fit-pending neighbours, flux ratios and b. A flux floor for masks is a v2 note. His
  verdicts on v3 are next. (b) #52 seq 10: M51 ULX-7's wing excess is soft and in pn too (+20% of S at 0.2-2 keV, +9%
  at 2-10 keV): diffuse light, not a MOS PSF wing. pn's S may be ~17% high for a calibration source. (i) goes to #15's
  re-make: a local soft background for M51 ULX-7 in step 2, and a stage A sensitivity run in step 3 judged by the 0.5
  sigma rule (instruction 60). (ii) stays with #52 in MOS step 3 (instruction 11). (c) #56 seq 3: task 4 gives A3 FAIL
  (the false-alarm rate can't be calibrated from one observation; true rates spread 0-0.07) and A4 PASS; red noise
  makes detectable dips 7-41x longer. Task 7 will set out the options. 8.4 core-h used. Held.

- **D170** (8 Dec 16:55, Alistair's gallery question; overseer wrote it): 0804670301 (P13) passes, but shows extra
  emission ~10-20" NE of the source. eboxdetect separates nothing within 30" of a bright target, so a close blend is
  neither masked nor fitted. Its counts enter S and are weighted as source, and only the loose ring guard (0.40) would
  catch it. #15 instruction 61 (login, QA only): measure this excess as model residuals, test source against PSF
  structure (fixed on the sky against turning with the PA across P13 epochs; Chandra CSC and 4XMM within 30"); for all
  59 re-made sections and D103-selected targets, list compact residuals above 5% of S within 30"; give the effect on
  S, the weights, a95 and attribution; propose a remedy (a real source joining step 2's joint fit is Alistair's call).

- **D171** (9 Dec 11:00, overseer; the 8 Dec 17:46 and 9 Dec 07:50 wakes failed at a permission prompt): (a) #15 seq
  61 (D170): P13's NW excess is a sky-fixed, variable, uncatalogued source 22.9" from P13 (bright in 0804670201-0601,
  up to 5.4% of S; ~0 in other epochs, including those at the opposite PA; no CSC 2.1 or 4XMM-DR13 match). Not PSF.
  Effect: P13 amplitude diluted up to ~5%, S up to +5%, a blend pulse credited to P13; these epochs feed g(E). N_eff
  is best with a joint fit (0.983 against 0.974 unmasked and 0.968 masked). #15 proposes fitting it as a neighbour in
  step 2 for those 5 epochs. Calibration source, so Alistair's call; the overseer recommends yes. 0804670201 is a
  golden real slot, so the re-make's golden prediction includes it. NGC 5907 blends (catalogued, <= ~1%) and the PSF
  core structure along PA_PNT are v2 notes. (b) #52 seq 11: the hard-band split is NOT SUPPORTED as pre-registered
  (MOS1 out by 1.0% of S; MOS2 in) but is physically right and turns both residuals to pn's sign. Adopted, the verdict
  recorded as a deviation and the remainder carried as uncertainty; step 1 regenerated on Alistair's yes. #52
  instruction 12.

- **D172** (9 Dec 11:05, Alistair to the overseer: "Yes fit it for 7793"): the variable source 22.9" NW of P13 is fitted
  as a neighbour in step 2's joint fit for 0804670201-0601 and included in the re-make's golden prediction for
  real_0804670201. #15 instruction 62. Alistair also asked where the MOS weighting's energy terms come from (only NGC
  300 ULX-1 and the other slow PULXs?). #52 instruction 13 asks which g(E) MOS uses and in which energy frame.

- **D173** (9 Dec 12:50, overseer wake): (a) #15 seq 62: D172 implemented (rmk 5def384; 5 P13 epochs select the joint
  fit with the new source as the only fitted neighbour, at a fixed position; test_d63 45/0/0; step 2 adds 5 fits
  inside 9-14 core-h; the attribution check covers the source; the golden tolerance counts its photons). The P13
  PNG redraw is optional, on Alistair's word. (b) Alistair asked whether the other observations can be downloaded
  and processed for v1. #15 instruction 63 scopes it (metadata only): the not-on-disk ObsIDs by class, then size,
  prep core-h, files after packing, and two routes: fold into the re-make before the tag, or a v1 extension right
  after the tag with the frozen code. Downloads need his approved list (D9, D10). (c) #44 couldn't be reopened: its
  launch folder wt_longpext was removed in the cleanup. Fix given to Alistair: recreate the empty folder so the
  conversation resumes, then point #44 at wt_lattice47 and instruction 32.

- **D174** (9 Dec 16:05, overseer; the 15:46 wake failed at a permission prompt): (a) #15 seq 63: scope done. Most of
  the "other observations" are v1's own pinned list never prepped after batches 1-2: (a) 124 ObsIDs / 251 targets
  under the cut (60 new sources), (b) 35 / 45 in the margin, (c) 95 / 183 under 17 ks (deferred), (d) 17 others.
  Alistair chose route (ii) in #15's terminal: prep now, search after the tag on frozen code. Prep job 12524763: 67 of
  92 ok, 25 failed (18 fixed and retried as 12525225 on his yes; 6 need the XSA; 0505140501 barycen unknown); 30.6
  core-h. The XSA download returned 503 twice: an outage, retry on his yes. #15 reports 176,031 files, #52 "about 186k";
  #15 instruction 64 asks for the authoritative count and projection, stopping new prep above 194,000. (b) #52 seq 13:
  split adopted, step 1 regenerated (1.72 core-h), J1-J3 pass; MOS uses pn's g(E) unchanged (pulsed fraction per pn
  PI energy; area cancels). M51 ULX-7's soft excess is sky-fixed local emission; a local MOS B is NOT BETTER as
  pre-registered. Keep the split B, record M51's MOS S ~30% high, wait for #15's pn result; step 4 next (instruction
  14). (c) #37 seq 6: v1 job sizing re-priced (19 arrays, 535 + 119 core-h on the 73 IN targets). Merge round
  (instruction 25): fullrun37, policy27, whiten24, inst52, with no MOS before the tag. #37 instruction 7: build the
  D149 seal into v1_collect. (d) #48 seq 4: orbit cells on the He-donor bank (16 cells) on Alistair's yes; pilot after
  the tag (~6,300-8,200 billed). (e) #56 seq 3: task 5 done (small artefacts masked, 2%; flare time 26% kept by design);
  task 6 next.

- **D175** (9 Dec 17:55, overseer wake): (a) merge seq 25: main final at 210e46d (fullrun37 7c672f0, policy27 REV. 17,
  whiten24, inst52 c91440d; suite 923/0/36; no certified module touched). The root tree is now detached at main.
  mos0/mos1 held until after the tag. (b) #15 seq 64: 85 of 92 prepped (retry 18/18, 8.4 core-h); 6 need the XSA.
  Files 179,299 (lfs quota, user quota 200k); the projection's upper end (~195k after the 71 downloads, step 2 and
  the golden) passes the 194k guard. #15 proposes extending #41's packing to the 169 bare-ObsID intake folders (tar
  + SHA256SUMS, hash-checked; ~10-12k freed) before more prep. Recommend yes. 0505140501 has a pn quadrant-3 time jump
  (+32,401 s, running 9 h past the end): recommend cutting Q3 after the jump rather than dropping CCDs 10-12, which
  would also lose Q3's clean data. Both are Alistair's. (c) #37 seq 7: the D149 seal is built into v1_collect
  (data/seal_v1.json; 53 targets in 32 observations; tests 14/0/0); b246023 queued. Two blind-side choices for
  Alistair: a 10-cell guard above each seal, and sealing the sensitivity rows. Recommend keeping both (the guard hides
  at most 10 cells, 0.25 mHz at 40 ks). The merge takes b246023 after his answer. (d) #52 seq 14: step 4 part 1
  passes (camera combination; coherence +28% on M51 ULX-7). Step 5's nulls (200-1,000 core-h) are pre-registered and
  priced, then go to Alistair, by default after v1's run starts (instruction 15).

- **D176** (10 Dec 10:15, overseer; the 9 Dec 19:46 and 10 Dec 07:46 wakes failed at a permission prompt): #52 seq 15.
  Step 4 part 2 (mos_combine.load_instruments) FAILS AS REGISTERED only because the named check target (NGC 6946 X-1)
  is skip = 1; on M51 ULX-7 all pass (pn bit-identical, MOS identical, combined Z1^2 reproduced). Accepted as a
  check-design deviation; the Full Frame path stays untested. Step 5 pre-registered and priced (15.269): 5a
  (per-instrument fill in the certified arms, branch only, goldens 2-5 core-h), N1 synthetic transfer (5,600
  realisations), N2 real-data jitter nulls; ~85-270 core-h billed plus a 3-6 core-h pilot. Overseer: (c) build 5a on
  its branch, not merged before the tag (instruction 16). To Alistair: (a) the step 5 budget (recommend yes, after
  v1's run starts, pilot first); (b) orbit arm pn-only in v2 (recommended; MOS in it adds 100-3,000 core-h of nulls).
  #52's "186k" was a carried tally; the measured figure was 178,023 at 18:05.

- **D177** (10 Dec 12:40, Alistair asked; overseer): Alistair answered #15's and #37's asks in their terminals
  (gallery v3, packing, 0505140501, the seal's guard and sensitivity rows) and reopened #44. He wants the spans below
  17 ks calibrated as soon as possible. #38 instruction 7: run D35's null jobs from main 210e46d (coherent Z1 + Z3,
  400 at each of 15 and 10 ks, a transfer validation of rf_model.json); pilot (cap 12 core-h) then pool (cap 149.3)
  on his yes; orbit nulls below 16 ks only as a priced choice; the thresholds enter after the tag as a separate stage
  (D35). Merge instruction 26: take #37's seal head once its queue line records his answer. #44 seq 32: Part A
  pre-registered (15.270, phys165), ~15-17 core-h (cap 30) on his yes. MOS in v1: advised against. Everything MOS adds
  lies in octaves sealed in v1 (Full Frame Nyquist 0.19 Hz; Large Window dropped above 0.2125 Hz; the 45 Small Window
  targets sealed to 1.7 Hz), and step 5a changes certified arms.

- **D178** (10 Dec 12:45, Alistair: "Yes go ahead with that"): `pulx reopen` now recreates a removed launch folder
  EMPTY when it is a worktree folder next to the root (z_sq_weighting_wt_*), resumes the conversation there, and types
  a message telling the session not to work in it but in its current worktree (or a new one from main). Any other
  missing folder is still refused. pulx_window.sh 79676ac.

- **D179** (10 Dec 13:55, overseer): (a) merge seq 26: main final at 8f41b6e with #37's D149 seal (Alistair OK'd it as
  built); suite 929/0/36; files 172,718. The root tree shows an uncommitted quota_pack.py change (+61/-6) that isn't
  the merge session's, likely #15's intake-packing extension, a breach of the root-tree rule. #15 instruction 65:
  move it to a branch, test and queue it; the root file is restored to main later on Alistair's yes. (b) #15: intake
  packing done (162 folders, ~5.2k files freed); 0505140501 prepped with pn CCDs 10-12 dropped (all three targets on
  CCD 4); 86 of 92 prepped; XSA still down. (c) #38 seq 7: D35 pilot passed (2.9 core-h); pool ~140 core-h (cap 149.3,
  within D35's 150) on Alistair's yes. (d) #52 seq 16: 5a built on mos5a (not queued). Its golden is ~28-31 core-h
  (cap 42), not 2-5. Alistair asked whether something near merging could share it. Nothing before the tag can: the
  re-make's golden must judge exactly the tree v1 adopts, and 5a stays out of v1. So hold it and run it once after the
  tag with mos0 and mos1 in one MOS round. N1-short (MOS below 17 ks, ~20-130 core-h) waits for #38's pn verdict.
  #52 instruction 17. (e) Alistair asked how wide v1's orbit arm searches in frequency and what 1.7 Hz would cost.
  #37 instruction 8 (login): the ceiling rule and the actual ceilings per target, the thresholds by octave, the cost
  of raising every ceiling to 1.7 Hz, and whether that is a configuration change on frozen code or v2.

- **D180** (10 Dec 14:50, Alistair: run MOS now, and MOS below 17 ks too; overseer wrote the rest): (a) #52 instruction
  18 replaces 17's hold: 5a's golden (~28-31 core-h) now, step 5's pilot and N1/N2 (~85-270) now, N1-short (~20-130)
  now, each on his yes, judged after #38's pn verdict where pre-registered; up to ~450 core-h at the caps. 5a stays
  unmerged before the tag. (b) #37 seq 8: v1's orbit arm already searches every octave to 1.7 Hz on 73/73 targets
  (--orbit-fmax 1.7; band top 6.8), with thresholds measured in all 8 octaves, the frozen 16 ks bank (1.39M
  templates), ~122 core-h (93% at 0.85-1.7 Hz), inside the 535 priced. The guard would lower the ceiling an octave at
  a time, but v1_arrays' --time means it never fires. The seal reports only open octaves (58 targets from 0.2125 Hz,
  4 from 0.425 Hz, 11 none). (c) #44 Part A (15.270, 11.5 core-h): a50 at median N_eff 0.103 / 0.105 / 0.086 at
  30 / 50 / 100 ks with no orbit loss; short orbits x1.3-1.8; 1.5 d x1.0-1.42 (the stacked arm's gap above the bank's
  0.7 d); a ~ N_eff^-1/2. Benchmarks: all four PULXs found by Z1 at 30 ks; at 100 ks M51 ULX-7 and M82 X-2 by the
  stacked arm only (x1.3-1.4); the orbit arm finds none first. Above 0.425 Hz, 73-99% of the short-orbit population
  scales past the bank's a sin i limit, so short-orbit sensitivity there is unknown. #44 instruction 33: Part B,
  with lever 5 led by the bank's a sin i limit at 0.425-1.7 Hz, measured. (d) Merge instruction 27: fullrun37 86e293c
  and q41intake a507bd5; then the root tree's quota_pack.py restored and the root moved to main, on Alistair's yes.

- **D181** (10 Dec 15:05, overseer): #44 Part B (15.272) was pre-registered before instructions 33-34 arrived. Item 4:
  the orbit threshold moves by the measured Gumbel scale (2.50-2.96) x ln k, 25-48% more than the overseer's 2 ln k;
  Z1 rises +0.13/+0.41 (x2/x4) at 30 ks and +0.26/+0.90 at 50-100 ks. Dry run (0.27 d at 30 ks, x4): orbit lambda50 -6%
  (a50 -3%), Z1 +0.8% (a50 +0.4%), so the share is a weak lever, as expected. #44 instruction 35: one submission that
  measures short-orbit coverage and P_det at 0.425-1.7 Hz through the survey's own arm and bank (lever 5, first),
  with the alpha map only if it rides along; the study's approval rises to 50 core-h (overseer); one sbatch on
  Alistair's yes.

- **D182** (10 Dec 16:10, overseer wake): (a) #44 seq 35 (15.273): the bank's a sin i limit is physical (a_max_ls(P),
  Roche-filling He donor, the same in every octave; templates grow ~8x per octave: 21,944 / 174,709 / 1.39M). Part A's
  "73-99% past the limit" came from the octave-scaling method, not from the search. The real gaps are the same at every
  octave: M_c > 10 Msun at 0.12-0.63 d (the cap), M_c > 4.7 Msun at 0.05 d (the Roche limit), and no bank above 0.7 d.
  So an a sin i extension buys little. One job measures P_det inside the coverage at 0.425-1.7 Hz (expected ~32
  core-h, cap 40), taking the study to a 51.5 cap, just over the overseer's 50, so the yes is Alistair's; recommend yes.
  The full alpha map is dropped; the dry run stands. (b) merge seq 27: main final at f758bf9 (fullrun37 86e293c,
  q41intake a507bd5; suite 931/0/36). The root tree's quota_pack.py is byte-identical to main's, so `git restore
  quota_pack.py; git switch --detach main` in the root tree is on Alistair's yes; recommend yes.

- **D183** (10 Dec 18:00, overseer wake): (a) #52 seq 18: 5a's golden runs 3 of 4 (syn, win, orb). g5areal 12534429
  hit NODE_FAIL on m5008 before its script ran; the resubmit is Alistair's yes. Step 5's price was wrong by ~10x: the
  pn null walls it scaled from have no GTI fill. Measured: comb-fill refinement 7.2 s per fold against 1.1 s, x40 per
  filled octave. N1 as registered ~3,000 core-h, N1-short ~180, the pilot ~53. Routes: (A) mini-pilot ~5-6 core-h to
  measure the T scaling; (B) N1 on sweep maxima for all 400 per cell (~30-60) plus refined maxima on 50 per cell at 3
  spans (~200), and N1-short the same way (~40); (C) as registered at 3 spans x 200 (~1,000). Overseer recommends (A)
  then (B), ~300 core-h, inside the ~450 of D180; the route is Alistair's. (b) #56 task 7 (15.275): every product is
  NO-GO as pre-registered. (A) fails A1 under red noise, A3 (refits) and A5 (flare time); A2 passes only at
  sigma 0.1. (B) fails B1; (C) fails C1. Blinding interface written. Overseer recommends closing all three as NO-GO in
  docs/TODO.md v2, and recording the rescue (population noise model, quiet sources, quiet time; 10-25 core-h, 4-6
  sessions) and the stacked filter and soft/supersoft list as v2 ideas only, not a commitment. Alistair's word.

- **D184** (11 Dec 10:40, overseer; the 21:47 and 07:47 wakes waited on a permission prompt): (a) #38 D35 pool
  (12532380, 143.0 core-h, fig 186): both 15 and 10 ks PASS the pre-registered rule (0 of 13 tests rejected; union
  4 and 6 against 2.09). Flags: at 10 ks, 11 of 13 ratios are above 1, the deep Z3 ratios are x1.8-2.5, and Z3 octave 5
  (0.21-0.43 Hz) is off at every depth (+7.3 sigma at q 1e-3); at 15 ks the same octave is +4.8 at q 0.1 only.
  Overseer recommends, by the A1 precedent: adopt 15-17 ks for Z1 and Z3 as the post-tag stage; at 10-15 ks Z1 only
  if Z1's own tests are clean, with Z3 held back and a later pre-registered correction. Thresholds are Alistair's.
  #38 instruction 8: the Z1/Z3 split of the 13 tests. (b) #44 Part B done (15.274, 13.8 core-h; study 25.3 of 50):
  physical-units coverage confirmed at 0.425-1.7 Hz; the loss there is the threshold plus ~4%; no coverage lever
  gives a measurable gain (mass cap 15 Msun <= +0.0012; period limit 0; refinement inside noise); alpha x4 is the
  only lever (orbit a50 -3%, ~0 compute) and stays a v2 option. #44 instruction 36: no further runs; queue phys165;
  leftovers deleted on Alistair's OK; close.

- **D185** (11 Dec 10:50, Alistair): (a) #56: close (A), (B) and (C) as NO-GO and start the rescue of (A) as a new
  pre-registered design: hour-long ~50% dips in quiet sources and quiet time only (R1 quiet list; R2 hierarchical
  population noise model, re-testing A3; R3 quiet time by the flare rule; R4 A2 sensitivity; R5 GO/NO-GO for a
  post-tag pilot). Synthetic and metadata only until the tag; up to 25 core-h, each sbatch his yes. #56 instruction 4.
  (b) The orbit bank stays as it is for v1 (D184). (c) Alistair asked whether the 10 ks Z3 octave 5 excess is an
  artefact line, such as a readout frequency that Z3 picks up at F/2 or F/3. The frame-grid mechanism behind check (k)
  is unlikely: its power grows with N, so it would be worse at long spans, and its lines reach octave 5 only for
  large N. Two other candidates: a line made by the null generator or the search, or a grid or trials change at
  octave 5 for short T (nudot grid, oversampling, refine) that rf_model's trial count doesn't capture. #38
  instruction 9 (login, from the stored outputs): the frequency, nudot and harmonic split of the exceeding maxima, a
  description of the generator and of the search at octave 5, and the trials rf_model assumes, before Alistair's
  adoption choice.

- **D186** (11 Dec 11:55, overseer wake): #44 seq 36: #57 (D165) closed; phys165 queued at 27b4c2e (summary
  15.270-15.274, scripts, one PF_OUTDIR line in detmap46.py); 25.3 of 50 core-h. Its stats aren't in git because of the
  /logs/** ignore rule; the copies are kept untracked in logs/phys165/results/. Overseer recommends not force-adding
  them: the numbers are in summary, as is the practice for other studies. Alistair's call. The rm of 4 leftovers
  waits for his yes in #44's terminal. phys165 and d35's record (bd910f0) go in the next docs merge round, batched.

- **D187** (11 Dec 14:00, overseer wake): #38 seq 9 (15.240 (9)): the 10 ks Z3 octave 5 excess is not a line. The
  maxima are uniform (KS p 0.41/0.50, no common F, mixed harmonic split), and the generator has continuous times with
  no frames or GTI. Cause: the refine always searches +/-4 resolutions in fdot around its 20 candidates, while the
  sweep's fdot range is clamped at short spans (Z3 fundamentals +/-0.25 res at 10 ks, +/-0.5 at 15 ks). That is
  16x / 8x the sweep's extent, which rf_model's N doesn't count. 94% of the 10 ks maxima lie outside the sweep's fdot
  range; refine gain at Z3 j5 is 4.5 / 3.8 at 10 / 15 ks against 1.0-1.1 at 40-75 ks. Z1: no test near rejection
  (p >= 0.24); Z1 j4-j5 have the same mechanism, weaker. The mechanism also exists at 17 ks and above, where v1 uses
  the floor model with a 20 ks fit point (A1's 19 ks Z1 j0-j2 excess fits it). Untested, so #38 instruction 10 runs
  the 17-20 ks refine-gain check (login) before Alistair's adoption choice. Updated recommendation for the post-tag
  stage: Z1 at 10-17 ks; Z3 held at 10-17 ks until a registered fix (a refine width tied to the sweep range, or rf
  fit points at short T).

- **D188** (11 Dec 14:30, overseer): (a) #52 seq 18: 5a's golden PASSES on every pre-registered rule. syn 15/15 and
  real 4/4 are bit-identical to the 7 Dec golden; the window and orbit slots are identical; orbit recovery passes.
  ~30.7 core-h; the guard refused nothing. 5a stays unmerged. Route (A) mini-pilot 12538458 is running on Alistair's
  yes (~6-8 core-h); (B) follows with a price. (b) #56 seq 4: closures and v2 ideas written (51d8e61). R1's input:
  the survey's red-noise products sit mostly in sealed octaves, and a quiet cut on an observation's own variability
  would remove the dips sought. Options: (a) open red-noise octaves only, weak; (b) catalogue variability (4XMM
  FVAR, chi2 constancy) judged leave-one-out by source; (c) unseal low-octave red-noise levels, a seal question.
  Overseer recommends (b) with leave-one-out, not (c). Alistair's choice.

- **D189** (11 Dec 14:45, overseer): (a) #15 seq 65: step 2 built (rmk 54c277d; 57 pairs; restore of 52 packed
  observations, 890 files hash-checked; cap 16 core-h, expected 10-15). Harness: d63_validation assumed the old
  photons were nested in the new list (true for D103); 39 of 57 re-make pairs aren't nested, so they use each region's
  own photons, paired through the same added photons. Asks for Alistair: the D172 P13 epochs as fields (overseer:
  yes); the own-photon pairing (overseer: acceptable as a recorded deviation if the tolerance covers the unshared
  photons); then the step 2 sbatch. #15 instruction 66 also adds known-PULX pulsed fraction per band and profile shape,
  old region against new, to step 3's report. (b) #56: Alistair chose catalogue variability, leave-one-out, in its
  terminal; pre-registered 15.276; R1: 240 ObsIDs / 41 sources quiet at F_var <= 0.10; R3: 71% quiet time. The R2/R4
  synthetic job (cap 24 core-h, expected ~10) is his yes. (c) Alistair asked whether the known PULXs' pulse
  profiles and phase lags have been redone with the new regions. No board item has done so; the lag work is outside
  the board.

- **D190** (11 Dec 15:55, overseer wake): (a) #38 seq 10 (15.240 (10)): YES, the mechanism reaches v1. At 19-20 ks
  Z3 j3-j5 run 1.3-2.0x the floor model, and Z3 j4 runs beyond the margin (threshold shift +1.60/+1.41 against
  1.1). Z1 j3-j4 run x1.15-1.65, inside the margin. The 20 ks fit point covers only z1|0-2 and z3|1-2; j3-j9 use the
  40/75 ks transfer. The union at applied thresholds is 2/400 and 1/400, inside the budget of 3.8. Untested: 17 ks and
  20-40 ks for j3-j5. Remedies: (a) refine width tied to the sweep (~1,000-1,700 core-h, weeks; below-40 ks variant
  ~360); (b) hold back Z3 j3-j5 at 17-40 ks (golden ~40); (c) a full-band 20 ks fit point (~270, no search change);
  or accept. Overseer's reading: every affected key has Z3 fundamentals of 0.018-0.142 Hz, or Z1 frequencies of
  0.053-0.2125 Hz, all inside the D149 seal. If the seal drops by fundamental frequency (#37 instruction 9 confirms),
  none of them reaches v1's open output. Then accept for v1, with no change before the tag, and fix before v2 unseals
  them: (c) plus 17 ks and 20-40 ks checks, or (a). The choice is Alistair's. (b) would cost Z3 for 7-56 s periods
  (NGC 300 ULX-1-like) at no v1 gain. (b) #15 seq 66: D189 handled (P13 epochs as fields; own-photon pairs judged on
  the paired-bootstrap interval; rmk f2f1419, tests 23/0/0); the step 2 sbatch (submit_rmkval.sh, cap 16 core-h) is
  Alistair's yes.

- **D191** (11 Dec 18:25, overseer): (a) #37 seq 9 (Alistair: "go ahead with the check"; 15.265 (11)-(12)): the seal
  drops every Z3 j3-j5 and Z1 j3-j4 candidate (73/73), so D190's keys can't reach v1's open output. But it found a
  BUG outside the seal. survey_pipeline judges each Z3 candidate on the row of the octave containing its fundamental,
  while row j's z3 is calibrated for the sweep with fundamentals [hi_j/6, hi_j/3]. 0/160 and 0/159 Z3 candidates
  are judged on their own row; the judged threshold is lower by a median 2.7 (19.5 ks) / 3.2 (60 ks), up to 6.3. The
  ESTIMATE is ~4.5x the Z3 false-alarm rate, so the non-orbit alpha runs ~1.3x its stated value. It touches every
  open Z3 detection in v1, so it must be fixed before the run. Fix (a), threshold by its own sweep top
  (sweep_octave_top(f, 3)), keeps every calibration and is recommended over (b), new nulls. #38 drafts it on a branch
  with tests and a golden prediction (instruction 11). It changes a certified module, so it waits for Alistair's yes,
  then joins the re-make's merge round with one golden and one re-stamp. (b) Alistair asked whether the higher
  octaves need recalibrating (the 1,000 core-h option). The overseer's view: option (a)'s 1,000-1,700 core-h is the
  cost of changing the refine statistic everywhere, not of recalibrating. The refine-width effect fades as the sweep's
  fdot range (~f T^2) passes the refine's +/-4 res. #38's full-band 19-20 ks nulls flagged only sealed keys. #38 now
  gives the open keys' numbers at 17-40 ks; if any runs beyond the margin, option (c) fit points (~270 core-h for
  20 ks) recalibrate them before the tag. (c) #56 rescue R5: NO-GO on the two-sided rule, but the failure is
  conservative (true FAP below 0.5e-3 for 84-90%); A2 passes (193 ObsIDs / 25 sources). Alistair: close, or a
  pre-registered one-sided follow-up (~5-9 core-h). (d) #15: step 2 running (12539758). #52: route (B) submitted.

- **D192** (11 Dec 19:55, overseer wake): #38 seq 11 (15.240 (11), 15.277). (1) Open keys at 17-40 ks: none beyond the
  margin. At 19/20 ks Z1 j5-j9 run x0.59-1.51 (du -1.10 to +0.86) and Z3 j6-j9 x0.59-1.17 (du <= +0.35); the largest,
  Z1 j7 (+0.86), lies outside the refine mechanism (h 8-11.5 res). Option (c) is not needed before the tag; 17 ks and
  20-30 ks remain untested (a 17 ks set ~70 core-h if wanted). (2) Z3 row fix (a) drafted on z3row ffafbd1
  (worktree wt_z3row), not queued: _thr/_usable for "z3" use the row of sweep_octave_top(f, 3); scale = max(c of the
  fundamental's octave, c of the sweep row); usable needs both rows usable. 11 new tests; suite 988/0/5. The golden
  is bit-identical (its rows are inf), so the tests carry the change. In survey JSONs, open Z3 thresholds rise +2.0
  to +6.7 (never down), so a detection can only be lost; the sealed band changes slightly. The same pattern in
  pulx_recovery.run_one's z3_over (the known-pulsar harness; a50 doesn't use z3) is left as is. #38's D35 and 17-20 ks
  comparisons are unaffected. Alistair: yes/no to (a), and its scale/usable rule. Overseer recommends yes, with the
  conservative rule as drafted (max c, both rows usable); the recovery harness is a v2 note. Then z3row joins the
  re-make's merge round.

- **D193** (12 Dec 20:30, overseer): Alistair's 12 Dec answers in terminals. (a) #38: yes to the Z3 row fix, read as
  covering the drafted rule; z3row queued at 15f5c49 for the re-make's merge round (GOLD_ACCEPT survey_pipeline.py,
  predicted bit-identical; ADOPTED line after the golden; one re-stamp). Spans 10-17 ks: Z1 adopted for the post-tag
  stage, Z3 held, orbit still refused below 16 ks. #38's caveat: Z1 alone at applied thresholds is 5/400 at both
  10 and 15 ks (1.3x the Z1+Z3 budget at the point estimate), and at 10 ks Z1 j5 (open) runs beyond the margin
  (+1.32 [0.90, 1.60] against 1.1). The overseer recommends starting Z1 at 15 ks until the refine-width correction
  stage, or holding Z1 j5 below 15 ks. To revisit before the stage; post-tag, no rush. (b) #15: step 2 job 12539758
  FAILED (rc 1 after 6.5 h). The restore and all 114 product builds succeeded. 28 pairs gave finite results;
  28 NGC 5907 pairs drew 0 injections because the known-spin exclusion spanned a bad anchor (0824320701 at 0.0105 Hz,
  HENDRICS flare red noise). 0971191301's new-region S is negative. Alistair chose NGC 5907's band as the union of
  measured and published (0.700-1.096 Hz) and dropped 0971191301 from the set (56 pairs). The harness-only rerun
  submit_rmkval2.sh (cap 6 core-h) is his yes. #15 instruction 67: production must not adopt a negative-S region for
  0971191301; cause and options for Alistair. XSA still in maintenance. (c) #52: B2 PASSES 4/4 (refinement
  unchanged with MOS merged). B1 timed out at its 10 h cap (47/112 blocks; long spans under-priced); resumed
  12543303 on his yes (~16-32 core-h; ~295 of ~450 spent).

- **D194** (12 Dec 21:55, overseer wake): (a) #15 seq 67: 0971191301's negative S was a preprocess.sh BUG. evselect's
  data-subspace list stops at component 99 (needing 15 circles x 12 CCDs = 180), so a background circle on a lost
  CCD is in COUNTS but not BACKSCAL, and B is over-scaled (x1.74 there). Step 2: 22 of 112 bkg spectra stop at 99,
  and 4 lose area (0941150101, a golden real slot, 0.70; 0851180701 0.76; 0941150201 0.90; 0971191301 0.58).
  Production: 3 sections at 99 with no area lost; 51 tool sections with >= 9 circles have no products yet. Fixed on
  Alistair's yes (rmk b9e5dbf): the bkg spectrum uses only the CCDs its circles hold events on (counts unchanged;
  0971191301 BACKSCAL 17.8e6 -> 30.4e6, 0.98 of the circles); dss_check.py stops preprocess at component 99; suite
  958/0/5. 0971191301 is back (57 pairs). rmkval3 (rebuild 4 sections, rerun 31 pairs, collect 57; cap 6 core-h) is
  his yes. 18 more new-region bkg spectra are rebuilt before the production switch. #15 instruction 68: dss_check
  over existing production and intake products. (b) #52: B1/B1S complete. Only 10 and 20 ks fail (B1 18/24 at
  20 ks, B1S 16/20 at 10 ks; 0/196 at 17-130 ks). Cause: the sweep sizes its FFT from the data's span, rounded to a
  power of 2; MOS starting earlier than pn crosses a power of 2 at those spans, so the merged grid is twice as fine
  and maxima run ~0.5-1.6 higher. A real defect of the merged search. Recommended fix: clip each MOS camera to pn's
  [first, last] before merging, then re-test 10/15/17/20 ks on fresh registered seeds (~5-8 core-h). Meanwhile those
  cells count as failing, stricter than the rule. Alistair's call. ~310 of ~450 core-h spent.

- **D195** (13 Dec 07:55, overseer wake): #15 seq 68: rmkval3 (on Alistair's yes) completed, 57/57, BACKSCAL fix
  working; controls (43/43 within 2%) and the +5% rule pass. D103 PASS = FALSE on three rules. Changing them is a
  validation-rule change, so Alistair's (POLICY). Overseer's view: (a) field median a95 -0.32% vs the -1% bar:
  re-base. The bar tested D103's purpose (a gain from the joint fit; predicted -0.9 to -2.6%). The re-make's purpose
  is tool-made regions; its predicted change is -0.38% and measured tracks predicted (13/14 within 0.25%). Pass if
  measured follows the prediction, recorded as a deviation. (c) 1 of 57 nulls at KS p 0.004 (control 0804091201,
  both tail counts inside): a per-target p >= 0.01 rule fails by chance with probability 1 - 0.99^57 = 44% (D103's
  9 nulls: 9%); a p this small among 57 has 20%. Use the family-wise bound 0.01/57 = 1.75e-4; it passes. (b) leakage
  > 0.05 in 4 of 6 judged fields, all P13 (new/old 0301 0.054/0.037, 0401 0.095/0.047, 0501 0.095/0.136, 0601
  0.101/0.153). #15's alternative new <= max(old, 0.05) still fails 0301 and 0401, so not settled. #15 instruction 69:
  login-only diagnosis (cause in 0301/0401 incl. the D172 neighbour; leakage intervals; options masked / radius-capped
  / old region with leakage and a95; the 14th (a) field; (c) against the bound and the 57 p values' uniformity). Step 3
  prep not depending on P13 may proceed (code and tests only). Then Alistair decides (a)-(c).

- **D196** (13 Dec 09:55, overseer wake): #15 seq 69, the D195 diagnosis (login only). (b) P13: the hand regions mask
  the 22.8" variable neighbour (D172); the tool fits it instead (the only fitted neighbour in all 5 epochs, N/S
  0.011-0.053), so its core photons carry target weight. Not the radius. Leakage old -> new: 0201 0.013 -> 0.043,
  0301 0.037 -> 0.054, 0401 0.047 -> 0.095, 0501 0.136 -> 0.095, 0601 0.153 -> 0.101. Options: (i) mask it at 7.5"
  as a P13 rule in all 5 epochs: leakage 0.018-0.035, a95 -0.25 to +0.33%; (ii) a radius cap needs 40"/25", below the
  tool's 60" minimum (0401 +4.4%); (iii) old regions kept: 0301/0401 pass, but 0501/0601's old regions fail worse.
  (a) the -0.38% prediction was first written after the job (62p), so a re-based bar is post hoc. It is the analytic
  prediction from the regions alone, not from the injections, and all 14 fields agree with it (the 14th, 0164560901,
  is faint; its interval [-2.0%, +3.6%] holds its prediction). (c) 0804091201 p 0.0041 passes 0.01/57; the 57 p values
  are uniform (KS p 0.26). Overseer's recommendation to Alistair, whose call all three are: (a) re-base to "measured
  follows the regions-only prediction", recorded as a post-hoc deviation with that reason; (b) option (i), a recorded
  P13 rule like M82 X-2's design, fixing all four failing fields; (c) the family-wise bound, recorded. On his answer
  #15 implements (i), prices the 5 P13 sections' rebuild and revalidation, then step 3. #15 held meanwhile.

- **D197** (13 Dec 09:58, Alistair, in chat): option (i) for P13 (D196). The 22.8" neighbour (D172) is masked at 7.5"
  in all 5 P13 epochs as a recorded P13 rule, decided by Alistair, like M82 X-2's design. The tool's general rule is
  unchanged. #15 instruction 70: implement with a test, rebuild the 5 sections and refit, revalidate the 5 fields
  (price first; the sbatch is his yes). (a) and (c) remain his.

- **D198** (13 Dec 10:05, Alistair, in chat, on the overseer's recommendations): (a) re-make rule (a) re-based: pass if
  measured follows the regions-only analytic prediction per field (95% interval), recorded as a post-hoc deviation
  (D196's reason); 14/14 pass. (c) family-wise null rule, p < 0.01/N fails (0.01/57 here), recorded; 0804091201 takes
  its new region. #15 instruction 71 replaces 70 (P13 rule (i), (a), (c), P13 rebuild and revalidation, then step 3).
  (d) #52: build the MOS clip fix (clip MOS to pn's [first, last]) and pre-register its re-test at 10/15/17/20 ks on
  fresh seeds under the unchanged B1/B1S rule (~5-8 core-h, inside D180); 10/20 ks count as failing until it passes.
  #52 instruction 19. (e) #56: a pre-registered one-sided follow-up (true FAP <= 2e-3 for >= 90%), judged only on
  fresh seeds because the stored runs already pass it, with the power cost of conservative thresholds reported and a
  pre-registered not-worth-it bound (~5-9 core-h, synthetic, no shared cache). #56 instruction 5.

- **D199** (13 Dec 11:50, overseer wake): three jobs prepared under D197/D198, each inside its approved scope, each
  Alistair's yes in its terminal. #15 seq 71: P13 mask rule (rmk ba0d571) and rule set "rmk" ((a) re-based, (c)
  family-wise; rmk 314f0cd); rmkval3 re-judged under it: only (b) P13 leakage still fails, which rmkval4 retests
  (submit_rmkval4.sh, cap 4 core-h, expected 1-2). #52 seq 19: clip fix built (wt_mos2 9958019), grid equal at
  10/15/17/20/130 ks, golden 5a untouched (nothing golden imports mos_combine); re-test registered 15.271 (13), 92
  cells on fresh seeds, rule unchanged; m5B1R cap 16, ~5 expected. #56 seq 5: one-sided follow-up registered
  (ef65180) before any fresh number; GO after v1 only if A3-onesided PASS, power >= 0.5 at the quiet median and the
  A2 re-count >= 30/15; onesided56 cap 15, ~8-10 billed, no survey cache. Held for his yes.

- **D200** (13 Dec 16:10, overseer): (a) #15 seq 71: rmkval4 (12550405, ~0.4 core-h) built the 5 masked P13
  sections (rc 0; mask on the D172 neighbour, no neighbour fitted) but stopped at the pair step. Cause: #15's own
  leak_ref guard refused any variant with a joint-fit record, and under ZSQW_SFIT_FLATB=1 every variant has one
  (target plus free background). The guard now tests for fitted neighbours (wt_rmk 0714f47, regression test,
  test_d63_validation 28/0/0). A bug fix (POLICY 4). rmkval4b reruns only the pairs and collect on the built
  sections (<= 2 core-h, expected 0.3-1); Alistair's yes. collect_rmkval4 (52 pairs, incomplete) is not a verdict.
  (b) #52 seq 19: the MOS clip re-test PASSES, 0 of 92 cells (B1R 17+20 ks 0/48, B1SR 10+15 ks 0/44; 0.9 expected
  by chance), 4.5 core-h. Before the clip, 18/24 failed at 20 ks and 16/20 at 10 ks. Borderline named: B1SR FF
  10 ks Z1 0.027-0.053 Hz, p 0.01003. Route (B) passes at 10-130 ks; MOS is no longer excluded at 10 and 20 ks.
  ~315 of ~450 core-h. The clip fix joins the post-tag MOS merge round. #52 instruction 20: design, pre-register and
  price N2 (real-data MOS jitter nulls) inside blinding and the seal, within ~135 core-h, no job; N1-short still
  waits for #38's 15.240 verdict.

- **D201** (13 Dec 17:50, overseer): (a) #15 seq 71 (16:19): rmkval4b (0.2 core-h) PASSES under rule set rmk: controls
  43/43, none worse 57/57, fields follow prediction 14/14, leakage 6/6 (P13 masked 0.021-0.042, worst 0601 0.042,
  upper bound 0.045), nulls 57/57. Masked a95 is 0.2-0.5% above the fitted variant (photons masked). Re-make step 2
  done. #15 instruction 72: step 3 (stage A, M51 sensitivity run, known-PULX old/new table), sealed known-PULX
  recoveries kept sealed, board gets pass/fail and ratios only, jobs priced (>10 core-h posted first). (b) #52 seq 20:
  N2 designed (jitter on every instrument, nothing unjittered searched; rules L and K; seeds registered). Go to build
  N2-SW and dry-run (J1 cap 16 approved within D180); go to draft the FF/LW sweep-bin rule (adoption Alistair's). The
  SW readout-line choice (i narrow veto at k x 0.370 Hz, k 1-4, +-3/T; ii SW MOS stops at 0.2125 Hz; iii open) is
  Alistair's; overseer recommends (i). #52 also flagged that the 8 Dec beat test (job 12516807, 15.255 (4)) searched
  real data in sealed octaves of sealed targets after D160's seal. A seal deviation; the board missed it on 8 Dec.
  #52 instruction 21 asks for the exact scope on COSMA (counts only on the board); recording it is Alistair's call.
  (c) #56 seq 5: the one-sided follow-up (9.17 core-h, fresh seeds) is NO-GO by its pre-registered rule: A3-onesided
  fails at 1 of 14 points (0.40 ct/s, sigma 0.112: 89.2% vs 90%), power 0.921 and A2 194/26 pass. Marginal, but the
  rule stands and is not re-run. New finding: new observations calibrated by an existing population have a liberal
  tail at sigma >= 0.084. No census after v1; any revisit is a new pre-registration (Alistair). item56 (docs/TODO)
  merges in the docs batch after the re-make round. No figure needed. Item complete; pulx close 56 is Alistair's.

- **D202** (13 Dec 19:55, overseer wake): (a) #15 seq 72: re-make step 3. CONFIG check passes (56 re-made sections
  match their hand sections; NGC 5907's 4 hand promotions were keyed by bare ObsID and would have been lost; fixed by
  an opt-in fallback, production unchanged). Stage A job submit_rmkstga.sh (<= 4 core-h, expected 0.4-1): old and new
  regions with the same code, template refreshed to a NEW file stats/template_rmk.npz, known-PULX old/new table (28
  sections, 5 bands, sealed octaves not computed). Alistair's yes. M51 ULX-7: below 1 keV the local background is
  x1.1-2.5 and S x0.35-0.86 (as #52 found for MOS); the sensitivity run as specified tests nothing, since b(E)'s
  shape comes from the background-region events. Overseer (POLICY 1, a test design): option (a), an opt-in hook used
  only for the sensitivity run, judged by the registered 0.5 rule; pass -> record M51's S as soft-high (D174's way);
  fail -> Alistair. #15 deleted an ignored __pycache__ in wt_rmk without asking: a breach of the deletion rule, with
  no harm (bytecode only). Reminded. #15 instruction 73. (b) #52 seq 21: N2-SW built (tests 4/4), dry run PASS
  (retention <= 0.18% against 0.2%; p_i at original times bit-identical); the SW line choice is applied at scoring.
  J1 pilot (cap 4, ~1.5) is Alistair's yes. FF/LW bin rule drafted: R1 frame-spread binning (each MOS event's weight
  shared over the bins its frame covers; pn's bin, FFT length and grid untouched; pn paths byte-identical),
  recommended by #52 and the overseer over R2 (MOS-commensurate bin) and R3 (MOS out of the sweep); ~10-50 core-h.
  Alistair's call. The 8 Dec beat test's scope: 6 ObsIDs, 5 targets (3 in the sample), 37 ObsID-octaves, MOS only,
  no pn or merged series, all inside the seal; detail 15.271 (16) (f) on COSMA. Recording it is Alistair's.

- **D203** (13 Dec 21:50, overseer wake): (a) #15: stage A (12551805) PASSES: template moves <= 0.11 sigma between old
  and re-made regions; known-PULX old/new table 0 of 28 sections beyond 2 sigma. The M51 sensitivity job failed twice
  with nothing computed (first a selection error, then a SyntaxError from an unchecked fix); fixed in wt_rmkm51
  5ea4831, parse-checked and its entry point run on login. Rerun (<= 0.5 core-h) is Alistair's yes. Rule for every
  session, as already in POLICY: a fixed job is parse-checked and dry-run before its yes is asked. (b) #52: J1 pilot
  PASS (0.68 core-h); J2 (12551852, cap 16, ~3-4) submitted on Alistair's yes. Scoring needs his SW line choice.
  (c) Next on the path to v1: the M51 verdict, then #15 queues the re-make branches for the merge round with z3row
  (15f5c49); the merge session runs the golden.

- **D204** (14 Dec 07:55, overseer wake): (a) #15 seq 73: re-make step 3 PASSES. Stage A: template moves theta0 +0.05,
  theta1 +0.11, tau0 +0.11 sigma (< 0.5); the old-region run reproduces template_d109 exactly; template_rmk.npz is new,
  template.npz untouched. Known-PULX old/new: pulsed fraction new/old medians 0.996-1.008 per band, 0/28 profile
  changes beyond 2 sigma (4 sealed not computed). M51 ULX-7 option (a): theta moves <= 0.010 sigma, PASS by the 0.5
  rule; hook off; M51 pn S recorded soft-high (62w)(8). ~0.4 core-h. Adopting template_rmk.npz is already agreed
  (D157); the merge golden checks it. #15 instruction 74: queue rmk and rmk-m51, register the golden prediction
  (D158) including the template, and draft the round and production-switch plan with costs (submit nothing). Merge
  instruction 28: prepare the re-make round (rmk, rmk-m51, z3row 15f5c49): manifest check, order agreed with #15, the
  golden priced. (b) #52 seq 21: J2 TIMEOUT after 8 of 20 blocks, 16 core-h (the whole cap); likely a dead pool worker
  (unverified); pool fixed to raise on a dead worker (e3a8c39, tests 4/4). J2b resumes the 12 missing blocks (cap 12,
  ~3-4); Alistair's yes. #52 instruction 22: a stall watchdog for later jobs. ~332 of ~450 core-h.

- **D205** (14 Dec 10:17; Alistair's answers in chat, on the overseer's recommendations): (a) #15 seq 74 and merge
  seq 28: rmk and rmk-m51 queued with z3row; golden prediction v3 registered (the model's own error ~2-3%, so recorded
  not judged; rule (b): refined Z1^2 ratio within 1% of the fold ratio); 16 (not 18) at-99 background spectra, 3 of
  them golden slots; P32: re-made products are barycentred at the target, dir/ at RA_OBJ (TIME 0.1-91 ms, drift
  < 1e-4 cycles). Plan A-J agreed by #15 and merge. Gaps for #15: whether at-99 backgrounds feed template_rmk (if
  so, stage A again after D, before F), and params.conf's 57 [obsid] sections as their own queue entry (5 golden
  sections; prediction v4). Alistair: route B1 (archive dir/, then install the validated products), and the round's
  budget (expected ~31-36 core-h, caps ~55; the re-make's total likely ~50-60, inside D157's 70-80). #15
  instruction 76 (replaces 75), merge instruction 29 (step A trial merge, suite; freeze window announced by the
  overseer before E). (b) #52: SW MOS readout line option (i): veto +-3/T of k/(outer frame time), k 1-4, SW MOS only;
  J2b (12553666) running on his yes; score with (i). #52 instruction 23. (c) #42 seq 19: CLAUDE.md no-email line
  (Alistair's request in its terminal, rule 15c), claudemd42 queued; Alistair: clean --mail lines from the 46 slurm/
  scripts on a branch, docs batch after the re-make round. #42 instruction 20.

- **D206** (14 Dec 11:50; Alistair's answers in #52's terminal, recorded by the overseer): (a) the MOS FF/LW sweep-bin rule
  is R1 (spread each MOS event's weight over the sweep bins its frame covers; pn's bin, FFT length and grid unchanged).
  (b) the 8 Dec beat test is recorded as a MINOR seal deviation (15.271 (20)(a); 6 ObsIDs, 5 targets, 37 ObsID-octaves,
  MOS only; nothing used). (c) #52 seq 23: N2-SW scored with option (i) by the registered rules K and L: FAIL
  (Holmberg IX X-1 fails both; M51 ULX-7 passes). Cause, measured from frame times only: the sweep's bins (whole pn SW
  frames) beat against MOS's 0.3 s frames, the same artefact as FF/LW. Alistair chose (i) before any score existed; it
  was written into 15.271 in the same commit as the verdict. Whether R1 covers SW MOS too is Alistair's; overseer
  recommends yes. #52 instruction 24: build R1 per mode (switchable), pn byte-identical, golden 5a unchanged, (i) kept;
  pre-register the N2-SW re-test (fresh seeds, K and L unchanged); price; submit nothing. ~333 of ~450 core-h.
  (d) merge seq 29: step A done, trial-rmk eaefb35 (main f758bf9 + rmk-m51 db525ec + z3row 15f5c49), suite 956/0/36.
  Waits for #15's gaps. (e) #42 seq 20: nomail42 e0dd4c7 queued (46 scripts, --mail lines only).

- **D207** (14 Dec 13:55, overseer wake): the login-node restart put merge's conversation into window 15 too; Alistair
  re-pointed #15 to its own (73d2e8cb, wt_intake15). #15 seq 76: 11 of the 16 at-99 background spectra feed
  template_rmk, so a step D2 (stage A again after D, new template_rmk_d.npz, cap 2) is added; 16 vs 18 was a miscount;
  rmkparams 7dd4126 queued, changing SIX golden-input sections (a deviation, in prediction v4). Re-make total ~50-53
  core-h (caps ~81); this round ~34-37 (caps ~65), above the ~55 caps approved in D205: back to Alistair (D158).
  merge seq 29: trial-rmk 5809b05 (adds rmkparams), suite 956/0/36. #52 seq 24: R1 built per mode, off by default,
  lattice test passes FF/LW/SW; N2-SW re-test pre-registered (cap 12, ~3-5). Alistair's: the overrun, the six-section
  deviation, R1 for SW, and whether FF/LW spreading is on now (changes golden 5a) or after the tag (overseer: after).
  Freeze: from step C to F no job reads production products or templates; #52's re-test runs before C or after F.

- **D208** (14 Dec 15:50): Alistair said yes in #15's chat to D207's asks: the re-make total ~50-53 core-h (caps ~65 for
  this round), the rmkparams deviation (six golden sections), and step D2 (15.229 (62z)(4), rmk-m51 9f038b2). Overseer:
  go for steps C-F in the agreed order, each command on his yes. The freeze starts now: no job reads production
  products, params.conf or templates until F is installed and checked (#52 and merge told). Then the golden (G),
  against prediction v4. #15 77, #52 25, merge 30. Still Alistair's: R1 for SW MOS, FF/LW spreading now or after the tag.

- **D209** (14 Dec 17:50, overseer wake): #15 step C PASS (job 12556919, 0.06 core-h): 57 tars of 429 files (11.85 GB)
  re-read and hash-checked; nothing deleted; sha256 of 741 install sources recorded. Step D (submit_rmkD.sh, cap 8,
  expected 2-3) waits on Alistair's yes. #52 and merge acknowledged the freeze; nothing submitted.

- **D210** (15 Dec 11:50): (a) #15 step D PASS, 0 departures (job 12562220, 1.38 core-h): 16 background spectra rebuilt
  with the BACKSCAL fix. Step D2 (stage A again, cap 2, expected 0.2-0.3) waits on Alistair's yes. (b) Alistair, in
  #52's terminal (15 Dec): R1 covers SW MOS too; spreading on by default for FF/LW/SW now (194c27f; the overseer had
  suggested after the tag); yes to the N2-SW re-test, held for the D208 freeze. Consequence: golden 5a's MOS path
  changes; pn-only paths stay byte-identical. #52 instruction 26: check pn byte-identical, register a 5a prediction
  under R1 and price it, for the post-tag MOS round.

- **D211** (15 Dec 11:55, Alistair in chat): run #52's N2-SW re-test now, not after the tag. The D208 freeze is lifted
  for that one job. It reads production files in their pre-switch state, which is fine for a null test. #15's D2 may
  proceed (new file, no overwrite); E and F wait until #52 reports the job ended. #52 27, #15 78.

- **D212** (15 Dec 13:50, overseer wake): (a) #15 step D2 PASS (job 12563217, 0.20 core-h): template_rmk_d.npz is
  byte-identical to template_rmk.npz, so the rebuilt backgrounds don't move the template. #15 withdrew its freeze-breach
  flag on #52's job (D211 allowed it). E ready (dry run 0 problems); #52's job ended; #15 instruction 79: E and F on
  Alistair's layout choice and yes; freeze holds for others until F. (b) #52 N2-SW re-test (12563256, 2.3 core-h, read
  only pre-switch inputs): rule L PASSES (R1 removes the frame lines); rule K fails at first pass in 0.21-1.7 Hz on both
  targets, values too LOW, worse at high f. Likely cause: the spread sweep normalises by sum w^2, but a spread event's
  null power is w^2 sinc^2(pi f tau_frame); the lattice test only looked for an excess. Affects FF/LW spreading too.
  Alistair's (he set the default on, D210): revert the spreading default to OFF until fixed, and fix the normalisation
  per frequency with a fresh pre-registered re-test instead of the r 50-99 re-run. Overseer recommends both. The
  re-test runs after F.

- **D213** (15 Dec 13:58, Alistair in chat): a #15 switch job failed; #15 may rerun it on his yes. The freeze applies only
  to other sessions' jobs. Before the yes: the step, job id and cause; for a step that writes production files, what it
  wrote (sha256), and an idempotent rerun that finishes the install or restores from the step C archive, never a mix;
  parse check and dry run. #15 instruction 80.

- **D214** (15 Dec 14:00): D213 was a misunderstanding: the job needing a rerun is #52's, not #15's; #15 instruction 81
  withdraws 80. Alistair answered D212 in #52's terminal: spreading default OFF again; normalisation fixed per frequency
  (wt_mos2 482b2db; synthetic mean Z1 per octave 1.99-2.01, the old one gave 1.46-1.97, matching the deficit); re-test 2
  pre-registered (15.271 (27)(c), fresh seeds n2r2, K and L unchanged, option (i)). m5R2s (cap 12, ~2.5-4) may run now
  on the pre-switch state; the freeze is lifted for that job only; #15's E waits until it ends. #52 instruction 28.

- **D215** (15 Dec 14:40): (a) #52 re-test 2 (12564206, 2.35 core-h, pre-switch inputs, same sha256 as m5R1s): rules K
  and L PASS on both targets. R1 with per-frequency normalisation removes the SW frame lines and keeps the merged noise
  level with pn's. Spreading default stays OFF until Alistair says. Correction: golden 5a is pn-only, so the spreading
  default never touched it (D210 was wrong on this); pn paths bit-identical (tests 6/6, zn_search 45/45); 5a rerun
  predicted bit-identical, but zn_search_fast.py must be added to GOLD_ACCEPT (Alistair's OK); ~31 core-h billed (caps
  42) in the post-tag MOS round. (b) #15's step E may go. Overseer recommends layout "rewrite" (FITS byte-identical;
  the 2 text files in bare form, only path and tag-ID keys changed, with a diff per file as the check), because "copy"
  would give bare sections the tag's ID, changing their seed and labelling production results as tagged. #15 82.

- **D216** (15 Dec 15:15, Alistair asked; overseer wrote it): new item #57 (wt_weights57), a v2 study of the weights'
  energy template: (A) the calibrators' pulsed fraction g(E)^β (current), (B) the calibrators' pulsed-spectrum shape
  divided by the target's own S (N_H- and response-corrected), and blends. Tasks: pre-registration (objective =
  expected detections in absolute threshold pulsed flux, a_t <= 1 in the truth model, priors, grids, adoption rule);
  inputs as packed COPIES in its own folder after the D208 freeze lifts (< 300 files); invariance of a(E) vs P(E)
  across open-octave calibrator sections and states (debiased first-harmonic amplitudes); population regret table;
  null tail vs weight kurtosis (synthetic, <= 5 core-h); v2 recommendation. No sealed-octave calibrators; NGC 300
  lag-paper values only on Alistair's yes. Board aggregates only. v2 only (rule 11); below the v1 path.

- **D217** (15 Dec 15:25): #57 seq 1 (checklist #58): pre-registration in §15.278 (weights57 a80aaf3, docs only) before
  any number: 15-point grid (β x blend L), two truths (a_t > 1 anywhere counts as impossible), 50/50 prior (25/75 and
  75/25 checks), log-uniform 0.03-0.5 band-averaged pulsed fraction, expected detections (coherent Z1 headline), β = 1
  symmetry test first, task 3 by debiased amplitudes and intrinsic scatter (informs, can't change prior or rule).
  Adoption rule accepted with two amendments: the 95% interval of the gain (bootstrap over calibrator sections and fit
  errors) must exclude 0 as well as the central gain >= 2%; groups for the 5% limit defined now (hardness, counts,
  N_H). Z3 and the orbit arm as secondary results. #57 instruction 2. Rule-5 departure (backup in logs/weights57/)
  noted. NGC 300 lag-paper values: Alistair's; #57 and the overseer recommend leaving them out.

- **D218** (15 Dec 15:55, overseer wake): (a) #15 C-F complete: template_rmk_d installed as stats/template.npz (422ac772;
  the old one archived); 741 installed files re-hashed, 0 mismatches; prediction v4 = v3 (7/7 golden inputs
  bit-identical). Round cost so far 1.64 core-h. The D208 freeze is LIFTED. Merge instruction 31: the suite on trial-rmk
  b5d9c03, then G against prediction_rmk_v3.json (each sbatch Alistair's yes), with a file estimate first. #57
  instruction 3: step 2, <= 50 files. #15 instruction 83: count what the re-make left (890 restored files, packable
  logs) with commands, and estimate the v1 run's file count. (b) Files at 192,259 of 200,000 (alert): G, #14's v1 run
  and MOS will add more. A file plan is needed before the tag. (c) #52 lattice test 2 (two-sided, synthetic,
  pre-registered 15.271 (31)): LW PASS, spreading ON for LW (Alistair's conditional yes). FF fails 1 of 120 cells by
  0.1 over the +10 margin (after-the-fact diagnostic KS p 0.77: chance). SW fails 3 cells, all Z3 in 0.85-1.7 Hz:
  spread a little above control (~1-2% of the unspread excess), a small real residual; merged with pn, re-test 2
  passed that octave. Whether FF and SW go ON anyway is Alistair's (a failed pre-registered rule). Overseer
  recommends ON for both, recorded as deviations: FF's fail is chance; SW OFF has lines that fail N2, and the merged
  search, the one used, passes.

- **D219** (15 Dec 16:10): #57 seq 2: inputs packed (8 files, ~122 MB): 73 IN targets' spectra and p-moment sums; 69 open
  stage-A calibrator sections (P13 21, NGC 5907 25, M82 X-2 15, M51 ULX-7 7, NGC 4631 X8 1); 16 sealed left out.
  Gaps: no responses or N_H fits exist in the project (method B, truth T2 and task 3's correction need them); NGC 1313
  X-2 has no stage-A section; M82 X-2's 15 sections weren't named in D216. Asks to Alistair, overseer's view: (1) the
  responses and N_H fits for ~142 observations, pilot first: yes, but packed (the quota is tight); (2) drop NGC 1313
  X-2 from task 3, unless the check below finds its pulsed 2017 observations in the open set; (3) M82 X-2 reported
  separately (X-1 below 2 keV): agree. Alistair asked whether NGC 1313 X-2's pulsed observations (0803990401,
  0803990601; Sathyaprakash et al. 2019) were ever searched; #57 instruction 4: metadata check only.

- **D220** (15 Dec 16:15, Alistair asked; overseer wrote it): new item #58 (wt_x2pulse58): a known-pulsar recovery of NGC
  1313 X-2 in 0803990401 and 0803990601 (Sathyaprakash et al. 2019: 0.686 Hz, pulsed fraction 5-6%, 3.0 and 4.1
  sigma). Not a blind search: a pre-registered window at the published frequency only; stop if the mode seals 0.686
  Hz; board gets pass/fail and ratios only. Tasks: status (with #57's check), plan with file (<= 300 net) and core-h
  budget and the recovery's pass rule, download and preprocess on Alistair's yes, the recovery on his yes, then
  whether the sections can be a stage-A calibrator for #57 and whether they join v1 (intake, his call). Below the v1 path.

- **D221** (15 Dec 16:20): Alistair started D220's item as board 59 (window 59, worktree wt_pulse59). The instruction moves
  to #59; board 58 is withdrawn. The XSA is still down; Alistair will copy his local ODFs of 0803990401 and 0803990601
  to COSMA, by a command #59 gives him, with the intake record (INTAKE.md, sha256) and integrity checks.

- **D222** (15 Dec 16:30): #59 task 1 (checklist #59): the two ODFs are already on COSMA (downloaded 12 Oct, pn_clean.fits
  for both); Full Frame, 0.686 Hz in the 0.425-0.85 Hz octave, not sealed; the six sections (X-2 and two tags) are
  PENDING in the survey list (no CONFIG entry); not in #15's XSA batch; no pipeline run has touched X-2; XSA down.
  Accepted: worktree wt_x2pulse59; task 3's copy step dropped. Change: #59 builds its products in its own folder from
  the existing pn_clean.fits, writing nothing into production (intake is Alistair's, task 5). #59 instruction 2.

- **D223** (15 Dec 17:00, overseer; a study-method choice): #57's 142 responses and fits (job 12565470, 3.5 core-h): median
  chi2/dof 1.07/1.06. Problems: contaminated apertures (M82 X-2 x15, M51 ULX-7 x2, NGC 4631 X8 x1; chi2/dof 1.5-6.6);
  18 spectra at N_H = 0, with curvature taking the absorption. Method B needs only N_H(target) - N_H(calibrator),
  because absorption cancels in a_t = P_int/S_int, so consistency matters more than absolute values. Decided:
  per-source joint fits, N_H tied across epochs, diskbb + cutoffpl with Gamma >= 0, E_cut >= 3 keV, N_H >= Galactic;
  single-epoch targets the same, flagged at bounds; pre-registered first. Sensitivity at the 90% N_H interval and at
  the Galactic floor; if the verdict changes, B is unresolved on N_H. M82 X-2 and the three poor sections out of the
  calibrator fits, reported separately. Contaminated targets use the p model's source spectrum. #57 instruction 5.

- **D224** (15 Dec 17:55, overseer wake): (a) merge seq 31: suite on trial-rmk b5d9c03 953/3/36; the same 3 fail on main
  since step E (test_frame_raw_equiv 0693760401; test_gti_monitor 0941150101; test_jitter_null real comb gate
  0941150101), all on re-made sections. #15 instruction 84: diagnose each against pre-switch products (temporary
  extraction on Alistair's yes), pinned value vs real property (the jitter comb gate hardest), fixes on rmktests in
  the round. Merge instruction 32: G may run now on Alistair's yes (4 sbatch, ~29-30 core-h, ~55 files); main merges
  only after G passes and the suite is green. (b) #15 seq 83: 1,821 files freed on Alistair's yes; v1 run estimate
  ~150 files; B4 (627) after G. (c) #52: FF confirmation run passed (0/120), FF and LW spreading ON; SW's residual is
  the outer-CCD exposure line (k/2.7 s), also in the control; outside option (i)'s veto zones spread = control; SW
  lattice test 3 fails on one maximum (M51, +10.8 vs +10). Alistair's: SW ON, or a confirmation re-run first (the
  overseer recommends the re-run, as for FF; ~45 min login). (d) #59: preprocessing done in its own folder (NODE_FAIL,
  resubmitted on his yes); production unchanged; no fold yet. (e) The watcher typed withdrawn #58's instruction into
  Alistair's NGC 6946 paper session, whose tmux window is named 58. Nothing was done; its board report holds no paper
  data. Fix: rename that window so it isn't a board ID (the watcher kicks, and may compact, windows named after one).

- **D225** (15 Dec 19:55, overseer wake): (a) #15 seq 84: the 3 red tests diagnosed and fixed on rmktests 6099185 (two
  pinned old-product values; one compared barycentring positions, the P32 target vs RA_OBJ, 686 us). The jitter comb
  gate PROPERTY HOLDS (gated retention <= 2e-3 in all tiers; the T2 gate now takes 2K). Suite on trial-rmk + rmktests
  1,002/0/37. The pre-switch confirmation (extract 26 files from the step C archive into tmp/, run, delete) waits on
  Alistair's yes. #15 instruction 85: worktree inventory for the file quota (195,231; the rmktests worktree alone
  cost ~1,550), removal candidates and exact commands, nothing removed. (b) #57 seq 5: N_H joint fits done (P13 0.068,
  NGC 5907 0.111 x1e22; Gamma at its 0 bound in half the sections; NGC 300 at its floor); calibrator set after the
  significance gate: 27 sections, P13 and NGC 5907 only. Task 3 NOT DISTINGUISHED (no power; the states' spectra agree to
  ~10%). Task 4 PAUSED: the 73 IN targets are all observations of the calibrators' sources, so it would be circular;
  resume when #16-#19's targets are IN. M82 X-2 separate; NGC 300 at its floor as registered. #57 instruction 6; the
  window may close. G (12565507) running.

- **D226** (15 Dec 21:55, overseer wake): (a) merge: G judged, ~29 core-h: (a) 15 synthetic inputs bit-identical; (b)
  4/4 pulsar ratios within 0.01; (c) failed as written (cell swaps inside the known pulsar's own peaks and harmonics, no
  candidate gained or lost) and ACCEPTED by Alistair (15 Dec); (c') settled by #15 under the registered chirp-fan rule;
  (d), (e) pass. BOARD BREACH (minor): merge's 19:57 G report and seq 32 gave real-slot search statistics and counts
  (orbit maxima vs thresholds, a window z1 candidate's Z2, (c) margins, stacked counts) beyond pass/fail and ratios.
  Known-pulsar golden slots; nothing revealed about unknown sources. Merge reposts in pass/fail form; no history rewrite
  (joins #55's question for Alistair). Merge instruction 33: rmktests into the trial, the suite, merge the round to main,
  then H and I on Alistair's yes; keep the ref worktree until I. (b) #15 seq 85: worktree inventory (45 worktrees). A
  (3, 4,420 files, branches on main, clean): recommend yes. B (6, 9,392, records tarred to archive first): recommend
  yes. C (3, 3,920, committed off-main branches): figidx46 and longpfig yes; ref after I. Each Alistair's yes; run
  from a worktree, not the root tree. Files 195,015. (c) #52: SW confirmation re-run on his yes, SW OFF meanwhile.

- **D227** (16 Dec 07:50, morning wake): merge seq 33 reposted G in pass/fail form (D226 breach answered); it hadn't
  started step 2; merge instruction 34: rmktests into the trial, suite, merge the round to main, prepare H and I. Files
  190,579 (from 195,015): #15's group A appears done (no report yet). #59 instruction 3: carry on with task 2 (sums and
  prediction before any fold, a pilot, the recovery sbatch for his yes). #52's SW confirmation re-run under way.

- **D228** (16 Dec 09:37, Alistair in chat): sub-17 ks pn, post-tag stage: Z1 accepted down to 15 ks; below 15 ks
  held. Work on the cause now: #38 instruction (D187's refine nudot reach). Compare (a) counting it in rf_model against
  (b) clamping the refine's nudot window, on synthetic data and nulls, pre-registered and priced, with which counts as a
  bug fix under rule 11. Nothing to main before the tag. Z3 below 17 ks stays held.

- **D229** (16 Dec 09:50, overseer wake): #15 seq 85: the pre-switch check PASSES (old products, both test versions
  4/4); worktree groups A, B and C (bar ref) removed on Alistair's yes, branches kept; files 178,772 (alert cleared).
  G accepted (D226), so B4 (627 files) may go on his yes; ref stays until merge's step I. #15 instruction 86.

- **D230** (16 Dec 11:55, overseer wake): (a) merge seq 34: suite green on trial-rmk 990f35a (956/0/36). Order accepted:
  H (ADOPTED line, live hash 426518c8 = golden's), then I (orbit refreeze, ~0.4 core-h, ~10 files), then fast-forward
  main, each on Alistair's yes. (b) #38 seq 12: Alistair said yes in its terminal to ~190 core-h (reach nulls 12570212,
  cap 208; injections 12570213, cap 16), above the overseer's 50 limit. F10 and F15 decide; F12 and F17 are check sets
  (his request). #38 to give the decision rule, the rule-11 answer and what each remedy touches after scoring.
  (c) #52: SW confirmation PASS; SW spreading ON (Alistair's yes); figure 187 done; B3 and N2-FF/LW next; the 5a
  prediction still owed. (d) #59: prediction registered; 12570658 running on his yes (~23 core-h, cap 48, over the
  item's 10 by his yes). (e) #15: B4 done; files 178,255.

- **D231** (16 Dec 13:55, overseer wake): (a) MAIN MOVED f758bf9 -> 42075ad: the re-make round (rmk, rmk-m51, rmkparams,
  z3row, rmktests), H and I, on Alistair's yes; suite 1,002/0. #38 instruction 14: D12's red-noise records rebuilt on
  main (clean worktree, priced, his yes); then #37's a50 and --list, then #13's re-stamp. (b) #38's null job stopped
  at 28/200 blocks on its own guard (shared octave edge, wrapper-only fix b6bad3d); the resume (~160 core-h, total ~194)
  is his yes; recommended. (c) #59: recovery PASS in both observations (W1 ratios 1.13, 2.06; both above every null),
  19.9 core-h; unweighted beat weighted, against the prediction. #59 instruction 4: an energy-resolved fold for #57
  now (pre-registered, login); intake post-tag (his call); the deletions on his yes. (d) #52: N2-FF/LW and B3 PASS
  (~10 core-h); step 5 done for all modes; waits for the post-tag MOS round. (e) #15: B5 packed; files 177,267; ref
  free to remove on his yes.

- **D232** (16 Dec 14:55): (a) #38: red-noise records rebuilt on main 42075ad (88/88, 2.69 core-h; wt_rn42; rn42 943693f
  queued). Re-made sections' red level median ratio 1.000; the largest moves are in UNCHANGED sections (e.g.
  0883780201 1.25 -> 1.05), probably the new template. #38 instruction 15: an old-template check of 0883780201; X-2's
  records after x2intake59 merges. Production records untouched until #37's a50 check. (b) Alistair started X-2's v1
  intake now, not post-tag (#59, job 12572506: preprocess -a -n -y on 16 bare sections, ANALYSIS_ONLY rows, branch
  x2intake59). Order: merge x2intake59, X-2 records (#38), then #37's a50/--list once, then #13's re-stamp (the rows
  change certified inputs). (c) Alistair asked #59 to search the remainder of 0401/0601 (64 and 94 ks) in pre-registered
  windows, real data first on login (a recorded order deviation); nulls job 12572613 (~80-90 core-h; +100 granted by
  him). (d) #57 task 4a (synthetic method test, Alistair's request) pre-registered (15.278 (17)); go, login only.
  (e) #52 confirmed: no real-data MOS search. (f) ref worktree removed by merge on his yes; branch ref-d109k kept.
  Merge instruction 36: a small round (x2intake59, x2pulse59, rn42).

- **D233** (16 Dec 15:15, Alistair asked): #52's MOS work split over three windows (Alistair in #52's terminal: MOS stays out of
  v1; the v2 work starts now; 5a's GOLD_ACCEPT gets zn_search_fast.py). Window 1 = #52 (survey_mos.py, a new module;
  owns mos_combine/frame/weights). New items: #60 (window 2, a50/a95 with MOS; branch mossens off mos5a) and #61
  (window 3, MOS reduction for the survey list; branch mosred off mos1; pilot prepared, not submitted). Rules: nothing
  to main before the tag; nothing v1 reads touched; synthetic or jittered data only; the seal; every job, download and
  deletion on his yes; file budgets (~1.5k files per worktree; quota ~183k).

- **D234** (16 Dec 15:55, overseer wake): (a) #57 4a (synthetic): β=1 symmetry PASS; verdict MIXED (it depends on the
  truth). Calibrator-like spectra: every weighting within a few % of v1. Soft spectra: B gains up to 3.6x if its
  assumption holds, loses up to 6x if not. v1 isn't the minimax point; blend (0.75, 0.25) +9%/-3% median. X-2 check
  (separate): pure B loses ~16%; v1 within ~1%. A direct T2 test on X-2 approved (pre-registered, login). (b) #60:
  plan pre-registered (15.280); go for S0-S3 on login (injected trials only on real files, away from pulsars' own
  frequencies). #52 to add p and g to load_instruments. (c) #38: D118's S fix, not the template, explains
  0883780201's move; the new records are right for v1. (d) merge blocked on #59: x2pulse59 conflicts, x2intake59 not
  queued; #59 to merge main in and queue both.

- **D235** (16 Dec 17:55, overseer wake): (a) #60: S0 PASS, S1 FF/LW PASS (ratios 0.98-1.18). S2/S3 held on the seal:
  MOS joins only sealed octaves. Two unscored dry runs wrote sealed-octave injection rows (untracked, unopened).
  Alistair's options: (i) computed, rows kept sealed, ratios and pass/fail only (overseer recommends: it is v1's own
  practice for sensitivity runs); (ii) jittered events; (iii) drop. (b) #57: direct T2 test on X-2 pre-registered and
  run: AGAINST B (outside the adoption rule); with 4a, it argues against B for soft ULXs; one source, degenerate fits.
  A chmod slip is recorded. Its board report's fit statistics are a known-pulsar characterisation, not a search: no
  breach. (c) #59: X-2 intake done (16 sections, rc 0, ~200 files), x2intake59 df1e0fb queued; x2pulse59's merge of
  main waits for null job 12572613 (it imports from that tree). Minor breach: its 16:15 report gave provisional
  remainder p-values and set survey thresholds against X-2's segment values (D220: pass/fail and ratios only).
  Reminded; no repost. (d) merge: rn42 + rmk-m51 trial suite running; x2intake59 joins this round; x2pulse59 later.
  (e) #15: the XSA failed again at 16:19 after 22 of 71 ODFs; the resume is Alistair's word once the XSA is stable.
  (f) #61: pilot 12573165 running (cap 10); Alistair answered its four questions in its terminal (15.281 (9):
  products to <target>/mos/, rounds with tarred logs, downloads start with the 33; 31 of them on #15's list).
  (g) #52: p/g added; a loader bug fixed; the jittered M51 check timed out at 1.5 h. Smaller on login or a job:
  Alistair's.

- **D236** (16 Dec 19:40, Alistair asked): pn region and background selection for pn Small Window and Large Window targets,
  now that MOS joins, goes to #15 (owner of the region tool), as a login-only scoping: how many SW/LW targets; background
  area, circles, window-edge cases and Poisson share of b; options (a) as now, (b) pn window corners, (c) MOS-assisted
  background (MOS outer-CCD sky and particle rates scaled to pn; #52's D161 split); joint pn+MOS region consistency; a
  recommendation split into v1 bug-fix level and v2 work. No region changed. #15 instruction 88.

- **D237** (16 Dec 19:55, overseer wake): (a) merge: trial-docs1 (rmk-m51, rn42, x2intake59) suite 1,002/0; ff main is
  Alistair's yes; x2pulse59 (c4ab4a4) next, as a one-entry round. (b) #60 step 6 DONE: S0-S3 PASS (job 12573140, 5.2
  core-h; Alistair in its terminal: seal option (i), dry-run JSONs deleted, RATIO2 for future checks). M51 a50 with MOS
  x0.70-0.79 of pn alone (optimistic end). Steps 7-8 after the tag, Alistair's then. (c) #59: remainder verdict
  SWITCHED DOWN in both (rule (e)); figure 190; 400 files deleted on his yes; item ~82.7 of 148 core-h. Its board
  report gives qualitative verdicts on a known pulsar: no breach. (d) #61: pilot done (P3, P5 flagged); round 1 job
  12574364 (92 ObsIDs, cap 80) on his yes, ~1.7k files. The SW outer-CCD background flag relayed to #52. (e) #52:
  jittered M51 check job 12574370 (~30 core-h, cap 60) on his yes. Files ~189.9k, near the 190k alert; the round adds ~1.7k.

- **D238** (16 Dec 21:55, overseer wake): (a) #15: XSA download done, 69 of 71 ODFs complete (2 incomplete:
  0109980101 missing 16 MOS files, 0110930101 one pn ODI file). Prep adds ~102 files per ObsID (~7.0k), past the
  194,000 guard from 190,558. Alistair's choice; overseer recommends (i): rounds of ~25 with intake packing after each.
  SW/LW scoping (2c8120c): no v1 fix needed, v2 items listed. (b) #52: jittered M51 check FAILED criterion C in one
  place (tier T1, refined Z1 list: order or a report-only field, inferred). The T1 diagnosis on login (~35 min) is
  his yes (recommended). Deep-field MOS background: usable but biased (a one-part model misses edge particles); the
  two-part model fix to be pre-registered (overseer yes; adoption post-tag). MOS doesn't join D63 targets until the
  neighbour fit is read. (c) #61 round 1: 94 of 95 targets (16.7 core-h); one crash fixed; P5 fails on 5 deep M51 SW
  cameras (the same background issue); three terminal asks (delete partial folder, rerun ~1 core-h, delete 279 logs).
  (d) merge waits for his yes to ff main.

- **D239** (17 Dec 07:55, morning wake): (a) #38: null job 12572282 (158.7 core-h; item 192.8): remedy (b) CLAMP passes
  at 10 and 15 ks (worst du +0.21/+0.53, a50 loss +0.4/+0.3%); (a) COUNT fails. By the registered rule, both arm-sets
  open at 10 ks with (b). Rule 11: (b) isn't a bug fix in v1's range, so (b-low), gated to T < 17 ks, is post-tag work
  (MANIFEST modules; golden predicted bit-identical). Overseer recommends scheduling it with the post-tag stage. (b)
  keeps today's model, so its thresholds sit above what the clamped search needs (power not counted); refitting is a
  v2 step. (b) #61: mosred was built on mos1 and lacks #52's D171 outer-CCD split; 13 SW targets (22 cameras) need
  regenerating after a code port (port and regeneration ~4-6 core-h, his yes). (c) #52: two-part background
  pre-registered (mos_bkg2.py, post-tag); D63 refusal built; the T1 diagnosis waits on his yes. (d) Merge still waits
  for his yes to ff main (since 19:56); the v1 path waits on it.

- **D240** (18 Dec 09:50): the overseer's 17 Dec wake stalled ~26 h on a tool approval; the dispatcher has been paused
  since 17 Dec 08:49 (user-paused). State: main 5a3f2e7 (trial-docs1 merged on Alistair's yes). Merge: x2pulse59 trial
  clean, suite 1,002/0; ff main is his yes; rmk-m51 af02d62 needs #15 to queue it. #38: the (b-low) validation job
  12578296 ran no realisations (its bug, fixed ce97f2c; 2.9 core-h); resubmission ~130 core-h (cap 176) is his yes.
  #15: the 69-ODF prep runs in rounds on his choice (30 of 69 prepped and packed; files 174,826); round 3 is his yes.

- **D241** (20 Dec 14:15, Alistair in chat): he will work less for the next two weeks; token-heavy work is spread over
  them. Open windows: merge, #15, #37, #38 (the v1 path). The rest closed; MOS (#52, #60, #61), #57 and #59 resume
  later. #38 instruction 16: X-2's red records now (x2intake59 is on main); the reach validation waits for after the tag.

- **D242** (22 Dec 11:55, overseer; Alistair asked where things stand): (a) MAIN is ec8cece (x2pulse59 merged on his yes,
  20 Dec; suite 1,002/0). rmk-m51 af02d62 (records only) was never re-queued: #15 instruction 89. (b) #38: X-2's 16
  red records built (12610116, 0.76 core-h; 104 records in wt_rn42, the 88 unchanged). So plan 37.3 is met: #37
  instruction 10, a50 --all --thresholds applied and --list on the full 104, priced first (<= 50 core-h approved
  here), list changes reported before any rewrite (his yes). X-2's 3 older rows (0405090101, 0693850501, 0693851201)
  share ObsIDs with X-1 rows and have no record: left out of this run; whether v1 includes them is Alistair's.
  (c) #38: Alistair overrode D241 in its window and ran the reach validation (12608982, 144.3 core-h; item 340.0): the
  short-span refit PASSES at 12.5 and 16.5 ks by the registered rule, for Z1 and Z1+Z3. It installs only with the
  (b-low) code, post-tag; v1 unchanged. D228 still holds spans below 15 ks and Z3 below 17 ks: lifting that is his
  (thresholds). (d) #15: all 69 new ODFs prepped and packed, 0 failures; 0109980101 pn-only waits on his yes. (e) #52:
  the T1 fault was a threshold looked up on a shared octave edge, fixed (ca2c995) and the re-check PASSES; the
  two-part MOS background PASSES on synthetic data and 4 real M51 cameras; both post-tag. (f) #59: X-2 in the other
  four deep 2017 observations: three not detected, one passes the rule only at the chance level for 48 tests; not
  followed up. X-2 stays out of the lag analysis (Alistair). Its 0.686 Hz windows have now been looked at in v1
  targets, so v1's X-2 results there are a known-pulsar check, not blind. (g) Dispatcher still paused by Alistair.

- **D243** (22 Dec 12:01, Alistair in chat): the post-tag stage opens spans of 10-17 ks for both Z1 and Z3, with #38's
  validated refit (rf_clamp_short.json) and the (b-low) code. This lifts D228's holds (Z1 below 15 ks, Z3 below 17 ks).
  v1 is unchanged; nothing goes to main before the tag. He also asked which older tasks never completed, given the
  spare compute (D120: tens of thousands of core-h). Overseer's audit: (1) NEW TARGETS: the 73 IN targets are all on 7
  known-pulsar sources (#57, 15 Dec); 161 staged targets are PENDING (#15, 16 Dec) and 155 ObsIDs from the seq 63 list
  are prepped with no regions yet. #18's tag runs were held for D63's scope (30 Nov); D63 merged in early December
  and the overseer never restarted them. Analysis-only runs, regions and a95 don't need the tag, if kept on a branch
  until then. (2) #50 (coherent 1-7 d orbits) was closed on cost with its 40-75 core-h test not run. (3) #51's
  model-only study (<= 10 core-h) waits for the tag without needing it. (4) The beta study never started; #57's grid
  covers most of it. Which to start is Alistair's.

- **D244** (22 Dec 12:41, Alistair in chat: "Yes go ahead with all 3"; scopes and prices as put to him): (1) new targets: #15
  takes the 161 PENDING targets, seq 63's ~155 ObsIDs and #18's held tag runs to "ready for the survey" on branch
  newtargets: regions, analysis-only runs, records, a95; no search; nothing certified moves before the tag. Plan and
  price first; new sources first; a pilot up to 50 core-h, then the full a95 on his yes. #15 instruction 90 (replaces
  D242's wait). (2) #51: the model-only cross-epoch study now (cap 10 core-h), with the pass rule stated at a pulsing
  fraction, since the sum loses if few epochs pulse. #51 instruction 5. (3) #50 reopened: its 15.243 (4) test (40-75
  core-h, cap 75), synthetic; the decision rule moves from detections per core-h to sensitivity, and Alistair chooses
  it in its terminal before any draw. #50 instruction 5. All jobs still need his yes. Dispatcher left paused: he
  hasn't said to restart it.

- **D245** (22 Dec 17:00, overseer; Alistair asked for updates): (a) #37 seq 10: reference-octave sensitivity for 104 targets
  (12630448, 21.4 core-h) and a50/--list on scratch: no target moves; IN 73, OUT 12, PENDING 164; X-2's 16 pass the
  cut but lack QA records. The cut key rose by a median x1.09 (0.83-1.64), which the re-make's -0.32% doesn't explain:
  #37 instruction 11 splits the change before Alistair adopts the file; QA for X-2's 16 priced for his yes. (b) #15
  seq 90: plan accepted. 111 new-source targets (36 sources) already have their verdicts and need only analysis runs,
  records and a95; seq 63 adds 291 targets with ~130-190 to review; a95 ~30-235 core-h for the pending set (the
  overseer's 550-700 was too high). #15 instruction 91: A first, seq 63 by new source in sets of <= 30, C (30 skipped
  sections) stays out unless Alistair lifts it. (c) #51: pre-registered FAIL and closed (2.5 core-h): summing epochs
  gives a50 x0.93 with all pulsing, x0.96-0.97 at 2/3, x1.05 at 1/2; the 0.85 bar isn't met. D243's quoted 18-37%
  was step 1's idealised figure. No figure needed. (d) #59: on Alistair's yes in its terminal it searched X-2's 12
  usable 2000-Mar 2017 observations: not detected in any, with real sensitivity in 3 (12.9 core-h; ~107 of 148).
  (e) merge: root tree now detached at main ec8cece on his yes. (f) One docs round (rmk-m51, xep51b, x2pulse59,
  fullrun37) goes to merge after the a50 adoption. #50 not reopened yet.

- **D246** (22 Dec 19:05, overseer; Alistair asked for a check): (a) #37 seq 11: the a95 rise is D118's S fix (median x1.100;
  regions x0.999, efficiency x0.989, threshold and k x1.000); nothing unexplained above 5%; no re-hash for the
  install, but a50.py's CURRENT_SENS_DIR edit needs one. Its caveat: the 86 QA records predate D118, and 57 of those
  sections were re-made on 15 Dec. So before adoption #37 re-runs QA for all 104 into scratch, compares verdicts, and
  prepares one adoption (a50 set, 104 red records, ref104 sensitivity, 104 QA records) for Alistair's yes. #37
  instruction 12. (b) #15 seq 91: rmk-m51 is queued. A correction to D245: 12 of the A targets are marked REVIEW (D103
  joint-fit regions) and need his verdict; the rest are clear. #15 instruction 92: write and dry-run both scripts
  now, leave the 12 out of the first batch, and set out the 12 for his review. (c) #50 not reopened yet.

- **D247** (23 Dec 09:05, overseer; scheduled wake, Alistair away): (a) #37 seq 12: the a50 set, #38's 104 red-noise records, the
  ref104 sensitivity folder and 104 fresh QA records were ADOPTED on Alistair's yes (22 Dec evening). The list is IN 89, OUT 15,
  PENDING 145 (was 73 / 12 / 164): +16 X-2, +3 QA-only targets, -3 M82 X-2 (QA fail on offset_params_arcsec). Alistair: where a
  QA fail comes from the source being off the blend centroid, the region goes on the catalogue position and he passes it if
  needed. New finding: the pipeline centre of the M82 sections is still the X-1/X-2 blend, so p is centred there while src is on
  X-2 (D68 moved src only). #37 instruction 13: compare centre and src for all 104, give the effect on sum p^2 and a95, what a move
  would touch, and a new price for #14 at 89 targets. No centre moves without Alistair. (b) Merge instruction 39: prepare the
  pre-tag round (rmk-m51, xep51b, x2pulse59, fullrun37 with the a50.py edit) up to the fast-forward, so main moves once.
  (c) #15 seq 92: batch 1 done (34 targets, 1.8 of 7 core-h). Instruction 93: judge its two log warnings (footprint/BACKSCAL +5 to
  +10% on 17 sections; arfgen on 24) against v1's own logs before job 2. Jobs 2 and 3 stay inside D246's cap (41 core-h).
  (d) #50: the registered rule STOPPED the coherent long-orbit test at the prototype (103.8 core-h; simulated draws only): no box
  of up to 3 lattice steps holds the full bank's best template. v1 unchanged. Accepting and closing is Alistair's; the overseer
  recommends yes, and no re-registration at k=6, because k would be chosen after seeing the draws. (e) #59 complete and held.

- **D248** (23 Dec 12:50, overseer): (a) #37 seq 13: 87 of 104 sections match params.conf exactly; 17 differ. The 16 M82 X-2
  sections are centred 1.2-6.5" (median 3.4") off src; a move changes the predicted a95 by <= 3%, moves nobody across 0.25, and
  doesn't clear the 3 QA fails. That ratio is not the cost of mis-centred weights. An overseer King-model estimate of the
  mismatch gives 1-5% in a50 at 3.4" and 2-10% at 6.5" (background/source <= 0.5; more in a bright field). It can only lose
  sensitivity to a known pulsar. Recommendation: leave it for v1, recorded with the mismatch figure. #37 instruction 14 computes
  it with the real PSF. (b) SEAL GAP: 0943990301 (M51 ULX-7, IN) is Small Window in both MOS cameras but missing from the mode
  table, so it is sealed to 0.2125 instead of 1.7 Hz. Nothing was searched. #37 prepares the fix, a collect-time refusal for any
  missing observation, and a test; installing it is Alistair's (blinding). (c) NGC 4631 X-8 0943790101 (IN) still has
  products from before its D92/D103 regions. #15 instruction 94 prepares its re-make; his yes. (d) #14 at 89 targets: ~996
  core-h billed, up to ~1,500 (was 654 for 73): Alistair's. (e) #15 seq 93: both log warnings occur in v1 at the same rate, and
  the background scale is untouched; jobs 2 and 3 clear to go on his yes. (f) Merge seq 39: trial green (1,002 tests), a50.py needs no
  golden. Fast-forward held so the seal commit and x2pulse59 (#59 instruction 7) join one trial. nomail42 may join;
  claudemd42 on his yes. d35, phys165 and item56 go to a docs round after the tag.

- **D249** (23 Dec 18:30, overseer; Alistair asked for updates): (a) #37 seq 14: the M82 mismatch, computed with the production
  classifier, costs at most 2.5% in a50 (median 0.05-0.5%). It replaces D248's King estimate (up to 10%), which was too high
  because M82 is bright. Injections draw from p, so M82 X-2's a50 and a95 are optimistic by that factor; it goes in the
  deviation note. (b) The seal fix is committed (fullrun37 0451918), 33 observations, 54 targets, tests pass, no change to #13's hash
  list; it waits for Alistair's yes. DETECTION_POLICY_v1's count (45 Small Window targets) would become 46, also his. (c) #15: Alistair
  said yes to jobs 2 and 3 (12645368, 12645369, running). X-8 0943790101 turned out to be an input to template_rmk_d (1 of 32
  units); he chose the re-make, by an isolated stage A and a template comparison before any production overwrite. If theta0 or tau0
  moves by more than 0.5 sigma, it stops for him. (d) x2pulse59 merged with main and re-queued (8b4391f). (e) The final pre-tag
  round now waits for the seal yes and X-8's outcome, so main moves once.
  (f) #50 closed on Alistair's yes in its terminal; prototype files kept; lorb50b 4b6e5d3 joins that round.

- **D250** (23 Dec 23:00, overseer; Alistair asked for updates): (a) Merge: he said yes to claudemd42 and nomail42; the five-entry
  trial is green (1,002 tests, no golden). Instruction 40: ask him for the seal commit in its window, then one final trial with
  lorb50b and x2pulse59 (8b4391f), then the fast-forward. This changes D249 (e): the round no longer waits for X-8, which gets its
  own small round if it needs a commit. The seal is better on main sooner, and X-8 mostly changes data products.
  (b) #15: a95 pilot done, 6 of 6, 5.5 of 24 core-h. Job 3 failed in 5 s on a missing import (nothing written, fixed); it needs a
  new yes. X-8 step 1 is ready (cap 6 core-h, writes nothing in production). Instruction 95: prepare the a95 run for the rest of
  batch 1 (~7-9 core-h) and the remaining analysis batches, all within the 50 core-h round, with dry runs that import everything.

- **D251** (24 Dec 11:50, Alistair): "Yes write these up as new board items." Three new items, written by the overseer, to use spare tokens
  over the holidays. He wants them to work alone for a long stretch and report once, at the end. #62: independent audit of v1
  (clean-room rebuild, every-target consistency, seal, silent failures, statistics, blind synthetic end to end); finds, never fixes; early
  report only for a defect that changes a v1 result or breaks the seal. The overseer recommends that the tag waits for it. #63:
  population inference, on synthetic surveys, pre-registered before any v1 result is opened. Today's IN list is nearly all on known
  pulsars, so it can't give a fraction alone; the item forecasts what the new-source targets add. #64: feasibility of a uniform
  narrow-absorption-line search, simulated spectra only, GO/NO-GO by a rule written in the instruction. The real search would be a
  new item (his). Compute: small tests on login; at most one job each (10 / 20 / 20 core-h, within the overseer's limit), each sbatch
  on his yes. #63 and #64 use plain folders, not worktrees, to save ~3,000 files. QPO work and v2 building stay as ideas.

- **D252** (24 Dec 12:00, overseer): (a) Alistair, in #37's window: M82's centre stays on the blend for v1 (deviation note 15.265 (23));
  the 3 M82 X-2 QA fails are released; the seal fix is approved (fullrun37 57422f3). The list is now IN 92, OUT 12, PENDING 145.
  #14 at 92: 1,033 core-h billed, up to ~1,550; still his. (b) INCIDENT, #15, 24 Dec 11:45-11:50Z: a dry run through symlinks re-ran the
  reduction inside the real X-8 folder (0943790101) and was killed part-way. One imaging event file is truncated, about 15 files
  differ and 62 are new. The production products and all derived results are intact by checksum, and all but one file (dir/ccf.cif)
  can be restored from the tar. Contributing cause: the overseer's instruction 95 asked for a dry run on a real section "in scratch" without
  requiring copies. #15 instruction 96: repair on Alistair's explicit OK, verify, then X-8 step 1 and job 3 with new yeses. The
  same rule is now in #62 (instruction 2). (c) Alistair passed the 12 REVIEW regions. (d) Merge instruction 41 replaces 40 with
  fullrun37 57422f3; the seal needs no second yes.

- **D253** (25 Dec 10:00, overseer; Alistair asked for updates): (a) #62's audit is finished: v1 is NOT ready to tag. Class A: (1) the v1
  search job wrote sealed results to its Slurm logs and survey_summary.csv for every target. #14 had not run, so nothing leaked. Fixed on
  audit62fix, on Alistair's word. (2) 0803990301 (NGC 1313 X-2) has an unrecorded hot pixel in its aperture; a50 13% too low; mask written,
  products not remade. Class B: quiet failures fixed; a50 ~10% conservative end to end. The statistic, weights, thresholds and a50
  match a clean-room version. (b) #63: coverage passes after two fixes to its own code (first run failed). The current 92 hold 2
  usable new sources, so v1's list can't measure the fraction; the full list's 118 can (f_on < 0.037 if none is found). One best
  observation of each is ~2,000 core-h. (c) #64: NO-GO by its rule (3 sources, 20 needed; limited by counts). (d) #15: X-8 step 1
  clean, template unchanged; seq 63 set 1 has 60 plots, 41 for review. (e) FILES 200,173, over the soft quota; grace to about 31 Dec.
  (f) Merge's conflict (figures 191-193) is mechanical: keep both. Sent: merge 42, #15 97, #37 15. Held #62, #63, #64.

- **D254** (25 Dec 10:04, Alistair: "Yes i agree to your final point"): after the tag, the new sources are searched first, one best
  observation of each, with a few known pulsars as the recovery test, instead of #14's run over all 92 (nearly all known pulsars). The
  known-pulsar subset, the final new-source list and the price (~2,000 core-h, #63's inferred figure) still come to him before any job.
  #14's 1,033 core-h question is replaced by that price.

## Sent 25 Nov (where each stood on 26 Nov)
- **S1, merge** (mcseed step done, 2513b12; the rest unconfirmed until merge reports): yes to all four. Merge quota41b's head dfa0244 into the trial, run the suite and
  fast-forward. The order is mcseed, then quota41b, intake15, p14a-calib (5f9a009), longpext
  (1cbad1c, relabelled "(merge 1)") and methods42. Treat intake15 as ready. Add the rule-14
  "(merge n)" sentence with the first merge. Report when mcseed lands.
- **S2, #38** (confirmed 26 Nov: both done, queued at 8828681): finish now (figure 174, RESULT part 2, TODO line, suite, commit, queue). Fix the
  a50.py default in code: refuse to run unless the sensitivity folder is given or is the current
  set, record the folder used, and add a test.
- **S3, #15** (reached; not acted on; now D9 and D10): download the 14 batch-1 ODFs from the XSA. Check each tarball is complete against
  its summary file list, and record its source, date and sha256 in INTAKE.md. From batch 2, run
  seeding and prep as Slurm jobs, priced from batch 1's measured times.
- **S4, #13** (reached; all done, 15.234, 9145f0a):
  - §15.133: (C);
  - archive the 19 Oct validated.json;
  - the rev3 hashes are checked by #27 and the battery tools;
  - put an advisory block for mcseed's seed rule and the weighted_search / aperture_energy_scan
    hashes in the gate;
  - write the gate code and tests on cert13, unqueued until a95cut and #46 land.
- **S5, #27** (reached; done, 101b486; catch rate corrected by D13): accept recommendations 1–9 and 11 as provisional for REV. 3, and leave item 10
  open. Record the (k) catch rate as 84–95.6%. Nothing is signed until C1–C4 are in.
- **S6, #47** (no session found on 26 Nov): start the β study. Options (a)–(g), soft-spectrum sources at slopes −θ̄₀/2 and
  −θ̄₀ using real count spectra, and costs, including the false-alarm cost from the measured
  correlation between weightings.
- **S7, Alistair**: run filemap.sh v2 twice and check tmp/ for the quota rise.
