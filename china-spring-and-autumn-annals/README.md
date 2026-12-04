<!-- logos:status:start -->
# Spring and Autumn Annals

- 🟢 Edition directories, shared PDF/EPUB/print tools, front cover and publication wraps configured.
- 🟢 Requested repository: [gujilab/chinese-classical-corpus](https://github.com/gujilab/chinese-classical-corpus) in `src/chinese-classical-corpus`. Commit `09a6873e46760f20027e20bf48814f5c5cc05d66`.
- 🟢 Structure: 12 dukes; regnal years and numbered chronicle entries; excludes the Zuo commentary.
- 🟢 Text: 1,897 editorial passages, 1,897 paired passages, 245 chapters/sections.
- 🟢 Import: Complete received edition: 1,877 published bilingual passages in 245 sections. Short chapter-local verses follow the frozen bilingual concordance; source labels and exact character spans are retained. No translation is generated and imports require no model or network.
- 🟢 TeX: `\Verse` blocks; 1 deterministic print volume(s), split only between chapters; see `volumes.json.gz`.
- ⚪ Reading PDFs: 0/2 validated build targets.
- ⚪ EPUBs (EPUBCheck): 0/2 validated build targets.
- ⚪ KDP monochrome paperback and color hardcover: 0/2 validated build targets.
- ⚪ Lulu monochrome paperback and color hardcover: 0/2 validated build targets.
- ⚪ Earlier artifacts belong to the previous text/layout. Current sources have not been rebuilt; run an explicit artifact target when a build is wanted.
- 🟢 Passage review: mean 15.44 English words; original source references retained separately from automatic chapter-local verse numbers.
- 🟢 Shared We-style verse columns: English left, original right; black text with red commentary. Monochrome uses slanted English and upright black commentary.
- 🟢 The final TeX argument is editable commentary; normalization preserves it and EPUB reads it. Empty slots contain two newlines.
- ⚪ Editorial review: 30 draft passage boundaries. Similarity scores are diagnostics, not measured accuracy. See `alignment-review.csv.gz`.
- ⚪ Final visual proof, translation/boundary corrections, and comparison with the publisher’s current cover template remain editorial release work. Local build validation does not upload anything.

English: [James Legge](https://ruism.org/library/spring-and-autumn-annals).

From this directory: `make suite` builds the package; `make pdf`, `make ebook`, `make kdp`, `make lulu`, `make kdp-hardcover`, and `make lulu-hardcover` build individual formats. Reading PDF/EPUB accept `-bw`; paperbacks always use monochrome and hardcovers always use color. Legacy print `-bw` aliases follow the binding. `make` alone shows help. See [the shared guide](../README.md).
<!-- logos:status:end -->

- 🟢 Original and James Legge English: [Ruism reader](https://ruism.org/library/spring-and-autumn-annals), preserving the chronicle’s explicit duke/year/entry labels. This edition imports the Annals themselves; it does not substitute the much longer Zuo commentary.
- 🟢 Main text: 1,851 entries across 12 dukes and 242 regnal-year sections, ending at Duke Ai 14.1: “西狩獲麟”, the capture of the lin. Source continuation: 26 further entries through Ai 16.3 (Confucius’s death), separately indexed in `13-zuo-school-continuation/14.md`–`16.md`. All 1,877 captured pairs survive; the continuation is not silently attributed to the traditional ending.
- 🟢 The gujilab `src/chinese-classical-corpus/output/wujing/zuozhuan.json` is retained as a supplemental witness. It includes Zuo commentary and is not the bilingual book’s original-text input.
- ⚪ Names and spellings follow Legge as transcribed by Ruism. The reader’s collation notes remain in its pages; original labels such as `12.14.1` remain in corpus references and TeX comments. Print display numbering stays chapter-local.

- 🟢 Source imports, compressed-input integrity, structural coverage and font coverage checked locally.
- 🟢 Reading PDFs, EPUBCheck-validated EPUBs, and KDP/Lulu paperback and hardcover packages passed the local `make suite` checks. Full textual proofreading and publisher-template comparison remain editorial release work.

Verse boundaries, source corrections, offline imports and verification are documented in the [verse concordance guide](../VERSE_CONCORDANCE.md).
