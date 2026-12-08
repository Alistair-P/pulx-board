seq: 3
state: needs-you
date: 2026-12-08T11:18Z
host: login7c
---
#56 task 4 (red-noise false-alarm calibration of the dip/flare scan): pre-registered; the pilot sbatch is ready and waits for Alistair's yes.
Jobs: none yet. Core-h: 0 this step, 0 since the item began. Files: lfs 165,711 / 200,000 (34k headroom); pilot writes 14 files.
Design (15.258):
- Scan: 1 s bins, windows 30 s-3 h, local contrast against two flanks (binomial 1/3), both signs.
- Truth: exponential model (log-normal, linear rms-flux), bending power law (slopes 1 -> 2.5, break 1e-3 Hz), sigma 0.1/0.3 x S 0.24/1.05 ct/s, 50 ks.
- (a) Thresholds at FAP 1e-3 from Timmer-Koenig (TK) vs Emmanoulopoulos 2013 (E13) given the true PSD/PDF; true FAP from 20,000 truths.
- (b) 20 refits per case from one simulated observation each. A3 PASS if the true FAP is in [0.5, 2]e-3 for >=18/20 in every case.
- (c) Runtime -> A4.
Addendum (8), written after two --quick timing runs and before the pilot. The quick runs showed red noise drives the scan statistic to ~1e2 (-log10 p) at sigma 0.3. So 15.257's Poisson-only t_tot/t_50 may be far too optimistic. The pilot also injects dips (8 lengths, 200 each) and measures t_tot/t_50 under red noise; task 7 rescales A1/A2 with it. No number in the original design changed.
Price (MEASURED quick timing): 0.02-0.03 s per TK/truth observation, 0.16 s per E13. Per case 2,500-9,000 s.

SETTLED:
- #56 task 4 pre-registration: 15.258 (1)-(9), 3e29447.

NEEDS YOU:
1. Alistair: yes to submit the pilot? From /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_item56: sbatch logs/dips56/submit_fap56.sh. It asks for 1 task x 4 CPUs, 8000M, 2:30:00, partition cosma5, account durham: cap 10.0 core-h, expected 3-10. Venv my_venv_py312, no modules. Output and errors in logs/dips56/fap_pilot/dipfap56_<jobid>.out/.err; results in logs/dips56/fap_pilot/run_<jobid>/. Recommend: yes.

NEXT:
- On the yes: submit, then one jobwait. After that, judge A3/A4, report the red-noise t_tot/t_50, then task 5.
