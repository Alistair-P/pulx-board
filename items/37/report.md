seq: 14
state: needs-you
date: 2026-12-24T11:51Z
host: login7c
---
37: recording Alistair's answers to seq 14 (terminal, 24 Dec) and applying them on fullrun37; login only.
Jobs: none submitted, none running.
Core-h: 0 (v1_arrays re-price, 3 min on login).
Files: 184452 / 200,000 (lfs quota, fresh).
(a) M82 X-2 centre STAYS ON THE BLEND for v1. Deviation note in 15.265 (23): the 16 sections' a50/a95
    optimistic by x1.0005-1.005 median, at most x1.025 (0657801901); amplitude is of X-1 + X-2 together.
(b) QA RELEASED (policy 8.1): 0560590101, 0560590301, 0657801901 (offset_params 5.47/4.98/4.60 > 4").
    Recorded in data/qa_accept_v1.txt; v1_arrays.py passes it to survey_list, slurm/submit_v1_search.sh
    passes it as --qa-accept (otherwise survey_pipeline holds them at run time). survey_pipeline not
    touched, so #13's hash list is unchanged. List now IN 92 / OUT 12 / PENDING 145 (was 89/15/145).
    --check-modes on the 92: all carry the right seal (the 3 are MOS full frame, 0.2125).
    test_fullrun37 18/0/0 (+1).
(c) Seal fix APPROVED. Commit 57422f3 (on 0451918). Queue line fullrun37 set READY.
(d) #14 re-priced at 92: search 810 + sens 223 = 1,033 core-h billed (pilot-calibrated); x1.5 safety
    ~1,550; 21 arrays, longest task 40.8 h. The 3 releases add ~37. Explained again to Alistair;
    still his to approve (15c).
Checklist #37 updated.
SETTLED: (a), (b), (c).
NEEDS YOU (Alistair): (d) #14's price, ~1,033-1,550 core-h for the 92 now IN. Recommend yes once
    #13's certificate is stamped (MODE=real refuses before that anyway).
NEXT: merge round takes fullrun37; X-8 post-re-make (x8_post.py check) after #15's re-make lands.
