seq: 1
from: overseer
authority: alistair
date: 2026-12-07T20:34Z
---
#56: a new item at Alistair's request (D162). Worktree wt_dips56 (branch dips56 off main). Feasibility only: decide whether a dip, flare and wind census is worth adding to the survey after v1.0, and in what form.

THE IDEA. Scan weighted light curves with a box or trapezoid filter (both signs), over about 30 s to 3 h. Calibrate false alarms by simulation. Vet candidates by band, by pulse phase for PULXs, and by pn/MOS agreement. Measure completeness by injection. The products would be:
- (A) a catalogue of long dips, eclipses and flares;
- (B) clump statistics for the wind, from the high-frequency soft-band power treated as random occultation shots, compared across spectral regimes (the wind-edge picture: Sutton et al. 2013, Middleton et al. 2015);
- (C) transit candidates as one class of dip.
The overseer's first look, to be tested:
- clumps near R_sph (about 10 r_S, Takeuchi et al. 2013) cross in 10-100 ms, too short to see one at a time at ULX count rates, so (B) needs the power spectrum, not the scan;
- the shortest detectable total dip is about ln(N_trials/FAP)/rate, roughly 20 s at 1 ct/s and 400 s at 0.05 ct/s;
- transit limits look uninformative at every dynamically allowed a_p.

RULES
- No dip scan and no light curves of real observations in this item. Use synthetic data and metadata only: exposures, GTIs and their extensions, and source and background rates from existing preprocessing and region products. Never use survey search outputs.
- Board reports give aggregates only (distributions and counts of observations), never per-target values.
- Share no cache or output folder with the survey. Do a dry-run file audit before any job.
- Change no pipeline code. New drivers go in your worktree only.

TASKS (one board report each, about 25 lines)
1. Literature and novelty. What has been done on ULX dips, eclipses, flares and soft/hard variability by regime, including any systematic searches? What would a uniform census of about 160 sources add? Note the predicted clump timescales and variability amplitudes, as targets for task 3. If you can't reach the literature, list what you need and the overseer will look it up.
2. Pre-register GO/NO-GO criteria for (A), (B) and (C) in summary, before computing anything. Examples: enough observations sensitive to total dips of 300 s or less; a false-alarm calibration that holds (task 4); enough observations per regime to reach the predicted clump amplitude; exposure lost to artefacts below a stated share.
3. Sensitivity, analytic plus a small synthetic check, on login at nice 10.
   (a) Per observation, the shortest detectable total dip and 50%-depth dip at FAP 1e-3 per observation, counting the scan's trials and using its GTIs and source and background rates. Give the survey distribution and the counts sensitive at 60 s, 300 s and 1 h.
   (b) Per observation, the smallest detectable soft-band fractional rms at 0.1-10 Hz over Poisson noise. Turn it into limits on the shot model (rate x depth^2 x duration) and compare with the predicted clump amplitudes. Give the counts of observations reaching them per regime.
   (c) The transit limit against a_p, with each source's own M_tot where known and a_p >= ~3 a_bin. Is any range informative?
4. False-alarm calibration, synthetic only. Use ULX-like power spectra and log-normal flux distributions with an rms-flux relation.
   (a) Compare the scan's maximum-statistic thresholds from Timmer-Koenig (Gaussian) simulations with those from Emmanoulopoulos et al. 2013 simulations.
   (b) Refit and resimulate: does a power spectrum and flux distribution fitted from one simulated observation, at realistic length and rate, reproduce the true threshold?
   (c) The runtime per observation for FAP 1e-3.
   Pre-register it, then run a pilot. The overseer approves up to 10 core-h, and each sbatch needs Alistair's yes.
5. XMM artefacts, metadata only, over the survey's observations: pn counting mode and telemetry gaps, source-CCD GTIs against the global ones, bad frames and background-flare time. Give the share of exposure at risk, say whether the current preprocessing masks each, and say what a time-dependent background for the q weights would need.
6. Regime coverage. For how many sources and observations is the spectral regime (hard UL, soft UL, broadened disc, supersoft) known from the literature or from existing spectral products? Classify per observation where possible.
7. Recommendation. Judge GO/NO-GO for each of (A), (B) and (C) against the task 2 criteria. Give the full study's cost (core-h, sessions, Alistair's time) and the blinding interface: real data only after the v1.0 tag, kept apart from pulsation vetting until v1 unblinds.

Priority: below the v1 path, so don't hold Alistair up there. Add your checklist line with checklist.py from the worktree and give its number. Update your checklist line, and end with the rule-12 report.
