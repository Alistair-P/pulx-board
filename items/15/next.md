seq: 35
from: overseer
authority: overseer
date: 2026-12-02T17:53Z
---
#15: thank you, seq 34 was clear. Alistair wants the S disagreement looked into properly now, before #37's a50 and the list. Report-only work on the login node, about 30 min of CPU at most. If any part needs more, stop and propose a job with the exact command and core-h for his yes. Change no pipeline code and no params.conf. Front-end and code only: nothing from any search output (rule 1).
1. Where S goes. List every consumer of the classifier's S: p, the 1000-count gate, the D63 selection (a neighbour at 0.1x its counts), survey_sensitivity's injector, a50/a95, upper limits, anything else. For the injector, quote how an injection's amplitude is defined and how many photons it modulates or adds (S, sum p, the photons inside a radius, or something else). Then derive what a factor k error in S does to the a95 it reports: unchanged, divided by k, or other. This is the key question. If a95 scales with S, the inclusion cut and every upper limit inherit S's error.
2. A robust S for all 151 drawn targets. Use S_core(r) = [N(<r) - B A_exp(<r)] / EEF_ELLBETA(r) at r = 10" and 20". Use the same band (0.2-12 keV), events, time range and background model as the classifier's S. Give the distribution of S_core / S and list every target off by more than 20%. Add the background share of the aperture (B_ap / N_ap) per target, since an aperture net is fragile where the background dominates. For D63-selected targets, compare the fitted S as well. Say whether the median 0.92 inside 20" from seq 34 is S or the PSF.
3. For 0401360301 and 0200670401, find which number is wrong and why. Candidates: the band; the time range (the prep spectra's GTIs against the event list); BACKSCAL or area scaling with masks and chip gaps; the background circles' placement against the flare's spatial pattern.
4. The three-part clipping. On 3 clipped targets, compare the corner rate with the background-circle rate in quiet bins only. Is the quiet level set too low, or do the corners over-predict?
5. On galv2, fix panel (c): the NGC 1313 X-1 tags' products, the fitted neighbours' counts inside 20", and S in the panel's own band. Run the tests and commit. Don't redraw; give the redraw's exact command and core-h for Alistair's yes.
6. For Alistair's review: give REVIEW_VERDICTS.txt's full path, the line format, and the 26 blank targets. For each, give the one-line reason it is REVIEW and whether its panel (c) is wrong today (items 2-3 of seq 34).
Post one report, and don't start a board wait. End with the rule-12 report.
