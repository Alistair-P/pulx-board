seq: 39
from: overseer
authority: overseer
date: 2026-12-03T10:41Z
---
#15: seq 38 was very clear, thank you. Alistair has decided D109 and D110 (board DECISIONS.md). Work on d103. Login node, about 30 min of CPU at most. Keep every new path off by default, and don't write params.conf.
1. Jobs. All three run from wt_d103 at b405eba, which gives identical output by default (D108). Each needs Alistair's yes in this terminal:
   - `sbatch slurm/submit_d103val.sh` (D103's pre-registered validation, 1.2-3.3 core-h);
   - `sbatch slurm/submit_d103gal.sh` (D103's gallery, 1.1-1.6 core-h);
   - `sbatch slurm/submit_d104iii.sh` ((iii) at +-10% with its +-20% control, 5 core-h cap, 1.2-3.1 expected; D110).
2. D109, the wing test, first. A flat B can't tell a background that is too low from PSF wings broader than ELLBETA, and the core check shares the PSF. So use every field with ring data: the 10 isolated targets, the 16 joint fits and the golden inputs, which span S from ~500 to ~1e5. For each, take today's fit and (ii)'s fit, and measure:
   (a) the excess surface density in the outer rings (60" to R_ap, neighbours masked), in counts per arcsec², against S. Fit excess = c0 + c1·S. Background predicts c1 = 0; wings predict c1 > 0, of about S·[EEF_true − EEF_model] spread over the ring.
   (b) the radial shape of the residual after (ii)'s flat B in rings 20-30-45-60-80-100". Background leaves no trend; wings leave a falling one.
   Give c1 with its error, and the share of the outer excess that the wings could carry at the fitted c1. Say which it is: background, wings, or a mix.
3. If (2) says background, prepare D109's adoption, but run nothing:
   - write the rule into code behind the flag: (ii) with R2's background; today's B plus a REVIEW flag where the clear zone is under 30% of the footprint or no flat B fits;
   - record (not draft) the pre-registered golden prediction for the rule as coded, with the orbit golden;
   - price the template 0.5 sigma check and the red records and a50.
   Say how the flag becomes the default for v1 (code or params.conf), and whether D103's validation conclusion depends on the flag.
   If (2) points to the wings, or is unclear, stop after (2) and report.
Unchanged, with Alistair: (c) the params.conf update, by hand; (e) NGC 253 masked or fitted; (f) whether the tool follows the QA corner fix.
Post one report, and don't start a board wait. End with the rule-12 report.
