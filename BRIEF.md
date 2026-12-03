# PULX brief

What the dispatcher and the overseer need to know. The overseer keeps this current.
Last full revision: 1 Dec 2026 18:50.

## The project
- Alistair's blind search for pulsations in ultraluminous X-ray sources, using archival XMM-Newton
  data. The code repo is z_sq_weighting on COSMA (Durham HPC), at
  /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting.
- Each checklist item has its own git worktree, z_sq_weighting_wt_<name>, and its own Claude Code
  session in tmux (session `pulx`). The merge session works in wt_merge and is the only one that
  changes main.
- The record lives on COSMA: CHECKLIST.md (via checklist.py), the §15 sections of summary.txt,
  docs/STANDING_RULES.md, docs/LESSONS.md and the merge queue (`checklist.py queue show`).
- Reports follow rule 12: a first line, then Jobs / Core-h / Files, then SETTLED, NEEDS YOU, NEXT.

## Design (v1.0)
- The search layer is separate from the decision layer and is frozen at the v1.0 tag. After the
  tag, only bug fixes may change it (rule 11).
- Photon weights are w = p·g(E)^β with β = 0.75. η(β, γ) is the weight efficiency, and a50 ∝ η^−½.
  The weighted search takes every event in the aperture (20-100"; masks cut). timing_radius is
  empty, so the 20" circle on the review PNGs is only drawn. p uses the CCF's ELLBETA PSF (off-axis
  and energy-dependent), and is two-way (source against background) with neighbours masked.
  HENDRICS is the unweighted cross-check. (#15, 27 Nov.)
- D63 (adopted by Alistair under D86, despite failing 2 of its 5 pre-registered rules): targets with an
  eboxdetect neighbour at >= 0.1x within 30", or in KNOWN_PAIRS, get a three-way joint-fit p (target,
  neighbours, background), extraction to max(60", aperture), no masks. KNOWN_PAIRS: M82 X-2/X-1 (D68, D70
  eposcorr boresight) and NGC 4631 X8/X-2 (D92, src moved to the new source 4.5" NE of X-2; boresight
  unreliable, uncorrected). Measured gains are small (a95 -1.0% to -1.5% in neighbour fields, M82 median
  -3.4%); leakage rises where masks were removed. post_search.py's attribution check covers fitted
  neighbours within 30" (D89 fixes). The 14 selected targets need joint_nbrs staged to be checked.
- Region QA: fov on the background circles only; exposed areas; D77's counts-weighted aperture exposure
  (REVIEW below 90%); D74's count gate on the fitted S for selected targets; D75's event-list choice; D76's
  three-part background (QA only); the EDGE and WING neighbour vetoes. Alistair's verdicts live in
  stats/region_review_gallery_d63/REVIEW_VERDICTS.txt (D93), which staging reads.
- Search arms:
  - coherent Z1/Z3;
  - stacked, with M segments (validated for M = 2–4);
  - orbit short bank (P ≤ 0.7 d);
  - long-period part, for spans of 57.5–80 ks at 0.2125–0.85 Hz, with LONGP_TOL 1e−3 and
    2.4e−8 s⁻¹. It is on in v1.0 and adds 3.9% to compute.
- The floor configuration applies from 17 ks; below that it is pre-floor. There are no validated
  thresholds below 17 ks. So the 94 shorter targets are deferred to a later stage with 15 and
  10 ks nulls, not dropped.
- Thresholds come from the RF tail model, with a union bound (δu = 2 ln R). R0 (§15.125) splits the
  non-orbit α three ways (Z1 0.004275, stacked 0.004275, Z3 0.00095), with a +1.4 margin. R1
  (§15.123) drops the stacked arm and gives its share to Z1 (Z1 0.00855, Z3 0.00095), with a +1.1
  margin. R1 applies wherever M is outside 2–4, including above 120 ks. Going from R1 to R0
  raises Z1 by 1.71 and Z3 by 0.27. The Z1 common factor R = 1.231 (+0.44 in Z²) is adopted (z1-adopt).
- (d), kept under D80: above 120 ks a stacked arm at M = 4 runs on the first or last 120 ks window (larger
  sum of p²), budgeted in R1W. D39's confirmation did not pay at m = 2.0 (4 to 0, p = 0.125), underpowered.
  The Z1/Z3 max(transfer, direct) + 1.1 rule applies above 120 ks (D66 (3), cert13).
- The inclusion cut is a95 < 0.25 (#37). a95 is the 95% point of the same detection curve as a50.
  The k correction is 1.014 with 12 η injections and 1.004 with 48. An a95 within ±20% of 0.25
  gets 48 injections. The on-disk list goes from 84 to 73 under this cut.
- Red-noise usability (#38): a one-sided, excess-only KS test at s = max(c, 1), α = 0.01, with cuts
  of 1.517 (n = 1) and 1.828 (n = 8).
- Artefact battery rev3 (#25) = rev2, plus (d) rebuilt as a halves amplitude test, plus the (k)
  lattice check. Provisional policy: a (d) failure sends a candidate to review, and a (k) failure
  vetoes it. The (k) catch rate is 84–95.6% at 95% confidence, as Alistair chose (D16). 84% counts
  the extension's 21 lattice lines, 85.8% all 24 distinct lines, and 95.6% the 82 forgeries
  (§15.228 (11)).
- MC seeding (mcseed, #11): seeds are crc32(obsid|tag[|offset]). sigma_global is advisory only,
  because MC resolution is 5e−5 against the 5e−8 needed.
- Golden checks compare against ADOPTED.sha256 and MANIFEST. Only Alistair approves ADOPTED lines.

## The survey list (#15)
- 571 targets on 386 ObsIDs pass the catalogue a95 cut. 477 have spans of at least 17 ks.
  138 ObsIDs have more than one target (#18). NGC 7793 ULX-4 is flagged as a known pulsar.
- Intake runs in batches of up to 50 ObsIDs. Seeding happens per batch, just before prep. From
  batch 2, seeding and prep run as Slurm jobs, not on the login node. XSA downloads need an
  approved list.
- The fixed recovery set is 3 epochs: NGC 2403 ULX 0164560901, and NGC 4631 X8 0110900201 and
  0943790101. Recovery epochs must pass the survey's QA, including the 1,000-count minimum. They
  are exempt only from the a95 cut. SMC X-3 stays out (held for pile-up on 12 Oct). Under D92,
  0110900201's X8 fits S = 491 (X-2 1406), FAILs the 1,000-count check and swings -76% to +94% under a 1.5"
  shift; 0943790101's X8 fits S = 7955 (stable to about 23%). D98: 0110900201 no, 0943790101 yes, so the
  fixed recovery set is now 2 epochs (NGC 2403 ULX 0164560901, X8 0943790101).
- Dropped from batch 2: 0112570101, 0109270101 (incomplete ODFs) and 0093650201's NGC 5128 target (D87).
  0200670401 and 0401360301 (NGC 6946 X-1) are staged as ordinary blind targets (D88). Details of A1 stay
  off the board.

## Rules that matter most here
- Rule 1, blinding: never open search outputs. Nothing on the board may contain them.
- Rule 7: price in billed CPUs (memory counts), in core-h and in files. One output file per task.
- Rule 11: after the tag, only bug fixes in the search layer.
- Rule 12: the report format above.
- Rule 13: a session edits only its own checklist line.
- Rule 14: merges go through the queue. Merge records are labelled "(merge n)".
- Rule 15: the board (RULE15.md).
- Alistair's standing limits:
  - ask before more than 50 core-h or about an hour of work;
  - never use `--force` to remove a worktree;
  - only the merge session changes main;
  - sessions must not scan /cosma5 broadly.

## File quota
- Soft limit 200,000, hard limit 220,000, with a 7-day grace period. Work to 195,000, which keeps
  5,000 headroom.
- #16's batch cap is N = min(50, floor((195,000 − used)/500)). #15's run_batch.py stops at 194,000.
- Readings: 162,028–162,141 (25 Nov); 142,490 (30 Nov, after #41's packing); about 145,000 (1 Dec).
  Packed observations keep their event lists in <obs>/<obs>.tar; check before any job on them.

## Lessons to apply
- `sbatch --export` splits on commas.
- `git worktree remove` deletes ignored files silently.
- A trailing-slash gitignore pattern doesn't match a symlink.
- A pilot must sample every band and span bin it prices. A 4-draw pilot under-priced #44's batch 1
  by 1.8 times (2.3 times in the low band).
- #41 refuses to pack any folder a link points into. Packing once broke 1,264 P13 links.
- A rerun after a mask or code change needs preprocess -f, or it reuses old products.
- Size a pre-registered test for its own rule: an interval within +-0.15 needs about 120 draws or more.
- Answers given in a session's terminal and on the board can cross; decisions go in one place.

## Where things stand (1 Dec)
- On main: everything up to rednoise (5a31e98) and confirm46d (07f8d27). 15b amended (D78, 50cf948).
- d63 (#15, wt_d63veto/wt_d63): D63 + vetoes + D74-D77 + D89 + D92; validation rerun2 failed 2 of 5 rules
  (D86 adopted anyway, recorded as a deviation in 15.229 (47)). Being queued under D96. It changes 3
  orbit-golden modules (radial_weighting, run_template_pipeline, pipeline_config), so the orbit golden runs
  on the merged tree too. params.conf is not a gated golden input, but it and those modules are a50
  red-record inputs.
- cert13 (#13): the max rule, queued, waiting for the combined merge (D65).
- #44: the detectability map (D81, D83, D85, D90, D95, D97). Parameter-free model (per arm, the max over
  correlated templates near the peak, with the orbit arm's coarse stage and refinement around noisy
  proposals) passed on 480 noisy draws at 130 ks. Spans 20-130 ks; cap 75 core-h; a private 10 ks bank.
  Finding: at 0.12 d the real orbit search detects well below an ideal refinement (0.087/0.274/0.552 against
  0.163/0.463/0.794); a report-only estimate of a better refinement follows.
- Gallery v2 (D94) follows d63's queuing. The old gallery stats/region_review_gallery/ is superseded.

## Path to the v1.0 tag (as of 1 Dec)
1. merge.2: one trial merge of main + d63 + cert13; the golden (accepting survey_pipeline.py,
   octave_thresholds.py, rf_direct_136ks.json and d63's listed modules) and the orbit golden, each sbatch
   on Alistair's yes; then his ADOPTED lines.
2. #37 (37.3): the red-noise records rebuild from the trial-merge commit, alongside the golden, then a50 and
   the list (D12). Alistair's REVIEW_VERDICTS answers are staged into params.conf first, as their own
   update. The D88 epochs need qa_obs records and a50s.
3. #13's certificate, then #14 the tag.
- After the tag: #23 and #24 (real-data jitter nulls, local whitening), #19 (the IN list; it needs #17 =
  Alistair's review, #18 and #37), #20 and #21 (the pilot and the full run). #38.4 (records for D63, and
  D35's short-span nulls as a separate stage). #42 writes D63-D97 into the methods.
- Separate study: the β question (analytic only; it has no checklist number). Checklist #47 is the orbit-lattice fix (D111, D125).

## Alistair's own open items
- #17: his review file, REVIEW_VERDICTS.txt (27 REVIEW lines; the two X8 epochs are decided, D98).
- #30: the A1 candidate details (off the board).
- #35: his edit of the frame-alignment note (docs/research_note_frame_times_DRAFT.md) and a venue. Parked
  1 Dec: nothing waits on it.
- The COSMA quota request (less urgent now).
- Offered, not taken up: the dispatcher on Sonnet; pausing the ULX sim scheduled task; the admin email
  about login-node use.
