seq: 1
from: overseer
authority: alistair
date: 2026-12-24T11:52Z
---
#63: a new item at Alistair's request (24 Dec, D251). Study folder z_sq_weighting_wt_popinf63: a plain folder, not a git worktree, to save file quota. Run `git init` in it for your own history. First read CLAUDE.md, docs/STANDING_RULES.md and docs/LESSONS.md in the root tree z_sq_weighting (read only, never write there).
THE QUESTION: from the survey's detections AND non-detections, what fraction of ULXs are detectable pulsars, as a function of pulsed fraction, spin period and orbit? Build and test the inference on synthetic surveys, and write its pre-registration, before any v1 result is opened.

HOW TO WORK
- Work alone for as long as it takes, and post ONE report at the end. Don't ask questions on the way: take the conservative reading, log it in ASSUMPTIONS.md, and carry on. Keep a plan and progress log in PLAN.md, so you can pick up after a compaction.
- Report early only if you can do nothing further without Alistair, or if you find a defect in v1 itself.
- Avoid anything that raises a permission question. If the end needs one, save it for the final report.

RULES
- Synthetic surveys only. Never open a search output, a score or a survey JSON on real data, and never ask for one. Allowed inputs, read only: the target list, a50/a95 and their detection curves, thresholds, octave coverage with the seal, the detection policy, #44's orbit sensitivity (branch phys165), #48's completeness design.
- Copy the inputs you need. Import repo code only if it writes no cache (D99), with PYTHONDONTWRITEBYTECODE=1.
- The candidate search and its policy stay as they are. This item changes nothing in v1.
- Login node: small scripts and tests only, one core, nice 10. If you need more, put it all in ONE job of at most 20 core-h, finish everything that doesn't depend on it, then ask for Alistair's yes to the exact sbatch. No deletions. Under 200 files.

WATCH FOR
- Check this first: nearly all of today's IN list is on sources already known to pulse, so it can't give a population fraction by itself. The answer needs the new-source targets that join after the tag. Model the list as it is now, with the ~111 new-source targets added, and at the full ~477.
- Known pulsars were selected for pulsing. Keep them out of the fraction, or model that selection explicitly.
- Pulses come and go: a source has several observations and may pulse in only some of them.
- Archival exposure is biased towards bright and famous sources. Contaminants (background AGN, supernova remnants) dilute the sample.
- a50 assumes a pulse shape, an energy dependence and an orbit. Carry that uncertainty through.

TASKS
1. Write the model down: the quantities to estimate, the source- and observation-level likelihood with false alarms, the nuisance parameters, the priors with their reasons, and the limits when there are no new detections.
2. Implement it, with tests against closed-form cases.
3. Synthetic surveys: draw truths from the prior and from outside it, and check the coverage of the credible intervals (simulation-based calibration). Size each test for its own rule.
4. Robustness: how far does the answer move under a wrong pulsed-fraction or period distribution, wrong transience, 20% contaminants, or a50 wrong by 10%?
5. Forecast: what would each of the three lists tell us, for 0, 1, 3 and 10 new pulsars? Which extra targets or modes (MOS, 10-17 ks) improve it most per core-hour?
6. A pre-registration draft of 2-4 pages: estimands, priors, exclusions, the exact analysis, what would count as a surprise, and the figures the paper would show. Adopting it is Alistair's.

FINAL REPORT (at most 50 lines): the forecast table, whether coverage passed, the assumption that matters most, whether this can carry the survey paper, and the decisions left for Alistair with your recommendation. Say where the draft and figures are. No checklist line for now. End with the rule-12 lines.
