# The Douay Old Testament (1609–1610) — TEI XML Edition

An open TEI P5 XML edition of the **1609–1610 Douay Old Testament** (*The Holie Bible Faithfvlly Translated into English, Ovt of the Avthentical Latin…*, Douai: Laurence Kellam, 1609 and 1610; STC 2207, ESTC S101944, Herbert 300). It was translated by Gregory Martin and the scholars of the English College of Douai, annotated and edited by Thomas Worthington, and printed in two tomes.

This edition starts from the [EEBO-TCP](https://textcreationpartnership.org/) Phase I transcription (`A11777`). It restores what the original keying left out or misread by checking the text against facsimiles of the print, tome by tome, in the same way as the [New Testament edition](https://github.com/janvier-s/original-douay-rheims-nt). The aim is a faithful diplomatic transcription that keeps the 1609–1610 spelling, long s (`ſ`), `vv`, macrons, marginal notes, annotations and the print's own misprints.

**Status:** Tome 1 (1609, Genesis to Job) has every gap restored except 6 that are explained; Tome 2 (1610) is still the EEBO-TCP text.

## Contents

| File | Description |
| :--- | :--- |
| [`A11777.xml`](A11777.xml) | The edition (TEI P5, both tomes). |
| [`RULES.md`](RULES.md) | Editorial and transcription conventions. Read before editing. |

## The two tomes

| Tome | Contents | Scans / Wikisource | Progress |
| :--- | :--- | :--- | :--- |
| **1 (1609)** | Preliminaries, Genesis to Job (pp. 1–1115), closing address to the reader | [1609 Doway Old Testament](https://en.wikisource.org/wiki/Index:1609_Doway_Old_Testament.pdf) | Every gap restored or explained (6 left on purpose). All 1,135 Wikisource pages live. |
| **2 (1610)** | Psalms to 2 Machabees (pp. 3–1004), apocryphal appendix (Prayer of Manasses, 3 and 4 Esdras), censura, tables, errata | [1610 Douai Old Testament](https://en.wikisource.org/wiki/Index:1610_Douai_Old_Testament.pdf) | Not started. |

## What's Improved Over the Original EEBO-TCP Release

The EEBO-TCP file has **4,180 `<gap>` placeholders** (illegible words, letters, citations and whole margin notes) and hundreds of typist errors. Tome 1 is checked against the 1609 print and the gaps are filled from it:

| Metric | Original EEBO-TCP | This Edition |
| :--- | ---: | ---: |
| `<gap>` placeholders, whole file | 4,180 | **1,900** |
| `<gap>` placeholders, Tome 1 | 2,286 | **6** *(all explained)* |

The 6 gap elements left in Tome 1 are explained: 2 mark EEBO's microfilm duplicate of pp. 920–921; 1 is a digit overprinted in the copy (p. 990); in Job, p. 1061 has a margin note with nothing printed beside it, and p. 1063 has two blotted marks (“y:ô”, “Moral. c. 2. & rep?”).

### Highlights
- **Tome 1 complete**: every illegible word, citation and margin note in pp. 1–1115 has been read from the 1609 print, with Transkribus and Apple Vision OCR as voters and scan crops as the deciding evidence.
- **Typist errors fixed**: hundreds of EEBO-TCP misreads, dropped words, missing verse daggers (`†`) and chapter numbering slips are corrected to the print, without modernising genuine 1609 spellings. Misprints the print really has (*couſulted*, *Danid*, *Alrar* …) are kept.
- **Greek kept as text**: the Greek words in the margin notes are filled in.

## Encoding at a Glance

- **Standard:** TEI P5, strict Unicode NFC, well-formed XML.
- **1609 typography:** Preserves long s (`ſ`), `vv`, `u`/`v` and `i`/`j` as printed, ligatures (`æ`, `œ`), macron suspensions (`<g ref="char:cmbAbbrStroke">̄</g>`, never precomposed) and line-end hyphens (`<g ref="char:EOLhyphen"/>`).
- **Structure:** marginalia use `<note place="margin">`, drop initials use `<seg rend="decorInit">`, page breaks use `<pb n="…" facs="tcp:2087:…"/>` with the print's page numbers.

## Sources

1. Facsimiles of the 1609 first edition ([Commons scan](https://commons.wikimedia.org/wiki/File:1609_Doway_Old_Testament.pdf); EEBO image set 2087, Huntington Library copy).
2. [English Wikisource transcription](https://en.wikisource.org/wiki/Index:1609_Doway_Old_Testament.pdf) of Tome 1 (all 1,135 pages live and kept in sync with this repository).

## Related projects

- [original-douay-rheims-nt](https://github.com/janvier-s/original-douay-rheims-nt): the 1582 Rhemes New Testament (`A16049.xml`).
- [douayrheimsbible](https://github.com/janvier-s/douayrheimsbible): the public web app and data pipeline.

## Validation

```bash
python3 -c "import xml.etree.ElementTree as ET; ET.parse('A11777.xml'); print('Valid XML')"
```

## License

The EEBO-TCP Phase I text is released under [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/). All corrections and enhancements in this repository are likewise dedicated to the public domain under CC0 1.0.
