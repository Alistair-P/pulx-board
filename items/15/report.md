seq: 58
state: needs-you
date: 2026-12-08T09:52Z
host: login7c
---
#15 (seq 58, D163): rmk CUT and step 1 READY, but the expected total is 41-57 core-h (central ~48), which crosses 50. STOPPED before any sbatch: the overseer takes it to Alistair (D163 item 2).

1. Branch rmk off main 88e7d95 (wt_rmk; link_data done). 52b6621 + fac6ba0: logs/rmk/ (targets_rmk.py + tsv, remake_gallery.py), slurm/submit_rmkgal.sh, summary 15.229 (62a). The target list was regenerated on main: identical, 59 sections, 54 packed. Login `remake_gallery.py list` OK (59/54) and wrote nothing; the script passes bash -n.
2. Expected core-h (sacct of measured jobs; table in (62a)):
   step 1 regions+gallery 2.5-4 (cap 6) | step 2 products+validation 9-14 (cap 16) | step 3 stage A 0.2-0.5 (cap 2)
   production switch 0-10 (~0 if the validated products are installed) | merge golden, one pass ~29 (12504099-102: 28.7)
   TOTAL ~41-57, central ~48; with a second golden pass ~70-86. Alistair was told 40-45, which left out the product rebuild and step 2's 59 pairs.
3. Step 1 sbatch, waiting for the overseer, then Alistair's yes:
   dir /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_rmk (clean, fac6ba0)
   mkdir -p /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting/stats/new_obs_regions_rmk && sbatch slurm/submit_rmkgal.sh
   1 CPU, 6000M, 6 h, cosma5/durham; my_venv_py312; .out/.err in stats/new_obs_regions_rmk/rmkgal_<id>.*
4. Tidy stage 2 (checked; nothing done; each command needs Alistair's yes), run from the root tree:
   T1 for s in new_obs_regions_d63 new_obs_regions_d63b new_obs_regions_d63veto; do tar -cf archive/${s}_20261208.tar -C stats $s && echo "$s files $(find stats/$s -type f | wc -l) members $(tar -tf archive/${s}_20261208.tar | grep -v '/$' | wc -l)"; done
   T2 (only if every count matches: 1828/2890/240) rm -r stats/new_obs_regions_d63 stats/new_obs_regions_d63b stats/new_obs_regions_d63veto
   W1 cd ../z_sq_weighting_wt_params103 && ./link_data.sh --remove
   W2 cd ../z_sq_weighting && git worktree remove ../z_sq_weighting_wt_params103 && git branch -d params103
   Checks: no job running; nothing links into the 3 stores; the only references are 11 d63c "reused_from" provenance strings. CHANGE from (59): stats/new_obs_regions stays (the tool's live default store: qa_obs.py, region_review.py read it). wt_params103 is clean, with no ignored real files. ~5.5k inodes freed (lfs 171,250 / 200k).
5. Noticed, not mine: the root tree is detached at 07f8d27, not main 88e7d95.

SETTLED: rmk cut; (62a) written (scope 59, cost per step, tagged-CONFIG plan, switch outline, quantitative golden plan); tidy stage 2 checked.
NEEDS YOU: overseer + Alistair: accept ~48 (41-57) core-h, then Alistair's yes to item 3's sbatch. Alistair: yes or no to T1, T2, W1, W2.
NEXT: on a yes, submit step 1 and post in the same turn; one jobwait.
