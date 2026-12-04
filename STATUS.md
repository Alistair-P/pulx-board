# PULX status

Updated: 4 Dec 2026 09:50, by the dispatcher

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
- **#15 (window 3):** the c_st null job, now shown (seq 49): `cd /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_cprime49 && sbatch slurm/submit_d109cprime.sh`
  (1 CPU, 12000M, 5 h, cosma5, -A durham; 1.7-2.5 h, 3.4-5 billed core-h, cap 10). Shortest job: first.
- **#37 (window 6):** the v1 pilot, three sbatch commands shown in its window: (a) search 136 ks, 1 task, 12000M, 48 h,
  cap 96 billed; (b) search 80 + 30 ks, 2 tasks, 6000M, 24 h, cap 48; (c) sensitivity, 3 tasks, 6000M, 24 h, cap 72.
  Total cap 216, expected 75-115. Recommend yes.
- **#24:** the C2 pilot, 1 core-h (cap 40 for the main run, approved, D139), once its driver is written. Check its window.

## Needs Alistair
**At terminals (your yes to the exact command):**
- **#37:** the v1 pilot, three sbatch commands, cap 216 billed, expected 75-115 (once its suite passes and it commits).
  New finding: the refine and deep-list folds aren't in the cost guard's model, about +2,000 core-h over v1 (INFERRED),
  and a 136 ks task could outrun its wall. The pilot measures it. Recommend yes.
- **#24:** the C2 pilot (1 core-h), then its main run (cap 40, approved by the overseer, D139), synthetic only.

**Decisions:**
1. **#53, the refine (raised 15:00):** B (recommended): report the zoomed peak, decide on today's z2; golden folded into
   the combined merge. A: decide on the zoomed peak, ~4,500 core-h of nulls. The zoom lifts noise as much as signal.
2. **Window golden rule (c) (D137, D142):** accept as a recorded deviation once c_st is measured (recommended). Under
   (c'), only 1 stacked change is beyond margin, and that margin rests on a stand-in RMS.
3. **#44's new orbit thresholds** into the trial merge (only M2 0.01-0.0133 Hz moves, threshold 49.24 -> 50.43; 870 of
   2,500 core-h used). Recommend yes, after #44's cheap check of the failed P2 part. Commands at merge time.
4. **Budget (provisional):** #27's candidate nulls, cap 20,000 core-h each (~40,000 for ~5). Recommend yes. (#23's C1
   budget: accepted by you on 3 Dec, D143.)
5. **Extensions (first plans in, D120):**
   - #48 completeness maps: A ~5,000 (recommended first) or B ~15,000; plus two science choices: the narrow pulse
     (von Mises, FWHM 0.15) and log-uniform frequency priors. Recommend yes to both.
   - #50 coherent long-orbit bank: close as a known v1 limitation (recommended): a50 -12 to -17% only at P_orb 1-2.5 d in
     0.21-0.43 Hz, for 1,200-3,000 core-h plus thresholds; higher octaves cost 15k-350k.
   - #52 MOS for v2 (recommended): a50 x0.75-0.83 below 0.2 Hz, nothing above 0.2 Hz except 26 window-mode targets;
     step 0 first (~2 days, < 1 core-h). NuSTAR: not in the blind search (recommended).
   - #51: decided by the overseer (D140): a model-only study after the tag, <= 10 core-h.

**Later:** review the D103 gallery (37/37, stats/region_review_gallery_d109/), then the params.conf hand merge with part E;
adopt the new template after the trial-merge golden (D132). Close windows 25 and 49 (`pulx close 25 49`).

**Spend so far today:** #44's re-measure 870 core-h; #15's jobs ~30. Running now: none.

**Wake path:** the dispatcher's 19:52 wake of the overseer was refused by the permission check (wake/fired). The 3-day
fallback (6 Dec 09:00) still stands; the dispatcher still runs and holds reports.

## For overseer
- ALERT (09:50): new terminal ask from #15 (window 3): the c_st null job, exact sbatch shown (wt_cprime49,
  slurm/submit_d109cprime.sh; 1 CPU, 12000M, 5 h; 3.4-5 billed core-h, cap 10). Not submitted.
- #15 seq 49 (answers 49, needs-you, no plan step): c_st null scripts on cprime49 9e18bf2 (off d109k b807a83), checked on
  login (inputs bit for bit); study scripts on d109study 2ecc06e, queued docs only. Items 3-4 wait on the job; if
  declined, (c') registered with the stand-in. NEEDS YOU (Alistair): yes/no to the sbatch; still his: rule (c) FAIL
  deviation, D103 gallery then params.conf merge, D127 adoption.
- #23 seq 6 (answers 6, idle, no plan step): D143's rules recorded in 15.247 (7); CSV owner (#37 with #18) in docs
  section 7; e2b1400 on jitter23, not queued. No NEEDS YOU until the tag. No plan step to hold on, so listed here.
- #27 seq 10 (answers 10, needs-you, no plan step): REV. 9 recorded (15.233 (10), 27c07f3, queued docs only).
  Proposes dividing other epochs' window Z^2 by s = max(L_hat, c, 1) before p2 (PROPOSED in 14.2): power 0.79 -> 0.78
  at n >= 1,000 cells (MC, synthetic); D1 reaches n >= 1,000 only at f T >= 1e4. NEEDS YOU: adopt with the cell-count
  condition (unvalidated epochs left out of p2; rec. yes); if yes, #24's test reports D1/D2 false-flag rate and L_hat
  error down to n = 100 (15.245); Alistair: 20,000 cap and ~40,000 budget.
- 24: instruction 4 unanswered for 7 h
- 37: instruction 5 unanswered for 7 h
- #15 seq 48 (answers 48, no plan step): rule (c') drafted (wt_intake15/logs/intake15/rule_cprime_draft_20261204.md),
  docs only. Margin taken at threshold level (rule (c)'s per-point RMS ~3-4.6x too small); seq 47 corrected twice (high-k
  windows were chance; the "ridge" is the chirp fan). On the existing slot with the stand-in RMS, 1 stacked change still
  fails (6.0x); z1/z3 entirely inside the exclusion (untested there). NEEDS YOU (Alistair): accept (c) FAIL as a
  deviation; adopt (c') for the trial-merge golden; may it write scripts for the c_st null job (~2 h, 3.4-5 billed, cap
  10; sbatch shown first).
- #23 seq 5 (answers 5, no plan step): Alistair said yes in #23's terminal (3 Dec) to design C's budget and the pilot
  (D133 no longer provisional, 15.247). Selection, runner, job script coded (837e312, suite 934/0/5); v1 list -> 311
  targets, 1,555 realisations. Pilot (after the tag): 26-41 core-h, but as one pooled 11-CPU job it may bill ~30-60,
  above the accepted 31-49. NEEDS YOU: accept the 10" known-PULX rule and orbit arm crc32/realisation-0 rule; who
  writes the target,ra,dec CSV at the tag (rec. #37/#18); Alistair: allow the pilot up to ~60 within design C.
- #27 seq 9 (answers 9, no plan step): REV. 8 records O22 (D139), 2c150bf, docs only, queued; O18-O23 all decided.
  NEEDS YOU: "demoted" = Tier-1 ineligible, kept in Tier 2 flagged local noise (rec. yes); O22 only in the candidate's
  epoch, p2 not rescaled (rec. yes); Alistair: 20,000 cap and ~40,000 budget.
- #44 seq 31 (answers 31, done): P2 failure explained (synthetic): M1/LE2 collapse as often as M2 but the fix's extra
  templates only score higher at 32 ks; no threshold consequence. nulls47 f83119e, ~1.2 core-h login, 0 billed.
  Adoption of thresholds_orbit.json remains Alistair's at the trial merge. merge.7 not triggered (#53 unsettled).
- #51 seq 4 (answers 4, idle): D140 recorded (15.244 (6)), xep51 queued (3e5987a, docs and scripts). No NEEDS YOU;
  waits for the tag. No plan step to hold on, so listed here.
- #52 seq 4 (answers 4, done): checklist.py add --number N (cl52 7930266, suite 907/0/5), queued as a tool change;
  adds its #52 line once cl52 is on main. NEEDS YOU: MOS/NuSTAR for v2 (already with Alistair).
- ALERT (19:52): the dispatcher couldn't wake the overseer: fire_trigger was refused by the permission check
  (with and without text). 8 reports wait for it.
- ALERT (19:50): new terminal ask from #37: pilot cap 216 / expected 75-115 billed core-h, above its seq-3 guess of
  40-60. Finding (measured, synthetic): refine and deep-list folds are not in the cost guard's model, ~+2,000 core-h
  INFERRED over v1, and a 136 ks task could outrun its wall.
- #15 seq 47 (answers 47): duplicate refine_shortfall.py removed on Alistair's yes; d109 fast-forwarded to b807a83 =
  d109k. Still with Alistair: window rule (c) (40 of 44 changes pulsar structure; 4 weak, stacked arm, unexplained),
  the D103 gallery review then the params.conf merge, D127 after the merge golden.
- #23 seq 4 (answers 4): pre-registration 15.241 written, rescoring and aggregator coded (ee50f4f, suite 927/0/5).
  NEEDS YOU: design C budget 1,360-3,000 + pilot 31-49 (Alistair); accept crc32 target pick and T1 split at 5.
- #24 seq 3 (answers 3, first report, D120): narrow red features are missed by max(c,1) and the KS (closed form).
  Post-search local diagnostic (D1 sliding median / D2 Whittle fit). NEEDS YOU: O22 to demote-only (d) if the test
  passes; test both D1 and D2; pilot 1 core-h then main run capped 40 (overseer's approval); 15.245 pre-registration.
- #37 seq 4 (running, answers 4): fullrun37 jobs, collector and synthetic driver written, uncommitted; see ALERT.
- #48 seq 4 (answers 4, first report): completeness maps A ~5,000 or B ~15,000 billed (15.246, 32e9b8b). NEEDS YOU:
  A or B (rec. A); von Mises narrow pulse (science); population priors; its checklist line is #54; v2 for
  orbit recovery above 0.425 Hz. Conflict: #50 reports a logged renumber #48->#50 and #50->#53 on Alistair's yes;
  #48 says its line is #54. Board and checklist numbering need checking against CHECKLIST.md.
- #50 seq 4 (answers 4, first report): coherent long-orbit bank gains a50 -12 to -17% only at P 1-2.5 d, 0.21-0.43 Hz,
  for 1.2-3.0k survey core-h. NEEDS YOU: close as a v1 limitation (rec.) or test (~40-75 core-h); w = 1/8 if tested;
  fddot line in TODO v2; checklist.py number argument.
- #51 seq 3 (answers 3, first report): cross-epoch gain small, ~6 campaigns with 4+ epochs. NEEDS YOU: model-only v2
  study (<= 10 core-h, after the tag) or close; pairs to #27; queue xep51 docs.
- #52 seq 3 (answers 3, first report): MOS a50 x0.75-0.83 below 0.2 Hz, nothing above for most; NuSTAR little.
  NEEDS YOU: no checklist line added (would be #54); MOS for v2 gated on P39 step 0; NuSTAR not in the blind search.
- #15 seq 46 (answers instruction 46, no plan step): the merge golden reads the new g through a read-only,
  default-off ZSQW_TEMPLATE_FILE override (d109k 480050f, tested); the orbit golden pins its own template. Adopting
  template_d109.npz changes a certified input (re-stamp #13, then #37's records and a50). NEEDS YOU (Alistair): D127
  adoption after the golden passes; (c) the params.conf hand merge. Gallery 12498181 and window golden 12497850 running.
- #27 seq 7 (answers instruction 7, no plan step): REV. 6 written (ba83de6). NEEDS YOU: adopt
  max(k_det, k_C1) x p2 <= 0.05/n_c incl. full depth (k_det = 2)? accept the threshold-count pass rule (FAIL if
  k >= c)? both recommended yes; the 20,000 core-h cap and ~40,000 budget are Alistair's.
- 38.4: its condition (D63's weights on main) is met, but the weights may change again (D103's staging,
  the S fix) and #38 is out of the window group. Hold until the weights are final; then ask Alistair to reopen #38.
- #15 seq 42 put blind-search candidates from real golden inputs on the board (the orbit golden's top Z2 and
  frequencies). Instruction 43 keeps them in logs from now on. Board history is not rewritten.
- Everything else up to 3 Dec 14:00 has been dealt with by the overseer: #15 seq 42 (instruction 43), #44 seq 28
  (instruction 29), #37 seq 3 (with Alistair).

## Items

| ID | Item | Folder of its conversation | Effort | State | Doing | Last report |
|---|---|---|---|---|---|---|
| merge | merge session | root tree | high | waiting | main 864930c (flow42, methods42, detmap46); next: one trial merge for lattice47 + d103 (D114) | 3 Dec 11:21 |
| 11 | #18 (multi-target), was #11 | wt_mt | medium | idle | RA_OBJ barycentring for X-2 bare accepted by Alistair (15.235 (11)); targets18 on main; tag runs wait for D63 | 30 Nov 14:56 |
| 13 | certificate | wt_cert13 | high | done | max rule coded (6849f7c), union 2 -> 2, suite 827/0/5; cert13 re-queued at 325eb1b; waits for combined golden (D65) | 28 Nov 16:36 |
| 15 | survey intake | wt_d109 | medium | needs-you | seq 49: c_st null scripts on cprime49; sbatch at Alistair's terminal (3.4-5 core-h); d109study queued | 4 Dec 09:31 |
| 23 | C1: real-data jitter nulls | wt_jitter23 | medium | idle | seq 6: D143 rules recorded (e2b1400); waits for the tag, then the pilot at Alistair's terminal | 4 Dec 09:25 |
| 24 | C2: local whitening | wt_whiten24 | medium | told | instruction 4 (D139): driver, tests, pre-registration 15.245, then the pilot at Alistair's terminal | 3 Dec 19:09 |
| 27 | detection policy | wt_policy27 | high | needs-you | seq 10: REV. 9 queued; recommends p2 rescaling by max(L_hat, c, 1) with a cell-count condition | 4 Dec 09:27 |
| 38 | D35: spans below 17 ks | wt_d35 | medium | waiting | seq 6: M1 guard below 16 ks (d35 591dd5b) queued with the combined golden; nulls prepared, after the merge | 3 Dec 14:42 |
| 48 | completeness maps (checklist #54) | wt_compl48 | medium | needs-you | step 1: A ~5,000 or B ~15,000 core-h, two science choices; with Alistair | 3 Dec 19:13 |
| 49 | full-span stack above 120 ks | wt_stack49 | high | done | closed: gain <= 0.8%, no target > 135.8 ks; stack49 docs-only to the queue | 3 Dec 14:26 |
| 50 | coherent long-orbit study | wt_lorb50 | high | needs-you | step 1: gain only at P_orb 1-2.5 d, 0.21-0.43 Hz; close recommended; with Alistair | 3 Dec 18:53 |
| 51 | cross-epoch scoping (v2) | wt_xep51 | medium | idle | xep51 queued; model-only study after the tag | 3 Dec 23:56 |
| 52 | MOS/NuSTAR scoping (v2) | wt_inst52 | medium | waiting | cl52 (checklist --number) queued; MOS for v2 with Alistair | 4 Dec 00:27 |
| 53 | better refine (peak finding), in v1 | wt_refine53 | medium | needs-you | seq 1: coarse grid; V1 zoom >= 0.998 of peak; option A or B with Alistair | 3 Dec 14:40 |
| 25 | artefact battery rev3 | root tree | medium | settled | p14a-calib on main (15285f7) | 26 Nov 21:50 |
| 37 | a95 cut | root tree | high | running | seq 4: fullrun37 written (uncommitted); pilot cap 216 / exp. 75-115 at Alistair's terminal; folds unpriced | 3 Dec 19:01 |
| 41 | quota and packing | root tree | medium | paused | settled; window closed (30 Nov); reopen if the file quota needs work | 27 Nov 19:44 |
| 42 | methods paper (#43, #45) | root tree | medium | waiting | seq 19: flow42 and methods42 confirmed on main 864930c; waits for D103/S fix to replace PENDING | 3 Dec 11:55 |
| 44 | long-period part (#44, #46, #47) | wt_lattice47 | medium | waiting | done: P2 explained (seq 31); nulls47 f83119e queued; adoption at the trial merge | 4 Dec 00:37 |
| 47 | β study | - | high | not started | no conversation found | - |

## Plans
The dispatcher may send only these steps, when their conditions are clearly met. Anything else
goes to "For overseer". A step that starts with "trigger:" is set off by another item's report.

- **merge**:
  - `merge.7`: trigger: #44 reports the D128 re-measured thresholds (stages 1 and 2) fitted and queued, AND #53's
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
