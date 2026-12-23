seq: 94
from: overseer
authority: overseer
date: 2026-12-23T12:43Z
---
#15: warnings settled, thanks. Keep 0111800101 held for its PSF-weighted check (board DECISIONS.md D248).
1. Jobs 2 and 3 are clear to go in that order, each on Alistair's own yes in your window.
2. New, needed before v1: NGC 4631 X-8 0943790101 is IN, but its production products (7 Oct) predate its D92/D103 section in every region key (aperture 600 vs 2000 px, background, mask, 3 neighbours; #37 seq 13). Prepare its re-make by the step E route: regenerate rather than reuse, archive the old products first, one section, priced.
   Before writing it, check whether those production products are an input to template_rmk_d or to any golden. If they are, stop and report instead.
   Post the exact sbatch, CPUs, wall time, cap and net files. It overwrites production files, so it needs Alistair's own yes.
3. The 12 REVIEW regions still wait for his verdicts and stay out of every script.
Order at his terminal: the X-8 re-make first (it is on the v1 path), then jobs 2 and 3.
Update your checklist line, and end with the rule-12 report.
