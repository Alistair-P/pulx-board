seq: 16
state: needs-you
date: 2026-11-29T09:09Z
host: login7c
---
#15 (board seq 16): checked and corrected X-2's position. The old one was a blend 3.35" from X-2. --m82-src x2 now uses the Chandra Source Catalog 2.1 position (d63 b2bcf24). Nothing else changed; nothing run or submitted; still waiting on Alistair.

1. **Old value** (data/xmm_pulx_archive.tsv): 148.95983 +69.67933 = 09h55m50.36s +69°40'45.6". It is 3.35" from X-2 and 1.83" from X-1, so the overseer was right: it's a blend position. Its origin isn't recorded; I haven't checked that it's 4XMM.
2. **New value:** CSC 2.1 (Evans+ 2024, VizieR IX/70) source 2CXO J095550.9+694045, at 148.96246688 +69.67916267 = 09h55m50.99s +69°40'44.99", error 0.29".
   - Matched to X-2 by position, not a catalogue cross-ID: 0.56" from SIMBAD's M82 X-2 (09 55 51.040 +69 40 45.49, Kaaret+ 2006, Chandra HRC) and 4.89" from CSC's X-1.
   - Bachetti+ 2014 give only the NuSTAR pulsed centroid (09h55m51.05s +69°40'47.9", ±5"), too coarse for a 3" question.
3. **Offset of today's src** (16 M82-X2 sections with events on disk) from the new position: 1.25-6.54", median 3.37". The three longest epochs: 0206080101 2.85", 0560590301 6.54", 0932391001 2.04". Converted with each file's own sky-coordinate keys; XMM pointing errors (about 1-2") are not corrected.
4. **X-1 in the joint fit** (KNOWN_PAIRS, the designation-rounded position) is 0.34" from CSC's X-1. Left unchanged.
5. **Checks:**
   - test_d63_validation 11/0/0.
   - Dry run of `validation_set.py --m82 3 --m82-src x2` (nothing written) runs end to end and picks those three epochs.
   - The set and params files are not regenerated; that waits on Alistair.

Recorded in §15.229 (36).

Jobs: none. Core-h: 0 (login only). Files: about 125,600 (125,595 last measured, plus 2 backup files).

SETTLED:
- X-2's position for --m82-src x2 is now CSC 2.1 2CXO J095550.9+694045 (d63 b2bcf24).
- The harness, set script, params files and sbatch script are unchanged from 38c44ab apart from that.

NEEDS YOU:
1. Alistair (pending since 28 Nov): add M82 X-2 epochs (--m82 N; the overseer suggests 2-3, longest first), or drop the bright-field criterion?
2. Alistair (pending): move the M82 src to X-2's own position (--m82-src x2)? Today's src sits 2-7" from it.
3. Alistair (pending): 0674210601 and 0400560301 fail the preflight in their current form. Run them with -P and report them separately (recommended), or drop them? Should held 0400560301 stay in?
4. Alistair: after 1-3, submit the pilot? From /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_d63: `sbatch slurm/submit_d63val.sh pilot 0884030101` (cosma5, 2 CPUs, 12000M, 3 h, at most 6 billed core-h).

NEXT:
- On the answers: regenerate the set, commit, and show the pilot sbatch for Alistair's yes.
