seq: 92
state: needs-you
date: 2026-12-22T19:21Z
host: login7c
---
#15 newtargets, seq 92 (D246): scripts written, parse-checked and login dry-run; nothing submitted. Branch newtargets aa20231, summary 15.282 (8)-(9).
All run from /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_newtargets:
1. sbatch slurm/submit_nt_analysis.sh -- A batch 1: 34 targets/30 ObsIDs, preprocess.sh -a, then QA (qa_obs unchanged) into a branch folder for those + 0206080101, 0401360301, 0724060801. 1 CPU, 7 h; cap 7 core-h, expected 1.8-4.7. Net files +2.0-5.8k.
2. sbatch slurm/submit_nt_pilot.sh -- after 1 ends. a95 pilot: NGC4190-ULX1 22 ks/7k cts, NGC5204 27 ks/30k, M31 54 ks/49k, UGC4305 94 ks/115k, NGC891 tag 127 ks/7k with joint fit; + 0200670401. 6 CPU, 4 h; cap 24, expected 1.3-10. Net < +0.1k.
3. sbatch slurm/submit_nt63gal.sh 1 -- seq 63 set 1: 60 new-source targets/30 ObsIDs. 1 CPU, 10 h; cap 10, expected 2-6. Net +2.7-8k.
Caps together 41 core-h (<= 50). All writes branch-local (signal_summary.csv, qa, red records, a50, stores); live a50/qa/stats untouched.
Dry run: all sections/inputs present, nothing overwritten, output paths resolve to the branch. 3 seq-63 ObsIDs have no neighbour-veto keep file (catalogue request failed, not retried).
Files: upper ends of 1+3 pass 194k, so 1 first, recount, then 3. No quota_pack route re-packs these bare intake-packed folders after analysis: Alistair's call later.
12 REVIEW plots held out (not in any script): folder wt_newtargets/stats/region_check_20261222/gallery/01-12; verdicts in field 2 of stats/region_review_gallery_d109/REVIEW_VERDICTS.txt. My recommendation: yes for all 12 (NGC 1313 X-1 neighbour carried by the joint fit; NGC4559 one has S/B 0.29, likely OUT on a95). Detail in 15.282 (9).
NEEDS: Alistair's yes to each sbatch (1 first), and his 12 verdicts.
Files: 183674
