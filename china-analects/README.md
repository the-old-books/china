<!-- logos:status:start -->
# The Analects

- 🟢 Edition directories, shared PDF/EPUB/print tools, front cover and publication wraps configured.
- 🟢 Requested repository: [gujilab/chinese-classical-corpus](https://github.com/gujilab/chinese-classical-corpus) in `src/chinese-classical-corpus`. Commit `09a6873e46760f20027e20bf48814f5c5cc05d66`.
- 🟢 Structure: 20 books; numbered sayings in the received Zhu Xi/Legge arrangement.
- 🟢 Text: 1,036 editorial passages, 1,036 paired passages, 20 chapters/sections.
- 🟢 Import: Complete received edition: 499 published bilingual passages in 20 sections. Short chapter-local verses follow the frozen bilingual concordance; source labels and exact character spans are retained. No translation is generated and imports require no model or network.
- 🟢 TeX: `\Verse` blocks; 1 deterministic print volume(s), split only between chapters; see `volumes.json.gz`.
- ⚪ Reading PDFs: 0/2 validated build targets.
- ⚪ EPUBs (EPUBCheck): 0/2 validated build targets.
- ⚪ KDP monochrome paperback and color hardcover: 0/2 validated build targets.
- ⚪ Lulu monochrome paperback and color hardcover: 0/2 validated build targets.
- ⚪ Earlier artifacts belong to the previous text/layout. Current sources have not been rebuilt; run an explicit artifact target when a build is wanted.
- 🟢 Passage review: mean 26.59 English words; original source references retained separately from automatic chapter-local verse numbers.
- 🟢 Shared We-style verse columns: English left, original right; black text with red commentary. Monochrome uses slanted English and upright black commentary.
- 🟢 The final TeX argument is editable commentary; normalization preserves it and EPUB reads it. Empty slots contain two newlines.
- ⚪ Editorial review: 774 draft passage boundaries. Similarity scores are diagnostics, not measured accuracy. See `alignment-review.csv.gz`.
- ⚪ Final visual proof, translation/boundary corrections, and comparison with the publisher’s current cover template remain editorial release work. Local build validation does not upload anything.

English: [James Legge](https://ruism.org/library/analects).

From this directory: `make suite` builds the package; `make pdf`, `make ebook`, `make kdp`, `make lulu`, `make kdp-hardcover`, and `make lulu-hardcover` build individual formats. Reading PDF/EPUB accept `-bw`; paperbacks always use monochrome and hardcovers always use color. Legacy print `-bw` aliases follow the binding. `make` alone shows help. See [the shared guide](../README.md).
<!-- logos:status:end -->

- 🟢 Original and James Legge English: [Ruism reader](https://ruism.org/library/analects), 20 books and 499 numbered sayings in this source’s received Legge arrangement. `ot/01-analects/01.md` through `20.md` and matching NT/TeX preserve those book boundaries.
- 🟢 Alternate Chinese witness: `src/chinese-classical-corpus/output/sishu/lunyu.json`, frozen as `sources/original-witness.json.gz`. The edition imports the reader’s explicit original/English pairs rather than matching this alternate witness by row count.
- ⚪ Verse divisions differ among Analects editions. Original labels such as `1.1` remain in `source_references` and TeX comments; automatic display numbers reset per book. Zhu Xi’s reader commentary is excluded and our editable commentary stays empty.

- 🟢 Source imports, compressed-input integrity, structural coverage and font coverage checked locally.
- 🟢 Reading PDFs, EPUBCheck-validated EPUBs, and KDP/Lulu paperback and hardcover packages passed the local `make suite` checks. Full textual proofreading and publisher-template comparison remain editorial release work.

Verse boundaries, source corrections, offline imports and verification are documented in the [verse concordance guide](../VERSE_CONCORDANCE.md).
