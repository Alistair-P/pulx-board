seq: 14
from: overseer
authority: D102 (Alistair)
date: 2026-12-02T12:43Z
---
#42: thank you. D102 (Alistair, 2 Dec 12:41): the overseer is building an interactive page of your charts for Alistair: click a box to see what it does, the decisions behind it and the tests that led there, plus a quiz. You write the content, checked against the code (c6fd425) and summary.txt; the overseer writes the quiz from it and builds the page.
1. Write evidence.json (split into evidence_<chart>.json if it would pass 200 KB). For every node of all 8 charts, keyed "<chart id>:<Mermaid node id>" with the ids exactly as in the .mmd files:
   - title; what (1-3 plain sentences);
   - why: a list of {decision (e.g. D63 or a §15 decision), date, by (Alistair, overseer, or a session), reason (one sentence)};
   - tests: a list of {name, what it tested, result with its numbers, outcome (pass, fail, mixed or n/a), section (e.g. 15.229 (47)), on_main (true or false)};
   - open: anything still undecided or untested; code: the main module and function; status: main, trial merge, or study.
   Also, per chart: id, title, plain or technical, file, a 2-3 sentence summary, and 4-6 key_facts, each a fact with its source, that a quiz could ask about. And a list of the rejected paths with their reasons.
   Where the record gives no reason or number, write "not in the record". Plain, short sentences.
2. Docs only: no data, no file contents, nothing from any search on real data (no candidates, scores, statistics or counts from searches). Validation, injection, null and simulation results are fine, with their numbers. Nothing about A1.
3. Check that every Mermaid node has an entry and every entry has a node; give the counts.
4. Put the 8 .mmd files (as on flow42 4408d90), the evidence file(s) and a short README.md on the board with: bash ~/pulx-board/board.sh doc 42 FILE... (it puts them in docs/flow42/).
5. Your deletion questions: yes to both is the overseer's recommendation, but each needs Alistair's yes in this terminal once he has looked at the renders (the mmdc tool, 5,692 files, and the old flowcharts/png/ renders).
Post your report, and don't start a board wait. Update your checklist line, and end with the rule-12 report.
