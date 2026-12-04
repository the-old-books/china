<!-- logos:status:start -->
# Book of Rites

- 🟢 Edition directories, shared PDF/EPUB/print tools, front cover and publication wraps configured.
- 🟢 Requested repository: [gujilab/chinese-classical-corpus](https://github.com/gujilab/chinese-classical-corpus) in `src/chinese-classical-corpus`. Commit `09a6873e46760f20027e20bf48814f5c5cc05d66`.
- 🟢 Additional source: `src/chinesenotes.com`, commit `db32d2a92d4550906d342ff24f61fc300f143367`.
- 🟢 Structure: 49 received chapters, including Great Learning and Doctrine of the Mean in their Liji setting.
- 🟢 Text: 6,078 editorial passages, 6,078 paired passages, 49 chapters/sections.
- 🟢 Import: Complete received edition: 1,884 published bilingual passages in 49 sections. Short chapter-local verses follow the frozen bilingual concordance; source labels and exact character spans are retained. No translation is generated and imports require no model or network.
- 🟢 TeX: `\Verse` blocks; 3 deterministic print volume(s), split only between chapters; see `volumes.json.gz`.
- ⚪ Reading PDFs: 0/2 validated build targets.
- ⚪ EPUBs (EPUBCheck): 0/2 validated build targets.
- ⚪ KDP monochrome paperback and color hardcover: 0/2 validated build targets.
- ⚪ Lulu monochrome paperback and color hardcover: 0/2 validated build targets.
- ⚪ Earlier artifacts belong to the previous text/layout. Current sources have not been rebuilt; run an explicit artifact target when a build is wanted.
- 🟢 Passage review: mean 32.09 English words; original source references retained separately from automatic chapter-local verse numbers.
- 🟢 Shared We-style verse columns: English left, original right; black text with red commentary. Monochrome uses slanted English and upright black commentary.
- 🟢 The final TeX argument is editable commentary; normalization preserves it and EPUB reads it. Empty slots contain two newlines.
- ⚪ Editorial review: 5,597 draft passage boundaries. Similarity scores are diagnostics, not measured accuracy. See `alignment-review.csv.gz`.
- ⚪ Final visual proof, translation/boundary corrections, and comparison with the publisher’s current cover template remain editorial release work. Local build validation does not upload anything.

English: [James Legge](https://github.com/alexamies/chinesenotes.com/tree/master/corpus/liji).

From this directory: `make suite` builds the package; `make pdf`, `make ebook`, `make kdp`, `make lulu`, `make kdp-hardcover`, and `make lulu-hardcover` build individual formats. Reading PDF/EPUB accept `-bw`; paperbacks always use monochrome and hardcovers always use color. Legacy print `-bw` aliases follow the binding. `make` alone shows help. See [the shared guide](../README.md).
<!-- logos:status:end -->

- 🟢 All 49 received Liji chapters and 1,884 original/Legge paragraph pairs: [Chinese Notes parallel text](https://github.com/alexamies/chinesenotes.com/tree/master/corpus/liji). Chapters 31 and 42 retain Doctrine of the Mean and Great Learning in their Liji setting; the standalone Four Books editions use Zhu Xi’s arrangements separately.
- 🟢 Both `src/chinese-classical-corpus` (alternate Chinese witness) and `src/chinesenotes.com` (bilingual source) are registered with commits and sparse patterns. Raw paragraphs and chapter titles are frozen under `sources/`.
- 🟢 The bundled `LogosRitesSerif-Regular.ttf` preserves 𤺺 (U+24EBA) and 𪏆 (U+2A3C6), absent from the bundled Noto face. It is a renamed BabelStone Han subset with the original Arphic license and source/output hashes in `sources/font-provenance.json.gz`. Reproduce with `python3 ../tools/prepare_rites_font.py /path/to/BabelStoneHan.ttf`.
- 🟢 Print volumes divide only between received chapters. Shorter verses retain every published paragraph reference; actual page counts and platform limits are checked by the publication targets.

- 🟢 Source imports, compressed-input integrity, structural coverage and font coverage checked locally.
- 🟢 Reading PDFs, EPUBCheck-validated EPUBs, and KDP/Lulu paperback and hardcover packages passed the local `make suite` checks in all three volumes. Full textual proofreading and publisher-template comparison remain editorial release work.

Verse boundaries, source corrections, offline imports and verification are documented in the [verse concordance guide](../VERSE_CONCORDANCE.md).

Tou Hu’s drum notation keeps every circle and square. The book settings permit invisible PDF line breaks between those geometric signs so they fit the verse column; the source corpus and EPUB text retain the original sign sequence. Known translation omissions are recorded separately in the concordance apparatus and review notes.
