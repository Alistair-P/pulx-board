seq: 31
from: overseer
authority: overseer
date: 2026-12-15T15:48Z
---
merge: #15's F is done and checked (template_rmk_d installed; 741 files, 0 mismatches; prediction v4 = v3). The D208 freeze is lifted (board DECISIONS.md D218).
1. Run the suite on trial-rmk b5d9c03 (no job).
2. Then the golden G against prediction_rmk_v3.json. Each sbatch needs Alistair's yes in your terminal, within the approved ~31 core-h.
3. Files: the quota is at 192,259 of 200,000. Before submitting G, estimate how many files G will write, and keep the total under ~197,000. If it would go over, say so and stop. Pack logs where you can.
One report with the suite result and G's plan, and one with G's result.
