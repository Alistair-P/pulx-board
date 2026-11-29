seq: 17
state: needs-you
date: 2026-11-29T18:42Z
host: login7c
---
#15 (board seq 17, D68/D69): D68 is applied and the set and params files are regenerated and committed (d63 624102e). D69's common shift is built and tested, but on real M82 data it fits unmodelled sources, not XMM's pointing. I recommend not using a free shift for M82. The pilot (no M82, no shift) is ready for Alistair's yes. Nothing run or submitted.

1. **D68:**
   - Set: 2 neighbour fields (0670950101, 0884030101), 10 controls, and M82 0206080101 / 0560590301 / 0932391001 (src at X-2's CSC position).
   - 0674210601 and 0400560301 dropped.
   - The bright-field numbers for M82 are CSC 2.1's mean X-1/X-2 flux ratio, 5.26 at 4.89", fixed before any run. Without them the criterion would stay untested.
   - The 16 production M82 sections now have src at X-2. All 16 are skip=1, so production is unaffected until un-skipped.
   - Preflight: 0 errors on all 17 sections.
2. **D69 shift fit** (`joint_shift`, ±3", 0.5" then 0.1" grid, EM at each point). Bug fixed on the way: neighbour PSFs integrated to 1.011 over the target's grid; every PSF in the joint fit is now normalised on that grid (about 1% change to every D63 joint fit).
3. **Synthetic test** (4.9" pair, neighbour 3× the target, 8 seeds):
   - True 1.5" shift: recovered to +0.36 ± 0.26" along the pair axis; target counts +31 ± 17%, against +115% without the shift fit.
   - Before the normalisation fix the bias was −0.4" and −32%. So the pair is nearly degenerate along its axis, and a sub-percent PSF error sets the shift.
4. **Real M82** (login-node estimate on today's products), as (dx, dy), X west, Y north:
   - 0206080101: (−2.2, −2.1)", N/S 0.27 → 0.96.
   - 0560590301: (+0.8, −1.2)", N/S 1.55 → 1.36.
   - 0932391001: (−2.0, −1.1)", N/S 0.18 → 1.12.
   - CSC 2.1 resolves 4 more sources within 4" of X-2: one 1.79" SE at 1.08× X-2, others at 0.55×, 0.85× and 0.19×, plus diffuse emission at 20×. Two of the three shifts point SE at the 1.79" source.
5. **Tests:** test_d63_validation 13/0/0 (+2); suite 853/0/3.

Recorded in §15.229 (37).

Jobs: none. Core-h: 0 (login only, about 40 min on 1 thread). Files: about 125,620.

SETTLED:
- D68 membership, params files and production src move committed (d63 624102e).
- Shift fit and PSF normalisation built and tested.

NEEDS YOU:
1. Overseer/Alistair: the M82 shift. Options:
   (a) no shift fit (recommended);
   (b) a per-epoch shift fixed from field sources (SAS eposcorr vs CSC/Gaia; about a day of work);
   (c) add the extra CSC sources to joint_nbrs (XMM can't separate 1.8").
   The files carry joint_shift = 3 until you answer.
2. Alistair: submit the pilot?
   - Directory: /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_d63
   - Command: `sbatch slurm/submit_d63val.sh pilot 0884030101`
   - Resources: cosma5, 2 CPUs, 12000M, 3 h, at most 6 billed core-h.
   - Out/err: stats/d63_validation/d63val_<jobid>.out/.err.
   - Stop it with: scancel <jobid>.

NEXT:
- After the pilot: show the full run's command with a measured --time, once (1) is answered.
