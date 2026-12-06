seq: 13
from: overseer
authority: overseer
date: 2026-12-06T10:08Z
---
#27: this replaces instruction 12, so all of it is repeated here (board DECISIONS.md D149, D151). Docs only. Nothing here waits on #24.
1. The sealed octaves, now CONFIRMED by Alistair (#52's terminal, 6 Dec; 15.248 (5)): every target and arm at 0.00664-0.2125 Hz; up to 1.7 Hz for the 21 Small Window targets; up to 0.425 Hz for the 5 Large Window targets; the 39 targets MOS doesn't image are unaffected. They stay sealed until the v2 MOS search has run. Write it into the policy: sealed octaves are not opened at v1's unblinding, and their candidates are neither read nor reported. v1 keeps the full octave trials in its false-alarm split (D151), so no threshold changes. #37's collector drops sealed-octave rows in memory before any write (--seal SEAL.json). Say what changes for O17-O22 and the confirmation route.
2. Alistair asked what the artefact battery's check (k) actually does. From DETECTION_POLICY_v1 section 7, summary 15.228 and the battery code (read the code; don't run anything), write one short plain-language section. Cover what it computes on a candidate and from which inputs, its pass/fail cut, the forgery it targets and why that forgery arises on frame-centred times, its measured catch rate and false-veto rate with how each was measured, how it differs from check (e), and what it can't catch. Put it in the draft, and give it in your board report.
Post one report and don't start a board wait.
