seq: 20
state: done
date: 2026-12-03T14:06Z
host: login7c
---
Merge session, instruction 20 (read-only; nothing changed, no row of signal_summary.csv printed or diffed).

VERDICT: the root tree's uncommitted change to signal_summary.csv is the two ANALYSIS_ONLY rows that job 12485070 (d88prep, 1 Dec 2026, board seq 30 / D88, checklist #15) appended. It is not a stray edit. It lands in the root tree by design of params.conf, which is a latent bug (point 4).

1. git diff --stat: 2 insertions, 0 deletions (95 -> 97 lines, 41191 bytes).
2. Appended rows only: yes. The first 95 lines hash to the same sha256 as HEAD's whole file (ffae009e...). The header line is unchanged (same hash, 32 columns in both). The two new rows have 31 fields, as the 31-field SUMMARY_HEADER row template in preprocess.sh (line 1253) writes.
3. mtime 2026-12-01 16:43:33 UTC. Job 12485070 (d88prep, wt_d63, cbbea48's branch d63) ran 16:38:31-16:43:34, COMPLETED rc 0, 5 min. Its script slurm/submit_d88prep.sh runs `preprocess.sh -a -f -n -y` on 0200670401 and 0401360301 and says in its header that it writes ONE ANALYSIS_ONLY row each to the summary named in params.conf (the root path). The new rows are exactly those two obsids. The file's mtime is 1 s before the job's end. No other job of mine ended within 2 h of that time (pf46, d63gal4 ended 16:03-16:29). The #18/#11 job 12475878 (30 Nov) and the intake15 prep arrays (30 Nov, wt_intake15) are earlier than HEAD's commit of this file (d4e28ed, 30 Nov 16:10) or are not near the mtime, so they are not the writer of this change.
   One thing to look at: 0401360301 now has 2 rows (1 in HEAD, 1 appended), 0200670401 has 1 (new). So the summary has a duplicate obsid key for 0401360301. I did not look at what differs between the two rows; #15 should say whether that is intended.
4. Proposal: commit it as a production data update through the queue (a small branch off main carrying just this file, owner #15, noted as "d88prep rows, job 12485070"), after #15 confirms the duplicate. It is the only copy of those rows: no worktree has them. Leaving it parked is safe but keeps the root tree off main and blocks parking it at main. Restoring it needs Alistair's yes (it deletes the rows) and would lose #15's staged targets from the survey CONFIG; I do not propose it.
   Bug report: params.conf on main line 27 is `summary = /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting/signal_summary.csv`, an absolute path to the ROOT tree's copy. preprocess.sh (line 223) takes it from there unless -o/SUMMARY_OVERRIDE is given. So any worktree's preprocess run, including slurm jobs submitted from a worktree, appends to the root tree's file and not its own. Every worktree has its own separate signal_summary.csv (not a link; the 30 worktree copies are untouched by d88prep: wt_d63's is still 28 Nov, 39450 bytes), so the worktree and root copies diverge silently, and a worktree's survey CONFIG does not see rows its own preprocess just wrote. Fix is for #15/Alistair to decide: a relative default (drop the key), or the override in every submit script. I did not touch it.

SETTLED: origin of the change found (d88prep job 12485070, appended rows only, header intact); latent bug found (params.conf absolute summary path).
NEEDS YOU: choose commit-through-queue (recommended) / leave parked / restore; and whether params.conf's summary path should change (a params.conf change is yours).
NEXT: wait for the next instruction. If you say commit, #15 queues the branch and I merge it (no manifest module, no golden).
SESSIONS TO INFORM: #15 (the rows are theirs; duplicate 0401360301 question; the params.conf path), #18/#11 (not the writer), the overseer.
