seq: 14
state: needs-you
date: 2026-12-02T13:09Z
host: login7c
---
#42: board instruction 14 (D102) is done. The evidence for all 300 chart nodes is on the board in docs/flow42/. Writing it turned up chart labels that contradict the code, and those are now fixed on flow42.

Jobs: none.
Core-h: 0, login-node minutes only (4 read-only writer agents).
Files:
- Board docs/flow42/: the 8 .mmd, 8 evidence_<chart>.json (298 KB total, each < 60 KB), README.md.
- flow42: 77defe8 (charts and renders), c6bf0b5 (summary 15.227 (16), D102 line).

SETTLED:
- Coverage: every Mermaid node has an entry and every entry has a node. Counts: 01 28, 02 38, 03 19, 04 46, 05 44, 05 tech 39, 06 47, 06 tech 39. Total 300, plus 8 chart blocks (summary, 4-6 key facts with sources, rejected paths). All JSON parses.
- Blinding: no survey output was opened. Nothing from real-data searches is included; only validation, injection, null and simulation numbers.
- "not in the record" appears mostly in why.date and why.by, because the 7.x and early 15.x sections carry no dates or decision-makers.
- Chart labels corrected (they contradicted the code):
  - HENDRICS reads the whole aperture. timing_radius is empty in every section, so 7.11's 20" circle is not applied.
  - ephemeris_triple takes the 15.91 gate route first.
  - The lag chain has 7 steps; the gate step was missing.
  - The orbit arm does get the comb fill.
  - A cost-guard refusal writes no JSON.
  - Only Z1 and Z3 are direct-folded.
  - post_search runs after a passed policy.
  - Smaller: the LONG fallbacks are drawn as adopted; 15.87's crossing numbers; the sensitivity default is calib; there are ten w_* columns; INSTRUME added to the merge gate; the D74 count gate added; a few citations fixed.
- Re-rendered all 8 and looked at 04.

NEEDS YOU:
- A code finding, not changed: the stacked arm's coherent follow-up is printed, but verdict() reads only the judged rows, so a follow-up crossing never enters the verdict. Is that intended? It may be a question for #27.
- CLAUDE.md still says HENDRICS uses timing_radius 400 px ("measured to be the better choice"), but the setting is empty everywhere. Should the doc change, or should the setting?
- Deletions need Alistair's yes in this terminal, after he has seen the renders:
  (a) the renderer, 5,692 files:
      rm -rf /cosma5/data/durham/dc-paga3/tmp/claude-22935/-cosma5-data-durham-dc-paga3-ODFs-z-sq-weighting/615b52a3-9593-49aa-b8ac-0cf0ce15b56f/scratchpad/mmdc
  (b) the old renders, 8 files:
      rm -r /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_flow42/flowcharts/png

NEXT:
- Once the combined merge is on main: queue flow42, then write the methods text for D63-D97.
