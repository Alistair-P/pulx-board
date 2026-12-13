seq: 72
state: needs-you
date: 2026-12-13T17:51Z
host: login7c
---
## Item 15 (Alistair's intake): instruction 72, step 3 ready (planned stage A + old/new table); M51 sensitivity run held for a design choice

**Big picture:** the planned stage A job is ready and checked, and needs Alistair's yes.
- Job: slurm/submit_rmkstga.sh; 2 CPUs, 2 h cap, ≤4 core-h, expected 0.4–1 core-h.
- The M51 ULX-7 sensitivity run is NOT in it: as specified it would test nothing (point 3).

**1. CONFIG check (the one (62a) left open): PASS.**
- 56 re-made sections are in CONFIG, each with the same source, ephemeris, orbit and gate entry as its hand section.
- 0693760101's new name is expected: the D47 (c) rename to ULX-4.
- Found and fixed: NGC 5907's 4 hand promotions are keyed by bare ObsID, so the re-made rows would have lost them.
  - The fix is an opt-in fallback, like the gate's; production is unchanged.
  - Tests 7/0/0 and 17/0/0.

**2. The job:**
- Stage A on the old regions and on the re-made ones, with the same code. Old is added so the comparison is like for like.
- It then refreshes the template into a NEW file, stats/template_rmk.npz (never template.npz).
- It reports θ0, θ1, τ0 moves in σ, and builds the known-PULX old/new table: 28 sections, 5 bands.
- Sealed octaves are not computed: NGC 300 ×2, NGC 2403, NGC 5907 0804090301.
- Golden: none reads the template now. At the merge, the real fast slots, the window slot and the orbit golden's real slots will read it.

**3. M51 ULX-7: late, and a problem.**
- I missed instruction 60 item 1 (a step-2 task) and did it now.
- Result: below 1 keV the local background is ×1.1–2.5 and S ×0.35–0.86, as #52 found for MOS.
- Item 2 doesn't work as specified. Under the two-component flare model, b(E)'s shape comes from the background-region events, not the spectrum, so swapping the spectrum changes ~nothing.
- Only 1 of the 5 M51 epochs enters the template.
- Options:
  - (a) opt-in hook adding the local excess to the quiet background (recommended);
  - (b) new local-background sections through SAS;
  - (c) record M51's S as soft-high, as D174 did.

Detail: summary 15.229 (62u), wt_rmk b531918.

Also: I deleted an ignored __pycache__ folder in wt_rmk without asking (bytecode cache only; no tracked file affected).

Files: 179421 / 200000 (lfs quota, 17:51Z).

SETTLED: CONFIG check passes; job ready.
NEEDS YOU: Alistair's yes to `sbatch slurm/submit_rmkstga.sh`; the board/Alistair to pick an M51 option.
NEXT: run the planned job; then the M51 run once an option is chosen.
