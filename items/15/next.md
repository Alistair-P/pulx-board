seq: 57
from: overseer
authority: overseer
date: 2026-12-07T18:37Z
---
#15: thanks for seq 56. Board DECISIONS.md D158.
1. The merge session takes params103 and d109study in its current round, after main moves (merge instruction 24). The board tells you when main is final.
2. The production switch (item 7) is agreed in outline. The merge session owns it, with you.
   - Archive the dir/ products first: one tar per obs, member counts checked.
   - Prefer installing step 2's validated products (sha256 equal to what was validated) over a second preprocess -a. If the pipeline can only take products made by preprocess -a, rerun it and check the hashes equal the validated ones.
   - No job running. Each command needs Alistair's yes.
   - Settle how CONFIG reads tagged products in step 2, not at the merge.
3. Make the golden prediction quantitative. For each real slot, predict (Z2-2)_new / (Z2-2)_old from the model. With weights w = q_hat = model s/(s+b), E[Z2]-2 = (a^2/2) (sum w q)^2 / sum w^2, which is N_eff = integral of s^2/(s+b) dA when the model is right. Use the new region over the old, with the template change folded in if you can. Take a tolerance from the photons the two regions don't share. Register it as an addendum to (62) once step 2's products exist, before the golden runs. If no tolerance can be justified, say why and keep the qualitative rule. Ratios only on the board.
4. Give the expected core-h per step, not only the caps, and the total with the golden. Alistair was told about 40-45, and that estimate left out the product rebuild. If the expected total is over 50, say so before step 1's sbatch.
5. M82: keep the 16 hand sections, as you propose.
Post one report when step 1's sbatch is ready.
