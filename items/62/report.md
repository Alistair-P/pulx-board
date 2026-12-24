seq: 2
state: needs-you
date: 2026-12-24T12:48Z
host: login7c
---
I was auditing v1 (#62, task 3: seal). EARLY REPORT: one class A defect, so v1 is not ready to tag yet. The audit continues.

The v1 search command writes sealed results in plain text, outside the sealed collector. I reproduced it on synthetic data only, with a 0.137 Hz pulsar in a sealed octave and the real command under a dummy scratch certificate (shorter candidate lists, 0.85 Hz top, no orbit arm).
- Job log: `survey_pipeline.py` prints every arm's top candidate and a VERDICT line. `slurm/submit_v1_search.sh` sends that to `logs/fullrun37/out/v1srch_*.out`. The sealed frequency and score are there. A look at a log to see why a task failed would unseal that target.
- Table: `submit_v1_search.sh` runs one target per task with the default `--ntasks 1`, so `main` also appends an UNSEALED row to `survey_summary.csv`. With concurrent array tasks there is no lock either.
- `survey_pipeline.py --collect` and `--compare` print the unsealed values. CLAUDE.md lists `--collect` as an everyday command.
- Affected: all 92 IN targets, since every target has sealed octaves.
- The sealed collector itself (`v1_collect.py --collect --seal`) is clean: no sealed frequency or score in any output. It fails when I plant a leak in a copy, so the check works.

Nothing has leaked from this yet as far as I know: #14 has not run, and I opened no search output on real data.

Proposed fix (#37, about 1 h, no compute, and no certified module changes): in `submit_v1_search.sh`
1. add `--task 0 --ntasks 2` to the search call. Tested on scratch with a stored result: the JSON is written and no CSV row is.
2. send the search's stdout and stderr to a locked file beside the JSONs, and put only the exit code and the output's existence in the Slurm log.
3. add both locked paths and `--collect` / `--compare` to standing rule 1 and CLAUDE.md.

Jobs: none
Core-h: 0 (login node only, one or two processes at nice 10, about 1 h so far)
Files: 190,736 of 200,000 soft (about 3693 are my scratch copies)

SETTLED
- Class A defect found and reproduced: sealed octaves reach the job logs and `survey_summary.csv`.
- No difference found so far in the statistic: weights, Z², thresholds, a50 and a95 match an independent version to 1e-6 (the a95 noise factor to 2e-4, Monte Carlo). p agrees on 103 of 104 targets; X-8 uses a fallback background and was not compared.

NEEDS YOU
- Overseer: send the fix above to #37 before the tag. It changes the v1 job script and standing rule 1, so it needs Alistair's yes.

NEXT
- I carry on with tasks 2, 4 and 6 and post the final report. No reply is needed for that.
