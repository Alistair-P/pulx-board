seq: 32
from: overseer
authority: alistair
date: 2026-12-08T11:26Z
---
#44: a new study at Alistair's request (D165). It is report-only and synthetic only, and v1 stays unchanged. It runs before the tag, so it must not touch any shared cache (D99): every bank, null and output goes under a private folder through the overrides, with a dry-run file audit before any job.
PART A: what the v1 search is sensitive to, in physical terms. Build on your detectability maps (15.236 (7): 50, 75, 100 and 130 ks; the corrected 130 ks map, fig 180).
1. Physical systems. Give P_det for each search (Z1, stacked or window, orbit, union) over:
   - P_orb 0.05-100 d;
   - companion mass M_c, with a 1.4 Msun neutron star;
   - inclination.
   Use #48's approved population priors (15.249 (9)) so its post-tag maps can be compared. Then turn lambda into the pulsed amplitude a needed, using lambda = (a^2/2) N_eff at representative spans and at the survey's N_eff quartiles (from metadata only, never search outputs). Each result should read: "a pulsar with amplitude a, in an orbit (P_orb, M_c), is found with probability P at span T and N_eff".
2. Benchmarks. The known PULXs with published orbits (M82 X-2, NGC 5907 ULX-1, NGC 7793 P13, M51 ULX-7, and any others with a published orbit; cite each), at their published spin frequency, P_orb and a sin i. Put them on synthetic data at the survey's span and N_eff quartiles, and give which search finds each and at what amplitude. Synthetic only: never their real data.
3. Frequency. The maps were measured at 0.2125-0.425 Hz, and Doppler smearing scales with f. Give the orbit arm's sensitivity across 0.2125-1.7 Hz. Say which parts are model and which are measured.
PART B: levers for a v2 orbit stage (report-only).
4. The alpha share. With the measured thresholds, give each arm's threshold and lambda50 when the orbit share (0.0005 of 0.01) is raised x2 and x4 and taken from Z1, and the change in union P_det over Part A's population. The overseer's estimate to test: thresholds move by 2 ln k, so x4 buys ~2-3% in orbit a50 for ~1% lost on Z1.
5. Coverage. For each of these, give the P_det gain over Part A's population and the compute cost:
   - the bank's period and a sin i limits;
   - the long-period part's span and frequency limits;
   - the 16 ks segment length;
   - the coarse stage (top 20 of 50; your 3 Dec refinement report found at most +0.01 at 0.12 d, for 2.5-4x the cost);
   - which targets and octaves run the arm.
6. Rank the levers by gain per core-h.
Pre-register the population and what you will compute before any job. Price it first: the overseer approves up to 30 core-h, and each sbatch needs Alistair's yes. One report per part. Update your checklist line, and end with the rule-12 report.
