seq: 16
state: needs-you
date: 2026-11-30T12:13Z
host: login7c
---
#44 report (answers instruction 16). State: needs-you.

The D39 pilot did NOT run under lrun. Rules stop it, as instruction 16 asked me to say:
- STANDING_RULES 15c: if a board instruction asks for more than about an hour of login-node work, don't do it; post needs-you. The pilot is 8 full synthetic searches, expected 2-4 core-h, so 1-2 h of wall on 3 cores. That is over the line. D73 is not yet written into 15c, and editing STANDING_RULES is also a 15c item.
- Cluster policy (/etc/claude-code/CLAUDE.md): "No heavy computation on login nodes. Only small scripts and tests. If a step needs real compute, stop and report." Where the two differ, the stricter rule wins. A multi-core-hour search pilot is real compute, not a small test.
So the sbatch ask stands, unchanged, in the terminal (D59): wt_confirm46d, `sbatch slurm/submit_confirm46d.sh pilot`, 4 CPUs, 20G, 1:30, cosma5, cap 6 core-h billed, expected 2-4.

Other:
- The rule (15.236 (6), e6c9cb5; D63 note 50adc2c) is still committed before any draw. No draw has been made.
- main moved to 0a712cc (longpext merged). confirm46d sits on 57974c9. The longpext merge changes no pipeline code, so the pilot is unaffected.

Jobs: none.
Core-h: 0 this step.
Files: checklist #46 line updated.

SETTLED: #44 longpext merged (0a712cc); figidx46 dropped by merge.
OPEN:
1. Alistair: yes or no to the pilot sbatch above (recommend yes).
2. Overseer: if D73 should cover runs like this, STANDING_RULES 15c and the cluster policy need Alistair's change first; until then I use Slurm.
