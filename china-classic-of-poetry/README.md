<!-- logos:status:start -->
# Classic of Poetry

- 🟢 Edition directories, shared PDF/EPUB/print tools, front cover and publication wraps configured.
- 🟢 Requested repository: [gujilab/chinese-classical-corpus](https://github.com/gujilab/chinese-classical-corpus) in `src/chinese-classical-corpus`. Commit `09a6873e46760f20027e20bf48814f5c5cc05d66`.
- 🟢 Structure: 305 extant poems; stanza pairs; six title-only lost odes are not invented.
- 🟢 Text: 1,853 editorial passages, 1,853 paired passages, 305 chapters/sections.
- 🟢 Import: Complete received edition: 1,125 published bilingual passages in 305 sections. Short chapter-local verses follow the frozen bilingual concordance; source labels and exact character spans are retained. No translation is generated and imports require no model or network.
- 🟢 TeX: `\Verse` blocks; 1 deterministic print volume(s), split only between chapters; see `volumes.json.gz`.
- ⚪ Reading PDFs: 0/2 validated build targets.
- ⚪ EPUBs (EPUBCheck): 0/2 validated build targets.
- ⚪ KDP monochrome paperback and color hardcover: 0/2 validated build targets.
- ⚪ Lulu monochrome paperback and color hardcover: 0/2 validated build targets.
- ⚪ Earlier artifacts belong to the previous text/layout. Current sources have not been rebuilt; run an explicit artifact target when a build is wanted.
- 🟢 Passage review: mean 26.7 English words; original source references retained separately from automatic chapter-local verse numbers.
- 🟢 Shared We-style verse columns: English left, original right; black text with red commentary. Monochrome uses slanted English and upright black commentary.
- 🟢 The final TeX argument is editable commentary; normalization preserves it and EPUB reads it. Empty slots contain two newlines.
- ⚪ Editorial review: 1,228 draft passage boundaries. Similarity scores are diagnostics, not measured accuracy. See `alignment-review.csv.gz`.
- ⚪ Final visual proof, translation/boundary corrections, and comparison with the publisher’s current cover template remain editorial release work. Local build validation does not upload anything.

English: [James Legge](https://xinxingren.gen.nz/classics/詩經_Book_of_Odes.html).

From this directory: `make suite` builds the package; `make pdf`, `make ebook`, `make kdp`, `make lulu`, `make kdp-hardcover`, and `make lulu-hardcover` build individual formats. Reading PDF/EPUB accept `-bw`; paperbacks always use monochrome and hardcovers always use color. Legacy print `-bw` aliases follow the binding. `make` alone shows help. See [the shared guide](../README.md).
<!-- logos:status:end -->

- 🟢 All 305 extant poems and 1,125 paired stanza groups: [Xinxingren’s bilingual Legge transcription](https://xinxingren.gen.nz/classics/詩經_Book_of_Odes.html). The six hierarchy divisions are the State Airs, Minor Odes, Major Odes, Zhou Hymns, Lu Hymns and Shang Hymns. Three-digit chapter filenames retain global Mao poem numbers, e.g. `01-lessons-from-states/001.md`.
- 🟢 The complete HTML is frozen in `sources/reader-odes.html.gz`; lxml recovers its malformed legacy table tags. Vocabulary, supplied English poem titles and publication credits are excluded from the verse text. Three title-only lost-ode rows are retained in `source_apparatus`; none receives invented poetry or English. One invisible U+200B word-break mark is removed with a recorded capture-cleanup note.
- 🟢 Alternate Chinese witness: `src/chinese-classical-corpus/output/wujing/shijing.json`, frozen as `sources/original-witness.json.gz`.
- ⚪ The bilingual transcription derives from the University of Virginia Chinese Text Initiative, with later Xinxingren corrections. Its names use pinyin; its colophon records substituted Chinese characters in the older electronic witness and source usage terms. Those notices remain in the raw capture. Compare rare-character variants and English typography against the printed Legge edition before release; no unrestricted electronic-edition license is asserted here.

- 🟢 Source imports, compressed-input integrity, structural coverage and font coverage checked locally.
- 🟢 Reading PDFs, EPUBCheck-validated EPUBs, and KDP/Lulu paperback and hardcover packages passed the local `make suite` checks. Full textual proofreading and publisher-template comparison remain editorial release work.

Verse boundaries, source corrections, offline imports and verification are documented in the [verse concordance guide](../VERSE_CONCORDANCE.md).
