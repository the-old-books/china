<!-- logos:status:start -->
# Mencius

- 🟢 Edition directories, shared PDF/EPUB/print tools, front cover and publication wraps configured.
- 🟢 Requested repository: [gujilab/chinese-classical-corpus](https://github.com/gujilab/chinese-classical-corpus) in `src/chinese-classical-corpus`. Commit `09a6873e46760f20027e20bf48814f5c5cc05d66`.
- 🟢 Structure: 7 books in upper/lower parts; numbered dialogues.
- 🟢 Text: 2,034 editorial passages, 2,034 paired passages, 14 chapters/sections.
- 🟢 Import: Complete received edition: 260 published bilingual passages in 14 sections. Short chapter-local verses follow the frozen bilingual concordance; source labels and exact character spans are retained. No translation is generated and imports require no model or network.
- 🟢 TeX: `\Verse` blocks; 1 deterministic print volume(s), split only between chapters; see `volumes.json.gz`.
- ⚪ Reading PDFs: 0/2 validated build targets.
- ⚪ EPUBs (EPUBCheck): 0/2 validated build targets.
- ⚪ KDP monochrome paperback and color hardcover: 0/2 validated build targets.
- ⚪ Lulu monochrome paperback and color hardcover: 0/2 validated build targets.
- ⚪ Earlier artifacts belong to the previous text/layout. Current sources have not been rebuilt; run an explicit artifact target when a build is wanted.
- 🟢 Passage review: mean 29.15 English words; original source references retained separately from automatic chapter-local verse numbers.
- 🟢 Shared We-style verse columns: English left, original right; black text with red commentary. Monochrome uses slanted English and upright black commentary.
- 🟢 The final TeX argument is editable commentary; normalization preserves it and EPUB reads it. Empty slots contain two newlines.
- ⚪ Editorial review: 1,993 draft passage boundaries. Similarity scores are diagnostics, not measured accuracy. See `alignment-review.csv.gz`.
- ⚪ Final visual proof, translation/boundary corrections, and comparison with the publisher’s current cover template remain editorial release work. Local build validation does not upload anything.

English: [James Legge](https://ruism.org/library/mencius).

From this directory: `make suite` builds the package; `make pdf`, `make ebook`, `make kdp`, `make lulu`, `make kdp-hardcover`, and `make lulu-hardcover` build individual formats. Reading PDF/EPUB accept `-bw`; paperbacks always use monochrome and hardcovers always use color. Legacy print `-bw` aliases follow the binding. `make` alone shows help. See [the shared guide](../README.md).
<!-- logos:status:end -->

- 🟢 Original and James Legge English: [Ruism reader](https://ruism.org/library/mencius), all seven books, both parts of each, and 260 numbered dialogues. `01-book-1/01.md` and `02.md` mean Book 1 upper/lower parts; the other six books follow the same pattern.
- 🟢 Source labels such as `1A.1` are retained. The alternate gujilab Chinese witness remains in `src/chinese-classical-corpus` and `sources/original-witness.json.gz`; no sentence-count or machine-translation matching is used.
- 🟢 Published dialogues remain the alignment anchors. Shorter verses retain their labels and exact Chinese/English offsets in the frozen concordance. Zhu Xi’s explanatory notes are excluded from the paired text.

- 🟢 Source imports, compressed-input integrity, structural coverage and font coverage checked locally.
- 🟢 Reading PDFs, EPUBCheck-validated EPUBs, and KDP/Lulu paperback and hardcover packages passed the local `make suite` checks. Full textual proofreading and publisher-template comparison remain editorial release work.

Verse boundaries, source corrections, offline imports and verification are documented in the [verse concordance guide](../VERSE_CONCORDANCE.md).
