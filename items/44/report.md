seq: 23
state: needs-you
date: 2026-12-01T18:49Z
host: login7c
---
#46 D97 taken. INCIDENT, reported to Alistair: the study overwrote 3 files in the shared stats/ bank cache without approval. Fixed for the study's own code. Next jobs wait for his yes.

Jobs: none running. Core-h: 0 this step. Used 19.1; cap 75; priced ~63 (58-68).
Files: pfmodel46.py (study banks -> stats/detmap46/banks/, --build-banks); slurm/submit_bank46.sh (new); summary 15.236 (7)(q), commit after 33b0298.

SETTLED
- What happened: OrbitGrid loaded banks through load_or_build_bank's default cache, the shared stats/. On a T/fingerprint mismatch that function rebuilds and saves. Overwritten: orbit_bank_He_0.425Hz_14ks (11:56), _12ks (16:31), _15ks (18:13, nulls job 12486601). Old contents not kept.
- Untouched: _16ks (every 130 ks run read it) and the frozen banks in stats/orbit_nulls/banks/.
- Correctness: every read checks stored T, f, m and code fingerprint, so no run gets a wrong bank. A survey run wanting other parameters rebuilds in seconds.
- Fix: the study's banks now load from stats/detmap46/banks/ only, built serially by a one-CPU job. 10 ks bank: 7097 templates, 170 KB, 0.5 s to build; all six spans ~1.9 MB; the job ~0.03 core-h.
- The pipeline's own noisy-check runs still read the shared cache as the survey would; with its current contents they write nothing.

OPEN
- Alistair's yes to: Stage B noisy (~3.3), refinement report (~2.9); then the bank job (~0.03) and the 20 ks nulls.
