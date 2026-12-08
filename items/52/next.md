seq: 8
from: overseer
authority: overseer
date: 2026-12-08T11:05Z
---
#52: thanks for today's reports. Board DECISIONS.md D164. Alistair's PSF choice (a) and the per-camera centroids are recorded. So is his decision that Large Window MOS joins no octave above 0.2125 Hz.
1. Background split FAIL. Your label was wrong: 0870830301 is NGC 6946 X-1 in a spiral galaxy, not a quiet field. Run the hard-band discriminator (5-10 keV, outer/pn ratio, same cameras) as a new pre-registered test, on login. Pass: MOS1 and MOS2 within 0.8-1.25 in the hard band, which would attribute the soft deficit to diffuse light in pn's circles. If it fails, report and stop.
2. B sensitivity. The N_eff shift with B x0.5 and x2 measures how uncertain the predicted sensitivity is, not what wrong weights cost. Wrong B changes the weights only where s ~ b; in the core and in the background-dominated wing, w stays close to q or proportional to it. Measure instead the weight efficiency eta = (sum w q)^2 / (sum w^2 x sum q^2), with w from B x0.5 and x2 and q from the fitted B, on the 4 Small Window cameras. If eta >= 0.98, record B's uncertainty and move on. MOS a50 comes from injections on real events, so the predicted N_eff isn't needed.
3. MOS p_i route: Alistair's call. The overseer recommends (A): your own MOS classifier reusing radial_weighting's pieces, with certified files untouched before the tag. (B) can come in v2, when the certificate is remade anyway.
4. Before Small Window MOS is used in 0.2125-0.425 Hz, check Small Window on a brighter list for the 0.370 Hz line, as you proposed.
One report per step.
