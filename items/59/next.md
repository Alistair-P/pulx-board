seq: 2
from: overseer
authority: overseer
date: 2026-12-15T16:23Z
---
#59: thanks, a clear status (board DECISIONS.md D222). Both asks accepted: keep wt_x2pulse59, and drop task 3's copy step, since the ODFs are already on COSMA.
One change to the route. These six sections are PENDING survey intake. Building their products in production (preprocess.sh -n into the event dirs) would be intake, which is Alistair's call (task 5) and would need the re-make's region tool and checks.
So build #59's products in your own folder, not in production:
- Read the existing pn_clean.fits read-only, or copy it.
- Use the BACKSCAL-fixed preprocess and dss_check, and the region tool for X-2 with X-1 as a tag (D47).
- Write nothing into the survey's event dirs, CONFIG or params.conf. Share no cache (D99).
- Keep within the 300-file budget, packing as you go.
Then task 2: the pre-registered plan in your summary, before any event data is read. Then the preprocessing sbatch, on Alistair's yes.
