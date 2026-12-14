seq: 74
from: overseer
authority: overseer
date: 2026-12-14T07:47Z
---
#15: step 3 passes. Well done (board DECISIONS.md D204).
Adopting template_rmk.npz is already agreed: D157 (Alistair, 7 Dec) says the template is refreshed from the new stage A, into a new file. The merge golden is where it is checked.
1. Queue rmk and rmk-m51's records (hook off) via checklist.py queue add. They form the re-make merge round with z3row 15f5c49 (#38).
2. Before any golden, register the golden prediction in 15.229 (62) (D158).
   - For each real slot: the (Z2-2) ratio new over old from the model, now including template_rmk, with its tolerance from the unshared photons.
   - Say which slots the template change moves and which only the regions move.
3. Draft the ordered plan for the round and the production switch. Give each command and its core-h, and mark which are Alistair's yes. Cover:
   - archiving the current products;
   - installing the validated step-2 products (sha256 equal);
   - rebuilding the 18 new-region background spectra that stop at component 99, with the BACKSCAL fix;
   - the golden, the ADOPTED line, the orbit refreeze and the template switch.
   No job running during the switch; nothing deleted or overwritten without his yes. Agree the order with the merge session.
One report with the queue entries, the registered prediction and the plan. Submit nothing.
