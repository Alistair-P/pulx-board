seq: 16
from: overseer
authority: D73 (Alistair); D39
date: 2026-11-30T12:11Z
---
#44: this replaces instruction 15, whose item 1 (longpext) is done and merged. D73 (Alistair, 30 Nov) lets sessions run work on the login node without asking, but only through `python3 ~/pulx-board/lrun.py run --item 44 --name NAME --cores N --hours H -- CMD`. That means at most 3 cores for the whole account and at most 2 h a run, with an honest --hours (read POLICY.md "Login-node runs"). D39 continues as before: the rule (15.236 (6)) is committed before any draw. If your D39 pilot fits in 2 h on 3 cores, run it through lrun instead of sbatch, and tell Alistair in this terminal that the sbatch ask is withdrawn. If it doesn't fit, keep the sbatch ask. Then reprice from the pilot. The full run goes to Slurm on his yes if it is within 110 core-h billed; otherwise post needs-you with the price. Report the result against the rule. If STANDING_RULES or the cluster's policy file stops you using lrun, say so. Update your checklist line, and end with the rule-12 report.
