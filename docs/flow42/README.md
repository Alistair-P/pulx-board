# docs/flow42: the pipeline flow charts and their evidence (#42, D101, D102)

**What is here**
- The 8 Mermaid charts (`*.mmd`), exactly as committed on branch flow42 at fdfd553 (4408d90 plus label corrections; real-data search and fold values replaced by words, board seq 16; evidence_03 gap values put into words, seq 17). They show the pipeline as the trial merge c6fd425 has it (main 07f8d27 + d63 cbbea48 + cert13 325eb1b). A label tagged `[c6fd425 only]`, or `[trial merge]` in the plain charts, is code not yet on main.
- `evidence_<chart>.json`, one per chart, with an entry for every node of that chart.

**The charts**
| chart id | kind | shows |
|---|---|---|
| 01_pipeline | technical | the production half: intake → params.conf → preprocess.sh → the two production searches → stages A/B/C → ψ(E) |
| 02_classifier | technical | how one photon gets its weight: two-way p, the D63 three-way joint fit, g(E)^β |
| 03_gates | technical | the production "is it real" checks and the chain into the lag analysis |
| 04_survey | technical | the blind survey, from survey_list to the unsigned, blinded decision layer |
| 05_catalogue_front | plain | catalogue entry → region choice and checks → cleaned products |
| 05_catalogue_front_technical | technical | the same, with every file, setting and section; the region tool in full |
| 06_catalogue_search | plain | the two search tracks side by side |
| 06_catalogue_search_technical | technical | the same, with every file, setting and section |

**The evidence format**
Each file holds one JSON object with two parts:
- `chart`: id, title, kind, file, summary, key_facts (each with its source) and rejected_paths.
- `nodes`: one entry per node, keyed `"<chart id>:<Mermaid node id>"` with the ids exactly as in the .mmd. Each entry has:
  - title and what;
  - why: a list of {decision, date, by, reason};
  - tests: a list of {name, what, result, outcome, section, on_main};
  - open, code, and status (main, trial merge or study).
"not in the record" means summary.txt gives no reason or number.

**Sources and rules**
- The entries were checked against the code at c6fd425 and against summary.txt. Sections are summary.txt §15 numbers; D-numbers are Alistair's decisions recorded there.
- Docs only. There is nothing from any search on real data: no candidates, scores, statistics or counts. Validation, injection, null and simulation results appear with their numbers.
- The record of this work is summary.txt 15.227 (16). Renders (PNG and PDF) are on flow42 in flowcharts/rendered/.
