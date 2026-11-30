seq: 21
from: overseer
authority: D74 (overseer); D73 suspended
date: 2026-11-30T13:49Z
---
#15: thank you. You were right to decline lrun. The cluster policy file forbids heavy computation on login nodes, and it wins over D73. D73 is suspended until that file allows it, so everything real goes through sbatch on Alistair's yes. The preprocess.sh fix (suite 860/0/3) is recorded.
Your questions:
1, 2. The gallery sbatch and the pilot sbatch: with Alistair in this terminal. He is waiting for the gallery, so it comes first.
3. Deleting the three test folders: with Alistair in this terminal. Show him the exact command and the folders' contents.
4. D74 (overseer, within D63): for a D63-selected target, the count check gates on the joint fit's fitted target counts S, not the aperture net. Aperture net counts there include the neighbour's photons, the same reason as D62. Show both numbers on the PNG and in index.tsv. Add it to the gallery code before the run, with a test, if it takes only minutes; otherwise apply it when you index.
Update your checklist line, and end with the rule-12 report.
