<!-- logos:status:start -->
# The Art of War

- 🟢 Edition directories, shared PDF/EPUB/print tools, front cover and publication wraps configured.
- 🟢 Requested repository: [3D3Q3/chtext](https://github.com/3D3Q3/chtext) in `src/chtext`. Commit `57916383baa33e7c3215073d63ad7fa9ac80624b`.
- 🟢 Structure: 13 chapters; published Giles bilingual paragraphs, with explicit paragraph/list concordance.
- 🟢 Text: 376 editorial passages, 376 paired passages, 13 chapters/sections.
- 🟢 Import: All thirteen chapters: corrected Standard Ebooks Giles English, with endnote links excluded; Chinese from the printed bilingual Giles edition transcribed at Wikisource. Published paragraph/list boundaries are reconciled explicitly, without embeddings or length-based resegmentation. V.14–16 use the retained received Chinese capture because the scan transcription was unavailable. English quotation marks and apostrophes use plain punctuation.
- 🟢 TeX: `\Verse` blocks; 1 deterministic print volume(s), split only between chapters; see `volumes.json.gz`.
- ⚪ Reading PDFs: 0/2 validated build targets.
- ⚪ EPUBs (EPUBCheck): 0/2 validated build targets.
- ⚪ KDP monochrome paperback and color hardcover: 0/2 validated build targets.
- ⚪ Lulu monochrome paperback and color hardcover: 0/2 validated build targets.
- ⚪ Earlier artifacts belong to the previous text/layout. Current sources have not been rebuilt; run an explicit artifact target when a build is wanted.
- 🟢 Shared We-style verse columns: English left, original right; black text with red commentary. Monochrome uses slanted English and upright black commentary.
- 🟢 The final TeX argument is editable commentary; normalization preserves it and EPUB reads it. Empty slots contain two newlines.
- ⚪ Final visual proof, translation/boundary corrections, and comparison with the publisher’s current cover template remain editorial release work. Local build validation does not upload anything.

English: [Lionel Giles](https://standardebooks.org/ebooks/sun-tzu/the-art-of-war/lionel-giles).

From this directory: `make suite` builds the package; `make pdf`, `make ebook`, `make kdp`, `make lulu`, `make kdp-hardcover`, and `make lulu-hardcover` build individual formats. Reading PDF/EPUB accept `-bw`; paperbacks always use monochrome and hardcovers always use color. Legacy print `-bw` aliases follow the binding. `make` alone shows help. See [the shared guide](../README.md).
<!-- logos:status:end -->

## Text and passage correspondence

The replacement is the [corrected Standard Ebooks edition of Lionel Giles](https://standardebooks.org/ebooks/sun-tzu/the-art-of-war/lionel-giles), with [its complete XHTML source](https://github.com/standardebooks/sun-tzu_the-art-of-war_lionel-giles). It keeps the same translator while replacing the damaged import. Notes are separate in this edition: the importer excludes note links before extracting the translation, rather than trying to remove nested commentary with a bracket expression. Apostrophes and quotation marks use plain punctuation. English wording otherwise follows the captured edition. The upstream contributors dedicate their changes to [CC0](https://github.com/standardebooks/sun-tzu_the-art-of-war_lionel-giles/blob/master/LICENSE.md).

Chinese now follows the numbered Chinese paragraphs of [Giles's printed bilingual edition, transcribed at Wikisource](https://en.wikisource.org/wiki/The_Art_of_War_(Sun)). Its unpunctuated text and variant characters are retained. Chapter V was recovered from individual scan-page transcriptions; V.14–16 retain the received-text readings from the earlier Gutenberg Chinese capture because those scan transcriptions were unavailable. This qualification is recorded in the corpus and provenance. This is a received-text edition, not a transcription of the Yinqueshan slips.

There are 376 pairs across all thirteen chapters. `source_references` records the Chinese paragraph spans and English block spans. Differences in printed paragraph breaks and list markup are reconciled explicitly; lists stay with the Chinese that they translate. These boundaries survive `make import` and `make normalize` without an embedding model or subdivision by word count. The visible verse counter remains chapter-local, so it is not a claim of ancient verse numbering. Raw captures, including unused apparatus, remain under `sources/standardebooks/` and `sources/wikisource/`; [provenance.json.gz](sources/provenance.json.gz) records their URLs and hashes. The old captures remain available for comparison.

## Script and font

The historical-font request remains only partly fulfilled. A font cannot by itself reconstruct a lost manuscript's spelling, regional character choices, or handwriting. Two closer research resources are [Academia Sinica's Chu bamboo-and-silk character collection](https://xiaoxue.iis.sinica.edu.tw/CCDB/Example/ChuwenziExample) and [Tsinghua's Chujian/CHUBS dataset](https://github.com/thunlp/Chujian). The former records attested glyph variants with manuscript references; the latter supplies annotated character images. Neither was verified here as a complete font package with redistribution and print/EPUB embedding rights. [CoQuBeLi](https://github.com/MY1L/CoQuBeLi) is a developing clerical-font project modeled on the much later Cao Quan inscription. [Founder GuLi](https://www.foundertype.com/index.php/FontInfo/index/id/129) offers a commercial old-clerical style and requires a publication license. Standardized Qin small seal was not substituted for a regional manuscript script.

The bundled `LogosSunziBrush-Regular.ttf` is an explicitly modern brush-style fallback: AR PL UKai TW with nine missing characters supplied by [BabelStone Han](https://www.babelstone.co.uk/Fonts/Han.html). It is regular script, not Wu, Chu, or Yinqueshan handwriting. It improves the brush appearance and preserves every source character without silent missing-glyph boxes. Both parent fonts use the original Arphic Public License; the derivative has its own name, retained credits, and an embedded modification notice. The license is also included in EPUBs. [Font provenance](sources/font-provenance.json.gz) records the exact parent hashes and rare-character additions.

Chinese is 45% larger: 15.95 pt with 21.75 pt leading in print, and `1.45em` in EPUB. The font and scale are edition settings in `catalog.json.gz`, carried into `book.tex` and the EPUB stylesheet. Reading PDFs, KDP/Lulu interiors under `pub/`, and both EPUB styles use these settings on their next explicit rebuild. Existing PDF/EPUB files have not been rebuilt or replaced.
