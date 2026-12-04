<!-- logos:status:start -->
# I Ching

- 🟢 Edition directories, shared PDF/EPUB/print tools, front cover and publication wraps configured.
- 🟢 Requested repository: [gujilab/chinese-classical-corpus](https://github.com/gujilab/chinese-classical-corpus) in `src/chinese-classical-corpus`. Commit `09a6873e46760f20027e20bf48814f5c5cc05d66`.
- 🟢 Additional source: `src/yigua-legge-1882`, commit `bf871bc375937fa678878e47842d2513a05ebef8`.
- 🟢 Structure: 64 hexagrams plus appendices; judgment, line statements and commentary.
- 🟢 Text: 1,842 editorial passages, 1,842 paired passages, 69 chapters/sections.
- 🟢 Import: All 64 hexagrams and Ten Wings. Judgment and six-line matches are explicit; Tuan, Xiang and Wenyan stay with their hexagrams. The five independent appendix sections retain their Chinese and English subchapter anchors, including both halves of the Orderly Sequence. Legge’s modern editorial apparatus remains in the source capture. Short chapter-local verses follow the frozen bilingual concordance; source labels and exact character spans are retained. No translation is generated and imports require no model or network.
- 🟢 TeX: `\Verse` blocks; 1 deterministic print volume(s), split only between chapters; see `volumes.json.gz`.
- ⚪ Reading PDFs: 0/2 validated build targets.
- ⚪ EPUBs (EPUBCheck): 0/2 validated build targets.
- ⚪ KDP monochrome paperback and color hardcover: 0/2 validated build targets.
- ⚪ Lulu monochrome paperback and color hardcover: 0/2 validated build targets.
- ⚪ Earlier artifacts belong to the previous text/layout. Current sources have not been rebuilt; run an explicit artifact target when a build is wanted.
- 🟢 Passage review: mean 27.52 English words; original source references retained separately from automatic chapter-local verse numbers.
- 🟢 Shared We-style verse columns: English left, original right; black text with red commentary. Monochrome uses slanted English and upright black commentary.
- 🟢 The final TeX argument is editable commentary; normalization preserves it and EPUB reads it. Empty slots contain two newlines.
- ⚪ Editorial review: 1,063 draft passage boundaries. Similarity scores are diagnostics, not measured accuracy. See `alignment-review.csv.gz`.
- ⚪ Final visual proof, translation/boundary corrections, and comparison with the publisher’s current cover template remain editorial release work. Local build validation does not upload anything.

English: [James Legge (1882)](https://tianmu.org/good-work-library/confucian/general-texts/the-i-ching-james-legge).

From this directory: `make suite` builds the package; `make pdf`, `make ebook`, `make kdp`, `make lulu`, `make kdp-hardcover`, and `make lulu-hardcover` build individual formats. Reading PDF/EPUB accept `-bw`; paperbacks always use monochrome and hardcovers always use color. Legacy print `-bw` aliases follow the binding. `make` alone shows help. See [the shared guide](../README.md).
<!-- logos:status:end -->

Verse boundaries, source corrections, offline imports and verification are documented in the [verse concordance guide](../VERSE_CONCORDANCE.md).
