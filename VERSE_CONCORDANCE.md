# Verses in the Four Books and Five Classics

The nine `china-*` editions use chapter-local verse numbers. The received chapter,
poem and regnal-year boundaries remain unchanged. A verse aims at roughly 28
English words: normally one or two complete sentences, or a complete parallel
clause when Legge's sentence is unusually long. Short sayings and chronicle
entries retain their published pairs. Poetic repetitions and long lists can
justify a shorter or longer verse.

`sources/verse-concordance.json.gz` in each edition is the authoritative boundary
table. Every entry identifies a published bilingual passage, hashes both texts,
and partitions them with paired character offsets. Import rejects changed text,
missing passages, repeated or reversed offsets, empty sides and unconsumed tails.
It checks the complete character streams independently in both languages.
`corpus.json.gz` retains the source labels, URLs and exact spans separately from
the displayed verse numbers. The same corpus supplies Markdown, TeX and EPUB.

`bin/classic_verses.py` replays the concordances without a network connection or
alignment model. `make import`, `make normalize`, `make pdf`, `make ebook` and
publication targets never prepare new alignments. The I Ching first anchors its
hexagram layers, received appendix subchapters and eight separate Shuogua trigram
lists. It cannot slide English from one trigram or subchapter into another.

Deliberate preparation is available with:

```sh
HF_HUB_OFFLINE=1 TRANSFORMERS_OFFLINE=1 python3 bin/classic_verses.py --prepare mencius
```

This uses the existing locally cached, revision-pinned multilingual MiniLM model
from `bin/alignment.py`, punctuation and recurring lexical associations stored in
`bin/tools/classic-lexicon.json.gz`. The associations were extracted from the captured
bilingual classics and their draft subdivisions, keeping only recurring, strong
associations. They guide boundaries; they never supply translated words.
Preparation compares actual candidate spans and their sentence coverage with a
monotonic many-to-many alignment inside each published pair. It does not assume
equal sentence counts. Reviewed entries are preserved, and changed source text
requires their explicit reconciliation. Builds read only the saved offsets.

`review` in the concordance records explicit editorial corrections. Other new
subdivisions remain draft matches with diagnostic scores and exact excerpts in
`alignment-review.csv.gz`. Scores are not measured accuracy, and successful
artifact checks do not replace a complete textual proofread.

## Source corrections found during subdivision

The original captures remain unchanged. Corrections are separately recorded:

* Great Learning III: the reader's English joins two blocks in the older Legge
  order, whereas its Chinese follows Zhu Xi. The two intact English blocks are
  rotated to follow the Chinese; `capture_english_order` retains the capture
  offsets and no words are discarded.
* Great Learning X.2: the reader omits the end of the behind/before clause and
  the beginning of the right/left clause. `translation-corrections.json.gz`
  restores the words from the captured excerpt of [Legge's 1869 edition](https://oll-resources.s3.us-east-2.amazonaws.com/oll3/store/titles/2270/Legge_1430-01.html).
* Book of Documents, Canon of Yao: 16 scan-page fragments are recollated into
  13 complete Chinese/English paragraph pairs using the retained
  `shu-king-legge.html.gz` capture. The Chinese character stream is conserved;
  the defective first-chapter OCR English is replaced with that captured Legge
  translation. The scan transcription remains archived and the substitution
  is recorded in `source_apparatus`.
* I Ching, Xici I.VI: the Gutenberg capture omits the final Chinese sentence,
  corresponding to Legge paragraph 35. It is restored from the captured
  [Zhouyi Zhengyi excerpt](https://zh.wikisource.org/wiki/周易正義/07.05), also
  corroborated by the retained `zhouyi.projection.json.gz` witness.
* I Ching, Orderly Sequence: the importer previously skipped the first half
  because its numbered ranges contain hyphens. Both received halves are now
  imported and anchored separately.
* I Ching, Tuan XLII: a footnote continuation and Legge's metrical paraphrase
  lose their heading in the capture. They are retained in `source_apparatus`,
  outside the paired translation.

The Rites concordance also records two places where the retained English does
not separately render all of its paired Chinese: Qu Li I, paragraph 3
(`憎而知其善`), and Sang Da Ji, paragraph 50 (the final two clauses). The Chinese
remains in full, and the omissions remain explicit in `source_apparatus` and
review notes. No replacement English is invented.

The existing [Ruism reader](https://ruism.org/library/mencius),
[Chinese Notes](https://github.com/alexamies/chinesenotes.com), and bilingual
Poetry capture provide the published anchors. Additional repository and reader
searches did not yield a consistently finer parallel edition of all nine works;
the saved concordances therefore make the subdivisions explicit and reviewable.

## Verification

The regression tests check received coverage, every individual source pair's
conservation, consecutive verse numbers, representative corrected matches,
English length distributions, source-correction evidence and rejection of
damaged concordances. Each edition's `make suite` runs both reading PDFs, both
EPUBs with EPUBCheck, and KDP/Lulu paperback and hardcover packages. Its
`build-report.json.gz` records the edition identity and each stage's result.
Rites also permits PDF breaks between the geometric signs in Tou Hu’s drum
notation; its source sign sequence is unchanged.
