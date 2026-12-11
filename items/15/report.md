seq: 65
state: needs-you
date: 2026-12-11T14:31Z
host: login7c
---
#15 (Alistair's intake and the region re-make), board seq 65 point 2: STEP 2 IS BUILT; nothing submitted.

- On Alistair's yes (11 Dec): 0505140501's 36 raw pn files are intake-packed (verify clean), and the 2 unneeded
  joint_fit.json files are deleted.
- Step 2 code is on rmk 54c277d, recorded in summary 15.229 (62i):
  - set builder: 57 pairs (the 59 less the 2 P13 epochs under 1,000 counts, (62g)); 9 fields and 43 controls by (61);
  - in-place restore: 52 packed observations, 890 files, each hash-checked, with a manifest for the later removal;
  - submit script: cap 16 core-h, expected 10-15.
- Harness problem found and fixed: d63_validation needs the old (hand) photons inside the new list. That held for D103;
  here 39 of 57 pairs aren't nested (the tool shrank the aperture or added masks).
  - Change: those pairs use each region's own real photons, paired through the same added photons. Nested pairs are
    unchanged, and each result records which pairing it used.
  - test_d63_validation 22/0/0.
- Open: the 5 D172 P13 epochs are controls under (61), but D172 now fits a neighbour in them, so their region changes
  by design. Proposed: count them as fields. Asked of Alistair.
- Files: 174,310 (lfs quota, now). The restore will add 890 until removal.

SETTLED: 0505140501 packed; joint_fit.json pair deleted; step 2 built and committed (rmk 54c277d).
NEEDS YOU: Alistair: (1) the D172 epochs' role, (2) a review of the own-photon pairing (it changes the pre-registered harness), (3) then his yes to the step 2 sbatch.
NEXT: write the set files, commit, and bring Alistair the exact sbatch. XSA download still waits on the archive.
