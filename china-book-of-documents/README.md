<!-- logos:status:start -->
# Book of Documents

- 🟢 Edition directories, shared PDF/EPUB/print tools, front cover and publication wraps configured.
- 🟢 Requested repository: [gujilab/chinese-classical-corpus](https://github.com/gujilab/chinese-classical-corpus) in `src/chinese-classical-corpus`. Commit `09a6873e46760f20027e20bf48814f5c5cc05d66`.
- 🟢 Additional source: `src/chinesenotes.com`, commit `db32d2a92d4550906d342ff24f61fc300f143367`.
- 🟢 Structure: received documents including the disputed Old Text chapters; source chapter divisions retained.
- 🟢 Text: 1,445 editorial passages, 1,445 paired passages, 58 chapters/sections.
- 🟢 Import: Complete received edition: 368 published bilingual passages in 58 sections. Short chapter-local verses follow the frozen bilingual concordance; source labels and exact character spans are retained. No translation is generated and imports require no model or network.
- 🟢 TeX: `\Verse` blocks; 1 deterministic print volume(s), split only between chapters; see `volumes.json.gz`.
- ⚪ Reading PDFs: 0/2 validated build targets.
- ⚪ EPUBs (EPUBCheck): 0/2 validated build targets.
- ⚪ KDP monochrome paperback and color hardcover: 0/2 validated build targets.
- ⚪ Lulu monochrome paperback and color hardcover: 0/2 validated build targets.
- ⚪ Earlier artifacts belong to the previous text/layout. Current sources have not been rebuilt; run an explicit artifact target when a build is wanted.
- 🟢 Passage review: mean 32.34 English words; original source references retained separately from automatic chapter-local verse numbers.
- 🟢 Shared We-style verse columns: English left, original right; black text with red commentary. Monochrome uses slanted English and upright black commentary.
- 🟢 The final TeX argument is editable commentary; normalization preserves it and EPUB reads it. Empty slots contain two newlines.
- ⚪ Editorial review: 1,372 draft passage boundaries. Similarity scores are diagnostics, not measured accuracy. See `alignment-review.csv.gz`.
- ⚪ Final visual proof, translation/boundary corrections, and comparison with the publisher’s current cover template remain editorial release work. Local build validation does not upload anything.

English: [James Legge](https://github.com/alexamies/chinesenotes.com/tree/master/corpus/shangshu).

From this directory: `make suite` builds the package; `make pdf`, `make ebook`, `make kdp`, `make lulu`, `make kdp-hardcover`, and `make lulu-hardcover` build individual formats. Reading PDF/EPUB accept `-bw`; paperbacks always use monochrome and hardcovers always use color. Legacy print `-bw` aliases follow the binding. `make` alone shows help. See [the shared guide](../README.md).
<!-- logos:status:end -->

- 🟢 All 58 received chapters, including disputed Old Text chapters: [Chinese Notes parallel text](https://github.com/alexamies/chinesenotes.com/tree/master/corpus/shangshu), with James Legge English. The four hierarchy divisions are Yu (5 chapters), Xia (4), Shang (17), and Zhou (32). Chapter numbers restart within each division.
- 🟢 Both repositories are cloned: the gujilab Chinese witness in `src/chinese-classical-corpus`, and the bilingual text in `src/chinesenotes.com`. The gujilab witness has 57 sections and is supplemental; it does not replace the complete bilingual capture.
- 🟢 Chinese Notes also includes `shangshu002.txt` (Dan Zhu) and `shangshu008.txt` (Yu Shi), outside the received 58 chapters. They remain captured and listed in the apparatus. Traditional unpaired prefaces about lost documents are also preserved outside the paired body. The disputed transmitted Old Text chapters are included.
- 🟢 The missing final English paragraph of Zhou Guan is restored from [a second captured Legge transcription](https://tianmu.org/good-work-library/confucian/general-texts/the-shu-king-james-legge). `sources/paragraph-supplements.json.gz` records its exact Chinese anchor, English, source capture and reason; import verifies that evidence.
- 🟢 The Canon of Yao is recollated into 13 complete paragraph pairs using the already captured Legge Shu King transcription. Its Chinese character stream is retained; scan-page word breaks and the defective OCR English no longer define verses. The original scan transcription remains captured, and `source_apparatus` records the replacement. Other published paragraph pairs anchor shorter verses with exact spans for further proofreading.

- 🟢 Source imports, compressed-input integrity, structural coverage and font coverage checked locally.
- 🟢 Reading PDFs, EPUBCheck-validated EPUBs, and KDP/Lulu paperback and hardcover packages passed the local `make suite` checks. Full textual proofreading and publisher-template comparison remain editorial release work.

Verse boundaries, source corrections, offline imports and verification are documented in the [verse concordance guide](../VERSE_CONCORDANCE.md).
