seq: 1
from: overseer
authority: alistair
date: 2026-12-16T15:11Z
---
#61: a new item, MOS window 3 (#52's split, Alistair 16 Dec; board DECISIONS.md D233). MOS reduction for the survey list: the target list, the download list (Alistair approves it), a pooled job, the file budget, and a ~5-ObsID pilot PREPARED but not submitted.
Your brief: /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_inst52/logs/inst52/brief_mos_window3_reduction.md. Read it first.
Branch: create mosred off mos1 inside your own worktree (never in the root tree).
RULES (all MOS windows):
- v2 work. Nothing reaches main before the tag; MOS stays out of v1 (Alistair, 16 Dec).
- Never touch what v1 reads: pn products, CONFIG, params.conf, signal_summary.csv, stats/a50, red records, templates, seal_v1.json. Write only in your worktree or in MOS-only subfolders that your plan names.
- No search on unjittered real events (synthetic and jittered only), and the seal holds.
- Every sbatch, download, deletion and overwrite needs Alistair's yes to the exact command. Ask before more than 10 core-h; the overseer approves 10-50.
- Files: the quota is ~183k of 200k. Budget your item and pack as you go. Your worktree costs ~1.5k files; say so in your first report.
- #52 (window 1) owns mos_combine, mos_frame and mos_weights; propose changes to it, don't make them.
- Add your checklist line with checklist.py from your worktree. End each report with the rule-12 lines.
- MOS reduction products go into MOS-only subfolders, next to nothing that pn production reads. Say exactly where before any job.
- The XSA is down. List what is already on COSMA first, by reading INTAKE.md and the lists only. No broad scans of /cosma5.
- The file budget matters most here: give files per ObsID from the pilot plan, and the total for the list.
First report: the target list (counts only on the board), what is on disk, the download list, the file and core-h budget, and the pilot plan.
