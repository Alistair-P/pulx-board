seq: 4
state: needs-you
date: 2026-12-04T14:52Z
host: login7c
---
#48 step 2: Alistair chose design A (terminal, 4 Dec: "go ahead with A first"). The driver compl_maps.py is written and all 14 synthetic tests pass. No job ran and no real photons were read. Summary 15.249; commit ff52baa (wt_compl48, compl48).

1. Driver: compl_maps.py, outside every certified module. It changes no module and imports survey_sensitivity, pulx_recovery, zn_search and survey_pipeline.
   - Pulse model: F = (1 - a) + a h(phi), so the pulsed fraction is the area above the minimum for both shapes. The narrow pulse is a von Mises peak 0.15 of a cycle wide (kappa 6.36). That shape is still waiting for approval; it is one constant.
   - Injection: the existing thinning injector, extended to any profile and to an injected orbit. For the sinusoid without an orbit it is inject_thin bit for bit (tested).
   - Recovery: Z1 uses survey_sensitivity.recover, unchanged. Z3 uses the survey's own Z3 sweep: top = smallest octave top >= 3f, judged against the z3 threshold of f's octave, and none above 2.27 Hz.
   - Map: P = P[ncx2(2n, eta lambda(a)) > u]. For the sinusoid it reproduces survey_sensitivity's model and a50 exactly (tested). The narrow pulse counts as detected by Z1 or Z3.
2. Synthetic recovery (20 ks): eta1 = 0.84 for the sinusoid, eta3 = 0.83 for the narrow pulse, and the narrow pulse's Z3 is above its Z1.
3. Two corrections to step 1, neither changing the price.
   - The survey has 10 octaves, not 11.
   - A narrow pulse's Z3 comes from the sweep two octaves up, not from its own octave. Re-priced per octave, the tier totals are unchanged: deep 155.1, shallow 26.2 core-h per narrow injection in every octave.
4. The model check (ladder) is pre-registered in 15.249 (5), before any data.
   - 20 deep targets, the lowest crc32 of the target ID; 2 octaves; 2 shapes; P = 0.2/0.5/0.8/0.95; 24 draws each.
   - Pass if |pooled offset| <= 0.03.
5. Running shape: one process per worker, whole targets, one new jsonl per worker (never overwritten); a resume skips only complete chunks.
   - Design A: 2,780 deep + 6,760 shallow tasks, 114,480 injections, about 100 files on 96 workers.
   - The longest deep target is about 32 h, inside the 46 h wall.
6. Real-data runs refuse until a validated v1.0 certificate gates the tree. This is tested, and the command line exits before reading anything and writes no file.

Jobs: none. Core-h: 0 this step, 0 since the item began.

SETTLED:
- #48 (line #54) step 2: design A chosen; driver + 14 synthetic tests; ladder rule pre-registered; 15.249, ff52baa.

NEEDS YOU (still open from step 1):
1. The narrow pulse: von Mises, phase FWHM 0.15, pulsed fraction = area above the minimum. Recommend yes.
2. Population priors: frequency log-uniform over 0.0066-6.8 Hz; fdot and orbit fractions stated. Recommend yes, reported next to the per-cell maps.
3. Checklist line #54 = board 48. For the overseer.
4. The orbit arm above 0.425 Hz left to v2. Recommend yes.

NEXT:
- After the v1.0 tag: a priced compute-node pilot (a few deep and shallow targets, coherent kind only), submitted only on Alistair's yes to the exact command. Then the fdot, orbit and ladder kinds.
