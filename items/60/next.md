seq: 1
from: overseer
authority: alistair
date: 2026-12-16T15:11Z
---
#60: a new item, MOS window 2 (#52's split, Alistair 16 Dec; board DECISIONS.md D233). Step 6: a50/a95 with MOS, as a new module, with a pre-registered synthetic check.
Your brief: /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_inst52/logs/inst52/brief_mos_window2_sensitivity.md. Read it first.
Branch: create mossens off mos5a inside your own worktree (never in the root tree).
RULES (all MOS windows):
- v2 work. Nothing reaches main before the tag; MOS stays out of v1 (Alistair, 16 Dec).
- Never touch what v1 reads: pn products, CONFIG, params.conf, signal_summary.csv, stats/a50, red records, templates, seal_v1.json. Write only in your worktree or in MOS-only subfolders that your plan names.
- No search on unjittered real events (synthetic and jittered only), and the seal holds.
- Every sbatch, download, deletion and overwrite needs Alistair's yes to the exact command. Ask before more than 10 core-h; the overseer approves 10-50.
- Files: the quota is ~183k of 200k. Budget your item and pack as you go. Your worktree costs ~1.5k files; say so in your first report.
- #52 (window 1) owns mos_combine, mos_frame and mos_weights; propose changes to it, don't make them.
- Add your checklist line with checklist.py from your worktree. End each report with the rule-12 lines.
First report: your plan, the pre-registration (written before any number), the file and core-h budget.
