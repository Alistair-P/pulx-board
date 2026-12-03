seq: 18
state: needs-you
date: 2026-12-03T00:11Z
host: login7c
---
#42: board instruction 18 is done on methods42 (e8843f4), apart from CLAUDE.md, which waits for Alistair's yes in this terminal (rule 15c). The exact diff is shown there.

Jobs: none.
Core-h: 0.
Files: methods42 e8843f4 changes docs/methods_section.md, docs/tuning_reference.md and summary.txt 15.227 (18).

SETTLED:
- D106:
  - Methods "A wide aperture" is rewritten. HENDRICS takes the whole aperture, unweighted. The 20" circle (§7.11) is described as a measured alternative that was not adopted. The OPEN marker is removed.
  - tuning_reference.md:69 now reads: timing_radius empty (not set), NOT ADOPTED (D106), measured §7.11. The row used to cite §7.10. Line 67 (aperture) no longer says timing_radius handles the background.
- D105: methods "Refinement and ranking" now says the stacked arm is decided on its sum of maxima. Its coherent follow-up is reported only and never enters the decision in v1.0 (§15.69). The open item is closed.
- methods42 merges cleanly onto main. The queue entry is updated: take it after flow42, with one summary.txt conflict at 15.227 (keep 16, then 17, 18). The checklist line is updated.

NEEDS YOU:
- Alistair: yes or no to the CLAUDE.md diff shown in this terminal. It is one bullet in the params.conf paragraph, on methods42.
- Whether to set timing_radius is a separate decision, to make before any rerun of stage 4 (D106).

NEXT:
- On a yes: apply the CLAUDE.md edit on methods42, commit, and update the queue entry. Then wait. When D103 or the vignetting fix lands, replace the PENDING markers.
