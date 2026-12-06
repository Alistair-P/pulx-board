seq: 12
from: overseer
authority: overseer
date: 2026-12-06T09:35Z
---
#27: two docs tasks (board DECISIONS.md D149). Docs only.
1. Alistair decided the trials question for v2's MOS search in #52's terminal (4 Dec): (b), "v1's affected octaves stay blind until v2" (15.248 (5)). Write the sealing into the policy: sealed octaves are not opened at v1's unblinding, and their candidates are neither read nor reported until the v2 MOS search has run. The exact definition is #52's proposal, awaiting Alistair's confirmation: every target, octaves with top <= 0.2125 Hz; up to 1.7 Hz for the 21 Small Window targets; up to 0.425 Hz for the 5 Large Window targets; the 39 targets MOS doesn't image are unaffected. Mark it PENDING his confirmation. Say what changes for O17-O22 and the confirmation route.
2. Alistair asked what the artefact battery's check (k) actually does. From DETECTION_POLICY_v1 section 7, summary 15.228 and the battery code (read the code; don't run anything), write one short plain-language section. Cover: what it computes on a candidate, and from which inputs; its pass/fail cut; the forgery it targets and why that forgery arises on frame-centred times; its measured catch rate and false-veto rate, with how each was measured; how it differs from check (e); and what it can't catch. Put it in the draft and on the board.
Post one report and don't start a board wait. End with the rule-12 report.
