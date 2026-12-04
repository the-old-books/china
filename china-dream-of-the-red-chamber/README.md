<!-- logos:status:start -->
# Dream of the Red Chamber

- 🟢 Edition directories, shared PDF/EPUB/print tools, front cover and publication wraps configured.
- 🟢 Requested repository: [JasonWade001/chtxt](https://github.com/JasonWade001/chtxt) in `src/chtxt`. Commit `6623a458ec1ef0578e0ebe75c543555fbd37c1d3`.
- 🟢 Structure: 120 chapters in the received edition; first 80 have distinct authorship history.
- 🟢 Text: 29,421 editorial passages, 29,421 paired passages, 120 chapters/sections.
- 🟢 Import: All 120 chapters. Joly 1–56: Gutenberg errata removed from the story and explicit, uniquely identifiable errata applied. Bonsall 57–120: physical scan prefixes reattached to the preceding chapter before alignment; raw OCR and exact boundary offsets retained. Chinese separator markup removed. Complete cleaned chapter streams conserved through a new clause-level multilingual concordance. 2919 recorded repairs to recurrent OCR spellings; ambiguous words and names remain for review. Bonsall OCR still requires proofreading; it is not a verified modern transcription.
- 🟢 TeX: `\Verse` blocks; 14 deterministic print volume(s), split only between chapters; see `volumes.json.gz`.
- ⚪ Reading PDFs: 0/2 validated build targets.
- ⚪ EPUBs (EPUBCheck): 0/2 validated build targets.
- ⚪ KDP monochrome paperback and color hardcover: 0/2 validated build targets.
- ⚪ Lulu monochrome paperback and color hardcover: 0/2 validated build targets.
- ⚪ Earlier artifacts belong to the previous text/layout. Current sources have not been rebuilt; run an explicit artifact target when a build is wanted.
- 🟢 Passage review: mean 31.88 English words; original source references retained separately from automatic chapter-local verse numbers.
- 🟢 Shared We-style verse columns: English left, original right; black text with red commentary. Monochrome uses slanted English and upright black commentary.
- 🟢 The final TeX argument is editable commentary; normalization preserves it and EPUB reads it. Empty slots contain two newlines.
- ⚪ Editorial review: 29,421 draft passage boundaries. Similarity scores are diagnostics, not measured accuracy. See `alignment-review.csv.gz`.
- ⚪ OCR and the upstream passage alignment need human proofreading; draft status does not omit the work.
- ⚪ Final visual proof, translation/boundary corrections, and comparison with the publisher’s current cover template remain editorial release work. Local build validation does not upload anything.

English: [H. Bencraft Joly (1–56); Bramwell Seaton Bonsall (57–120; OCR)](https://www.gutenberg.org/ebooks/9603).

From this directory: `make suite` builds the package; `make pdf`, `make ebook`, `make kdp`, `make lulu`, `make kdp-hardcover`, and `make lulu-hardcover` build individual formats. Reading PDF/EPUB accept `-bw`; paperbacks always use monochrome and hardcovers always use color. Legacy print `-bw` aliases follow the binding. `make` alone shows help. See [the shared guide](../README.md).
<!-- logos:status:end -->
