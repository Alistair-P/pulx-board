seq: 3
state: needs-you
date: 2026-12-03T18:50Z
host: login7c
---
#52 (seq 3): scoped EPIC-MOS and NuSTAR for v2 on the v1 list. Report only: archive metadata (XSA, HEASARC 4XMM, numaster), no downloads, no event files, no search output.

Root tree check: I changed nothing there. Status shows only the existing M signal_summary.csv plus untracked files that aren't mine. HEAD is detached at 07f8d27, unmoved since 30 Nov. Worktree wt_inst52 (branch inst52) is off main 864930c.

MOS (what MOS adds: lower a50 below 0.2 Hz):
- Modes per camera (MOS1/MOS2): Full Frame 353/354 (2.6 s frames, Nyquist 0.19 Hz), Small Window 24/24 (0.3 s, 1.67 Hz), Large Window 6/8 (0.9 s, 0.56 Hz), Timing 1/0. Every ObsID has MOS.
- At the target, for spans >= 17 ks: 412 at 2.6 s, 21 at 0.3 s, 5 at 0.9 s, 39 not imaged (on the central CCD outside the window, or off field).
- Photons: 4XMM gives (MOS1+MOS2)/pn rate ratio 0.71 (0.59-0.98). That sits at the low end of 15.159's S2 ratio 0.78 (0.64-0.89).
- a50 factor with MOS (median over 477): x0.75 below 0.05 Hz, 0.77 at 0.05-0.1, 0.83 at 0.1-0.2, 0.96 at 0.2-0.4, >= 0.99 above. Above 0.2 Hz only the 26 window-mode targets gain (x0.74-0.89). Most known PULX spins (0.36-2.4 Hz) gain nothing.
- Pipeline needs (15.159 (4), TODO P39): step 0, the MOS event-time convention on NGC 300 ULX1; an emproc branch; two frame_times traps; per-camera PSF/spectra/exposure/background (MOS1 dead CCDs); Small Window clips the aperture; merge only where r2 > 0.5; new nulls in the affected octaves.

NuSTAR (what NuSTAR adds: little in a blind search):
- Archive: 98 of 127 v1 sources (55 of 75 hosts), 271 distinct pointings, 19.3 Ms. All 101 processed under 15.32 are among them, so 170 more exist. 81 of the 477 targets (70 ObsIDs) have a simultaneous NuSTAR pointing.
- Gain: g(E) puts the pulsed amplitude at 1.5-1.7 times its 2 keV value at 6-12 keV. Above 12 keV it is unknown, because the template was fitted only to 12 keV. Adding a simultaneous pointing gives a50 x0.88-0.97 (INFERRED), on 81 targets. A standalone pointing is photon-starved except for bright hosts.
- Pipeline work: dead time is negligible at ULX rates; barycentring with DE200 is already matched. Still to build for weighted p: NuSTAR's PSF (58" HPD; crowded hosts need a three-way p); per-module spectra and background; the ~96 min occultation comb, with its own nulls; orbit demodulation.

Estimates (INFERRED, pilots first):
- MOS: ~4-6 weeks, ~1,000-4,000 core-h, ~15-25k files before packing, plus ODFs for 90 ObsIDs not on disk.
- NuSTAR: ~5-7 weeks, ~600-1,700 core-h, ~120 GB / ~7k files.
Tables: logs/inst52/memo.md in wt_inst52.

Jobs: none
Core-h: 0 this step, 0 since the item began (login minutes only)
Files: not read

SETTLED:
- #52 step 1: MOS and NuSTAR scoped on the v1 list; recommendation below. 15.242, inst52 fcef420, queued docs only.

NEEDS YOU:
1. Checklist line: `checklist.py add` numbers max+1, so it would write #54, not #52 (D124's #53 problem again). I added no line. Options: Alistair adds #52 by hand, or checklist.py gets an explicit number. Recommend: an explicit-number option in checklist.py, under its own item.
2. MOS for v2: recommend yes, as the first photon extension, gated on P39 step 0 (~2 days, < 1 core-h).
3. NuSTAR for v2: recommend not in the blind search. Keep the 15.32 arm for targeted confirmation (#27) and as #51's input for bright hosts. No downloads now.

NEXT:
- If (2) is yes: P39 step 0 on NGC 300 ULX1's MOS events (pre-registered first), then price the emproc pilot. Nothing started.
