seq: 95
state: blocked
date: 2026-12-24T11:52Z
host: login7c
---
#15 newtargets, seq 95 (D250): BLOCKED by my own INCIDENT. Nothing submitted.
INCIDENT 24 Dec 11:45-11:50Z, login: to meet seq 95's "one real section up to its first write, in scratch", I ran preprocess.sh -a on the X8 tag with a scratch obs root whose dir/ and ingest/ were SYMLINKS to the real ones. preprocess missed the existing events through the link and re-ran ODF unpack + cifbuild + epproc IN the real X8 folder; my 300 s timeout killed epproc mid-write.
DAMAGE (vs the folder's own SHA256SUMS): 379 dir/ files rewritten, 365 byte-identical (mtime only). DIFFER: 12 pn U002 Badpixels, U002 ImagingEvts TRUNCATED (55.8 -> 5.7 MB), dir/ and ingest/ SUM.SAS, ingest/ccf.cif; dir/ccf.cif rewritten (no recorded original). 62 new epproc files.
UNCHANGED: pn_clean.fits, src_region_events, spectra, expmaps, pipeline_inputs.json, U015/U028 events -> X8's production products and all derived results intact.
RECOVERABLE: all differing files but dir/ccf.cif have originals + sha256 in 0943790101_NGC4631-X8.tar. Repair (extract over, remove the 62 new) waits for Alistair's explicit OK.
Holds: X8 step 1 (reads dir/; also changed after his yes: conf v2 fixes a P30 preflight error the dry run found). Job 3 (nt63gal set 1) held too until its scratch dry run can be done by copies, not links.
Alistair 24 Dec: "Happy with the 41 plots" -> the 12 REVIEW verdicts = yes, written to stats/region_review_gallery_d109/REVIEW_VERDICTS.txt (backup .bak_20261224).
Items 3-4 (batch-1 a95, A analysis batches) not yet written.
Detail: wt_newtargets summary.txt 15.282 (16), 89e02e9.
Files: 184464
