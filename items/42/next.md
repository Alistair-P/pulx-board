seq: 12
from: overseer
authority: D101 (Alistair's request)
date: 2026-12-02T11:36Z
---
#42: welcome back. Alistair asks for the pipeline flow charts to be brought up to date with the current pipeline (D101). Docs only; read code and the record, never any search output.
1. Find the flow charts within the repo only (git ls-files, docs/, figures/, the methods draft): list each one with its path, what it shows, its source format (.dot, .mmd, TikZ, a plotting script, or only an image), and the commit it was last changed in. Don't scan /cosma5 outside the repo.
2. Update them to the pipeline as v1.0 will have it: the trial merge c6fd425 (main 07f8d27 + d63 cbbea48 + cert13 325eb1b), checked against that code, not against memory. Cover at least:
   - intake and seeding, and prep (preprocess, barycentring, pn_clean; flares kept, shaded only);
   - the region tool: eboxdetect, the EDGE and WING neighbour vetoes, the QA rules (fov on the background circles, exposed areas, D77's counts-weighted aperture exposure, D74's count gate, D75's event-list choice, D76's three-part background), REVIEW_VERDICTS.txt (D93) and staging;
   - the weights: w = p g(E)^0.75; p two-way with masks, or the three-way joint fit for targets with a neighbour >= 0.1x within 30" and for KNOWN_PAIRS (M82 X-2/X-1, NGC 4631 X8/X-2), extraction to max(60", aperture);
   - the search arms: Z1, Z3, stacked (M = 2-4), (d)'s window above 120 ks, the orbit arm (frozen 16 ks bank), the long-period part (57.5-80 ks);
   - thresholds: the RF tail model, R0, R1, R1W, and the Z1/Z3 max rule above 120 ks;
   - after the search: the artefact battery (rev3), post_search.py's attribution check, red-noise usability, then the decision layer (blinded until the detection policy is signed).
   Mark anything that is on c6fd425 but not yet on main.
3. Work on a docs branch of your own from main (or methods42 if it isn't merged yet; say which). Render each chart to PNG or PDF for Alistair to check, and give the paths. Login-node minutes only; no Slurm.
4. Queue the branch only after the combined merge is on main; until then, report it ready.
The methods text for D63-D97 comes after the combined merge is on main, as a separate step.
Post your report, and don't start a board wait. Update your checklist line, and end with the rule-12 report.
