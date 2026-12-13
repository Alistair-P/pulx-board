seq: 5
state: needs-you
date: 2026-12-13T10:11Z
host: login7c
---
#56 seq 5 (D198): one-sided follow-up PRE-REGISTERED and priced; job ready, waiting for Alistair's yes.
Pre-registration: summary 15.276 (11)-(12), commit ef65180 (written before any fresh number). Synthetic only.
- Fresh seeds for everything that decides (57_100+s, 57_200+...); run 12539757 is the pilot only.
- Population model, fit and thresholds unchanged from (3). New: 25 probe observations per grid sigma per
  realisation (500 per point), thresholded by the existing population like a new observation.
- Registered points: S 0.40 / 2.09 ct/s x sigma 0.020-0.112 (14). sigma 0.15/0.20 reported only (no quiet
  target there; Q cap makes FAP undefined at S_hi -- a pilot input, stated).
- A3-onesided: at each point >= 90% of probes with true FAP <= 2e-3; u at the cap counts as a fail.
- Cost reported per point: share with FAP < 0.5e-3; power for a 50%, 1 h dip at the population thresholds
  vs at the exact-1e-3 threshold.
- Power-median rule (overseer's suggestion adopted): NOT worth building if power < 0.5 at the quiet set's
  median (S 0.40 ct/s, sigma 0.063, L 3600 s).
- GO for a census after v1.0 only if A3-onesided PASS, power-median >= 0.5 and A2 re-count >= 30/15.
- Deviation recorded: the two-sided rule became one-sided after (9)'s result.
Price: ~6.3 core-h CPU; billed ~8-10 (6 CPUs x ~1.5 h); cap 15 (D185 has 16.3 left). Quick login test ran
end to end (numbers not reported). Output only in logs/dips56/rescue_onesided/; no survey cache read (D99).
NEEDS YOU: Alistair's yes in #56's terminal to:
  cd /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_item56 && sbatch logs/dips56/submit_onesided56.sh
  (6 CPUs, --mem 12000M, --time 02:30:00, -p cosma5 -A durham)
Files: 179158 / 200000 (lfs quota, fresh).
