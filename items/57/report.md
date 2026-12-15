seq: 2
state: needs-you
date: 2026-12-15T16:02Z
host: login7c
---
#57 (checklist #58): step 2, copying and packing the inputs. Done; the freeze was lifted by D218. Two gaps block parts of tasks 3-4.

- Packed into logs/weights57/inputs/: 8 files, ~122 MB, sha256 of every original recorded (summary 15.278 (9), fc86479).
  - 73 IN targets (survey_pipeline --list): their src/bkg data spectra, plus per-bin sums of p, p^2, p^3, p^4 and photon
    counts. The sums were computed on login through load_observation (426 s, 1 thread).
  - Calibrators: 69 open stage-A sections (P13 21, NGC 5907 25, M82 X-2 15, M51 ULX-7 7, NGC 4631 X8 1), with their
    spectra. 16 sealed sections were left out: NGC 300, NGC 2403, NGC 4631 X8 0943790101, 7 of NGC 5907 and 5 of M51.
  - Production template.npz (422ac772) for the A_prod variant, and seal_v1.json.
- GAP 1: no response (ARF/RMF) and no spectral fit (N_H, model S(E)) exists anywhere in the project. The spectra have
  RESPFILE NONE and the pipeline uses net data counts. Method B, truth T2 and task 3's N_H correction need these.
  SAS (rmfgen/arfgen) and HEASoft XSPEC are installed, but this is new processing on ~142 observations: pilot, price,
  then Alistair's yes to an sbatch.
- GAP 2: NGC 1313 X-2 has no stage-A section, so its hardness-state test can't run.
  M82 X-2 has 15 open sections D216 doesn't name.
- Method A and the A-vs-A_prod comparison need no new inputs.
- link_data.sh made 324 links in the worktree (standard; they count as files).

Jobs: none
Core-h: 0 this step, 0 since the item began
Files: 191,908 / 200,000 (fresh lfs quota, 15 Dec)

SETTLED:
- #58 step 2: inputs copied and packed (15.278 (9), fc86479). Gaps recorded.

NEEDS YOU:
1. Alistair: make responses and N_H fits (SAS + XSPEC, ~142 obs), pilot first? Recommend yes: B cannot be tested without them.
   Alternative: one response per filter and N_H from a quick per-target fit. Cheaper, but approximate.
2. Alistair: NGC 1313 X-2 has no stage A. Recommend dropping it from task 3, recorded as a deviation.
3. Alistair: use M82 X-2's 15 open sections as calibrators? Recommend reporting them separately (X-1 contaminates below 2 keV).

NEXT:
- On a yes to 1: write the response and fit driver, pilot 3 observations on login, then price the job for your yes.
- Meanwhile: task 3 on a(E) alone, and the method-A grid, both from the packed copies.
