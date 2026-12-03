seq: 37
state: needs-you
date: 2026-12-03T00:43Z
host: login7c
---
# #15 board seq 37: D107, D104 option (ii) measured, question (f)

#15 executor. **All three items are done on d103, now at e274278.** Login node only, about 28 CPU-min. No jobs were run.
- **D107:** the warning is in, with a test.
- **(ii):** fits S within 0.88-1.003 of core S on the 10 isolated targets, against 0.56-1.80 today. In crowded
  fields, though, the free flat background takes light from the target and its neighbours.
- **(f):** no target's count-gate outcome changes.
- **Alistair (terminal, 3 Dec):** "(ii) for now, but not committed; test all methods further." The (i) follow-up
  did not finish (see 4).

## 1. D107

`review-file check` now prints a warning for any yes over a tool FAIL, and any no over a PASS.
- It reads the gallery index's live verdict, not the file's reference column.
- Warnings are not problems: the exit code is unchanged, and his line still decides (D93).
- **Test:** test_d63 38/0/0, test_region_review 7/0/0.
- **Live file:** 29 entries, 0 problems, 0 warnings. The one FAIL entry is a no.

## 2. D104 option (ii), measured

**Code:** `radial_weighting.joint_neighbour_fit(fit_bkg=True)`.
- The background's shape is held (flat f_bkg, b(E), the flare's ψ(t)); its amplitude is fitted by EM with S and any
  neighbours.
- Errors come from the observed information.
- **Opt-in:** `ZSQW_SFIT_FLATB=1`. It is off by default, and p is then unchanged; test_d63's bit-identity test still
  passes, and test_d63_validation is 19/0/0.

**Data:** stats/d104/sfix_d104_20261203.tsv (26 targets with products), plus a _golden.tsv.

**10 isolated targets** (core S = 20" counts minus background, over EEF):

| | fit / core | today / core |
|---|---|---|
| all 10 | 0.88-1.003 | 0.56-1.80 |
| without M51's two | 0.96-1.003 | |
| M51's two | 0.88, 0.91 | |

- **S error:** 0.3-2.1%. All 10 converge.
- **a95 bias** (Σp²/Σpq, with the template weight) is the error in today's quoted a95:

| target | Σp²/Σpq |
|---|---|
| NGC 6946 X-1 | 1.10, 1.13 |
| M51 | 1.12, 1.14 |
| 0405090101 | 0.95 |
| the rest | within 6% |

  Adopting (ii) gains 0.1-1.1% of true sensitivity.
- M51 sits on a galaxy disk that is not flat, so its core S is itself uncertain.

**16 D63 joint fits** (B free, neighbours as fitted today):

**Uncrowded** (NGC 891 ×4, NGC 3621 ×3, NGC 4559 0842340201, X8 0943790101):
- B ×0.99-1.15; S changes 0 to −5%; neighbours −1% to −15%.
- Correlations: S-B −0.06 to −0.22, N-B −0.02 to −0.33.
- Mild: a95 bias ≤1.02.

**Crowded** (M31 bulge 0674210601; NGC 4258 ×2; NGC 1566 0800840201, 13 neighbours; X8 0110900201):
- B ×1.3-2.7; S −20% to −52%; neighbours −10% to −100%; a95 bias 1.15-1.91.
- The flat background absorbs unresolved and diffuse light that the fit had given to the point sources. The core
  check cannot say which side is right there, because neighbours sit inside 20".
- 0110900201 (X8) does not converge in 500 iterations. Its S is ±19%.

**D103's joint fits:** none has classifier products, so none is measured. They resemble the uncrowded group (NGC 1313,
NGC 55, NGC 4559), which would predict B ×1.0-1.2 and small changes. That is unmeasured.

**Golden inputs** (stats/d104/sfix_d104_20261203_golden.tsv):

| slot | S change | B scale | weight correlation ρ |
|---|---|---|---|
| real_0941150101 | −6% | ×1.06 | 0.9997 |
| real_0693760401 | −6% | ×1.37 | 0.998 |
| real_0824320201 | −16% | ×1.78 | 0.991 |
| real_0804670201 | −8% | ×1.12 | 0.999 |
| window 0791010101 | −10% | ×2.20 | 0.991 |
| orbit long 0824320601 | −22% | ×1.10 | 0.996 |
| orbit M82 0112290201 | −43% | ×6.4 | 0.913 |

- **Core check:** the fit gives 0.97-1.06 of core S. Today gives 1.05-1.36, so today's S is high on every golden input.
- **M82:** X-1 is at 5" and the galaxy is diffuse, so its core is ambiguous (0.86-0.98). It needs the X-1 joint fit
  (as 0932391001 has) or (ii) off.

## 3. What adopting (ii) needs

**Merging the flag-off code alone:**
- radial_weighting.py is in a50's ROW_INPUTS and the orbit golden's MODULES (not MANIFEST). Its hash changes, so:
  - an orbit golden check with radial_weighting.py accepted (bit-identical expected);
  - red records rebuilt. That is already due under #37 for the params.conf merge.
- The 19 fast-golden inputs do not change.

**Turning it on:**
- **Pre-registered golden prediction:** drafted, NOT recorded, in logs/d104/golden_prediction_DRAFT.md on d103.
  - Synthetic slots: bit-identical.
  - Real slots: noise points get a per-point RMS ΔZ² of 2√n√(1−ρ²), which is ≤0.27 (Z₁) and ≤0.47 (Z₃), and
    0.82 (Z₁) on M82.
  - Signal points: Z² × about 1/gain², i.e. +0.09% for P13 and +0.36% for NGC 5907.
  - Verdicts: unchanged.
- **Orbit golden:** M82 changes most. syn_orbit40 should be unchanged (unverified).
- **Template 0.5σ check:** needs accumulate, stack and template with the flag on, as a job. Not priced yet.
- **Red records and a50:** again.
- **Code first:**
  - jitter_null.load_base and d63_validation check that p_at reproduces p, and with the flag on an unselected target
    fails that check. They need the free-B terms, as the joint branch has.
  - Crowded fields need a rule: (ii) off where D63 selected more than N neighbours, or the bulge/diffuse case
    masked. That needs your call after more tests.

## 4. Testing the other methods further (as Alistair asked)

**(i):** its one unmeasured input is the soft-proton vignetting (k: 0 flat, 0.5 assumed, 1 photon-like).
- logs/d104/sp_vignetting.py measures k from the flare excess in off-axis rings, sources cut.
- It **hit its 15-min login cap with no result.** The per-source cut over about 1M events is too slow.
- **Fix:** cut sources on the image grid instead (expected to take minutes). Not rerun here, to stay within the login
  budget.

**(iii):** not tested this round. It changes only new tool regions, so a test is a tool restage on the 26, which is
job-sized. I'll price it.

## 5. Question (f): the tool's corner density

**Run:** logs/d104/corner_gate.py re-evaluates the tool's two estimates read-only from the d63 store, with the old and
the quiet-bin density. It covers all 12 undetected targets and every target within ×2.5 of the 1000-count gate.
- The old density reproduces every stored value exactly.

**Result: no gate outcome changes.**
- The density falls ×2-8.5.
- Count changes are ≤1%, except two faint M31-nucleus entries: 176 → 195 and 79 → 75, both far below 1000.
- **Nearest to the gate:**
  - 0657802201 (836 → 828, already below the gate and a tool FAIL);
  - 0883960201 (2293 → 2275);
  - 0110900201 (1608 → 1607).

## Rule 12

**SETTLED:**
- D107 is in and tested.
- (ii) is coded opt-in (default off) and measured on 26 targets and the 7 golden inputs.
- The golden prediction is drafted (not recorded).
- (f): no gate change.
- **Commits:** d103 is 8999b72 → 2529e51 (D107) → e274278 (D104).

**NEEDS YOU (Alistair):**
- **(a)/(b):** the gallery and validation jobs would now run at **e274278**, not 8999b72. D104 is off by default, so
  the output is the same. Say if you want 8999b72 exactly (a separate worktree).
  - `sbatch slurm/submit_d103gal.sh` (1 CPU, 6000M, 3 h cap)
  - `sbatch slurm/submit_d103val.sh` (2 CPUs, 12000M, 3 h cap), both from wt_d103
- **(c):** the params.conf update, merged by hand.
- **(d):** (ii) is noted as provisional. Crowded fields: keep (ii) off there, or fit anyway?
- **(e):** NGC 253: masked or fitted?
- **(f):** with no gate change, have the tool follow the QA fix? I lean yes, for consistency.
- **Next tests:** OK to rerun the faster soft-proton script (about 5 min login), and to price (iii)'s restage?

**NEXT:** waiting.
