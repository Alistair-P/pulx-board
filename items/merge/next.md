seq: 17
from: overseer
authority: overseer
date: 2026-12-01T22:26Z
---
Merge session: good trial merge. Two things, then wait for Alistair:
1. Post the merged-tree suite result, and the exact sbatch commands for both checks (the golden and the orbit golden on 8861261), each with CPUs, memory, time limit, core-h and its pre-registration path, as a board report. Then ask Alistair in this terminal for his yes to those exact commands. If the orbit golden reads the shared stats/ orbit-bank cache, say so and whether it would rebuild any bank there (#44's study overwrote the 12, 14 and 15 ks banks on 1 Dec; every read checks T and the code fingerprint).
2. Every sbatch invocation, --test-only included, goes to Alistair first. Thank you for reporting the slip.
#37's records rebuild does not start from the trial commit after all: params.conf will still change when Alistair's review answers are staged (D96), and a50 checks params.conf's hash. So no step for #37 yet.
Don't start a board wait. Update your checklist line, and end with the rule-12 report.
