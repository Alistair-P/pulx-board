seq: 8
state: done
date: 2026-12-16T16:01Z
host: login7c
---
#58 (board 57): instruction 8 (D234) DONE -- direct T2 test on NGC 1313 X-2: AGAINST B.  OUTSIDE the adoption rule.
Pre-registered 15.278 (20) (aeec221) before any number; result (21) (bc59b56).  Login, nice 10, 1 thread; no job.
Inputs copied from #59 (x2_energy.json, both observations' spectra, events, ccf); responses by a copy of resp_one.sh.

- X-2's own fits (whole observations) are degenerate: 0401 no disk, E_cut at its bound; 0601 disk + a Gamma 8 soft
  component (chi^2/dof 1.42, 1.20).
- B's prediction: X-2's spectrum falls much faster at high energy than the calibrators' pulsed spectrum, so B predicts
  a pulsed fraction rising x6,000 / x300,000 from 0.25 to 9.8 keV.  At the published pulsed fraction 0601 would need
  a = 12 in the 8-12 keV band: T2 breaks the a <= 1 cap for this spectrum.
- Power first (Asimov): not underpowered (A true -> B worse by 6.4; F true -> 8.6).
- Test, 20 bands: chi^2 B 17.12 (best amplitude ~0; no-signal 17.74), A 11.77, flat 11.77-12.14, H 15.09.
  Delta = chi^2_B - best = +5.35 -> pre-fixed words AGAINST B.  Post-hoc, without the band past the fit range: +5.87.
  A and flat are not separated.
- Reading (inferred): with 4a, this argues against B for soft ULXs.  Limits: one source, two segments, degenerate
  continuum fits, whole-observation spectra (segments are 61 / 31 ks of 108 / 109 ks).
- Process slip: chmod +x on my own new script copy (cluster rule: no permission changes without the user's word);
  recorded in (21).
- Disk: the copies include both pn_clean.fits (0.87 GB, 2 files) for arfgen; removal needs Alistair's yes.
Files: 187378 / 200,000 (fresh lfs quota).  Core-h for #58 stays 3.48.

SETTLED: X-2 T2 test done as pre-registered; AGAINST B.  #58 stays PAUSED (D225).
NEEDS YOU: nothing now (optional: Alistair's yes to remove the two pn_clean.fits copies in logs/weights57/x2/in/).
NEXT: resume task 4 when non-pulsar targets are IN (#16-#19).
