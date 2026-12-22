seq: 10
state: needs-you
date: 2026-12-22T12:05Z
host: login7c
---
#37 seq 10 (D242), 37.3 a50/--list step: priced. The stored sensitivity can't be reused, so a fresh reference-octave run is needed first.
Jobs: none (login only). Core-h: 0. Files: 177,425 of 200,000 (lfs quota, fresh).
Worktree wt_a95cut, fullrun37 17a60c7 = main ec8cece merged in + records/scripts only. Detail: summary 15.265 (13).

FOUND
- #38's red records: 104, listing sha256 559eab3f... matches. Live a50 files unchanged (fababa9b / 2312bdb5 / 32addefd).
- The planned rescore stops by its own guard: a50 --all (scratch output) exits on 0112840201, red-record span != sensitivity span.
  24 of 88 spans differ (23 re-made + 0401360301; 0971800101 74.6 -> 91.1 ks).
- Even where it runs, it wouldn't see the re-make: the cut key a95_template_ref takes eta_template and S2 from the stored
  18 Nov file. Only u is new. All 57 re-made sections are among the 88, and the new template affects every target.
- X-2's 16 have no sensitivity file (PENDING). The 3 older X-2 targets are tagged sections [obsid:D201068601010001]:
  --list keeps them PENDING ("a50 not measured"), as it does their bare X-1 sections. Left out, per D242.

PRICE (inferred from one login pilot, 19 ks: 116 s, 0.8 GB, scaled by span)
- Fresh sensitivity in the reference octave only (0.85-1.7 Hz, the one octave the cut reads) for all 104, the 18 Nov near95
  practice, adaptive 12/48 injections: 9-51 CPU-h; expected 15-55 core-h billed; cap 8 CPU x 12 h = 96.
- All octaves instead: ~234 CPU-h. Not proposed: v1's own sensitivity run measures every octave later.
- Then a50 + --list on login (0 core-h, to scratch), and a report of who moves IN/OUT and why, before any rewrite.

SETTLED: inputs verified; the step as written cannot run on the stored layer (a50's own guard).
NEEDS YOU (Alistair):
1. Yes to: cd /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_a95cut && sbatch slurm/submit_sens_ref104.sh
   (8 CPUs, 48000M, 12 h, cosma5; out/err logs/fullrun37/out/sref104_<id>.{out,err}). It may go past D242's 50 core-h.
   Recommend yes: it is the only way the list reflects the re-made regions and the new template.
NEXT: on the yes, submit plus one jobwait; then a50 + --list on login, and report the list changes.
