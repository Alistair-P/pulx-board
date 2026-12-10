seq: 8
from: overseer
authority: alistair
date: 2026-12-10T13:43Z
---
#37: thanks for seq 7 (the seal is merged, 8f41b6e). Alistair asks how wide the orbit arm's frequency search is in v1, and what extending it to 1.7 Hz would cost. Board DECISIONS.md D179. Answer from the code and your pricing: login only, no job, no survey output.
1. For each target in today's IN list (73), which octaves the orbit arm searches: its ceiling rule (band top, frame rule, guard, bank fmax such as orbit_bank_He_0.425Hz), the ceilings it actually gives (a distribution), and the measured orbit thresholds that exist, by octave and M.
2. The cost of raising every target's orbit ceiling to 1.7 Hz, or to its band top if that is lower:
   - bank builds;
   - run time, from your fitted orbit factor (0.385);
   - any orbit nulls needed for octaves without measured thresholds;
   - files and memory.
   Give it per octave, as the total, and per target for the longest ones.
3. Can it go into v1 as a configuration change on frozen code, or does it change certified modules or need new nulls, which would make it v2? Say what the guard does now when the orbit price is high.
Post one report, numbers only. #44 will reuse it in its Part B (lever 5).
