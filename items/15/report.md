seq: 27
state: needs-you
date: 2026-11-30T19:02Z
host: login7c
---
#15, Alistair's terminal items 1-5 (30 Nov): gallery job and 6-ObsID prep submitted, M82 packs restored, 2 ObsIDs dropped, spurious-neighbour vetoes built (branch d63veto 3a68cd0, suite 873/0/3), 7 validation controls change and the rerun job awaits his yes; 0763120401's null failure diagnosed (borderline shape effect, not the flare term).
Jobs: 12478039 d63gal2 RUNNING (1 CPU, 5 h cap; Alistair's yes); 12478040 6-ObsID prep array (3 ok, 3 running; Alistair's yes). Core-h: ~6.5 earlier today + these (<= 5 + ~4). Login ~2.5 h one thread today.
Files: ~135,000 / 200,000.

SETTLED:
- (1)(3) Submitted on Alistair's yes: 12478039 (gallery redraw + swap X-2 + batch 2, from d63 61717ae: no vetoes in it), 12478040 (prep of 0844860301, 0824610101, 0844860701, 0870900201, 0790830101, 0864550901).
- (2) Restored with tar -xf (#41's step): 0206080101 (827 files), 0560590301 (589), 0932391001 (455).
- (4) Dropped from batch 2: 0112570101, 0109270101 (stats/intake15/batch2_dropped.tsv).
- (5) Vetoes on d63veto (d63 untouched while 12478039 runs; merged back after): ulxregions/nbveto.py -- EDGE (>50% of events within 10" on detector edge pixels) and WING (25-150", < 2x the target's ELLBETA wing and z < 3), KEEP near a 4XMM-DR13 / CSC 2.1 source or listed target (keep files from VizieR on the login node, logs/d63/nbveto_keep.py; none -> no veto). Validation fields: 8-114 sources vetoed each (nearly all edge); the 2 neighbour fields UNCHANGED; 7 controls' sections change (5 masks, 2 background/src); M82 sections identical. Params files regenerated (membership unchanged).
- 0763120401 null (jitter, 0.85-1.7 Hz, 20 x 500): KS p 0.0084 vs 0.01 reproduced; 1% tail exact (101/100); mean Z1^2 +1.8%, largest share 1.53-1.62 Hz (KS p 0.017), elsewhere 0.12-0.84; flare term held fixed: KS p 0.0123 (pass), statistics unchanged -- not the flare term. Not in #38's red-noise records (89): making one runs the survey's red-noise stage on real data (Alistair's call). Candidate: the 20 realisations reuse the 500 frequencies, so KS overstates; check = KS of the per-frequency means. Its mask changes under the vetoes, so it is rerun anyway.

NEEDS YOU:
1. Validation rerun (wt_d63veto, `sbatch slurm/submit_d63val_rerun.sh`, 2 CPUs, 12000M, 4 h, <= 8 core-h): Alistair.
2. A #38 red-noise record for 0763120401 (real-data survey stage): Alistair.

NEXT:
- After his yes: the 10 pairs + collect; the bright-field criterion with all 3 M82 epochs and 0206080101 alone.
- After 12478039: merge d63veto into d63, keep files for every gallery field, a vetoed gallery redraw (shown first).
