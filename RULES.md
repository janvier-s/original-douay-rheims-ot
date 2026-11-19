# 1609–1610 Douay Old Testament — Editorial Rules & Transcription Conventions

This document records the authoritative editorial rules, typesetting conventions, and technical requirements established for transcribing, proofreading, and publishing the **1609–1610 Douay Old Testament** (*The Holie Bible Faithfvlly Translated into English*, Douai: Laurence Kellam, 1609 [Tome 1] and 1610 [Tome 2]) on English Wikisource:
- [Index:1609_Doway_Old_Testament.pdf](https://en.wikisource.org/wiki/Index:1609_Doway_Old_Testament.pdf) (Volume 1: Genesis to Job)
- [Index:1610_Douai_Old_Testament.pdf](https://en.wikisource.org/wiki/Index:1610_Douai_Old_Testament.pdf) (Volume 2: Psalms to 2 Machabees & Apocrypha)

and maintaining the canonical EEBO-TCP TEI XML corpus (`A11777.xml` in [original-douay-rheims-ot](https://github.com/janvier-s/original-douay-rheims-ot)).

---

## 1. Bibliographic & Historical Foundation

| Field | Detail |
| :--- | :--- |
| **Short Title (Tome 1)** | *The Holie Bible Faithfvlly Translated into English, Ovt of the Avthentical Latin* (1609) |
| **Short Title (Tome 2)** | *The Second Tome of the Holie Bible Faithfvlly Translated into English, Ovt of the Avthentical Latin* (1610) |
| **Primary Translator** | Gregory Martin (d. 1582), assisted by William Allen, Richard Bristow, and Thomas Worthington |
| **Annotator & Editor** | Thomas Worthington (President of the English College of Douai; prepared the arguments, annotations, tables, and historical recapitulations) |
| **Printer & Publisher** | Laurence Kellam, at the sign of the Holy Lamb, Douai |
| **Dates of Publication** | Tome 1: 1609; Tome 2: 1610 |
| **Catalog Identifiers** | STC 2207 · ESTC S101944 · Herbert 300 |
| **EEBO-TCP Source** | Phase 1, No. `A11777` (transcribed from EEBO microfilm image set 2087, Henry E. Huntington Library copy) |

---

## 2. Orthography & Typesetting Rules

### 2.1 Long-s (`ſ`)
- **TEI XML (`A11777.xml`)**: Always encode literal Unicode long-s `ſ` (`U+017F`). Never replace with modern `s` in XML.
- **Wikisource (`Page:` namespace)**: Encode as `{{ls}}` per Wikisource orthography guidelines.
- **Wikisource (Mainspace transclusion)**: Displays as modern `s`.

### 2.2 U / V and W / VV Distinctions
- Keep historical distinctions exactly as printed: initial `v` (`vpon`, `vnto`), medial `u` (`haue`, `loue`), capital `V` (`Vnto`), and `vv` vs `w` (`vvith` or `with` depending on printer sort).

### 2.3 Macrons / Tittles
- Maintain print macrons denoting nasal abbreviations (`cōmaunded`, `vpō`, `Ieruſalē`, `frō`) using standard combining macron (`U+0304`).

### 2.4 Editorial & Liturgical Marks
Keep print markers inline:
- `†` (`U+2020` dagger): Marks the beginning of a biblical verse.
- `*` (asterisk): Indicates a cross-reference or inner marginal citation.
- `∷` (`U+2237` proportion / four dots) or `⸬`: Indicates an outer marginal gloss or lectionary notice.
- `‖` (`U+2016` double vertical line): Flags an annotation catchword expanded in the end-of-chapter annotations.
- `⊣` (`<g ref="char:halfcross">⊢</g>`): Marks the end of an assigned liturgical reading.

---

## 3. Margin Notes (`{{MarginNote}}`)
- **Inner Margin**: Scripture citations, Hebrew root translations, and concordances.
- **Outer Margin**: Liturgical feast readings, textual glosses, Church Father cross-references, and summary arguments.

---

## 4. Hyphen Splits Across Page Boundaries (`{{hws}}` / `{{hwe}}`)
When a word breaks across pages:
- Page $N$ footer: `{{hws|prefix|fullword|title=cleantext}}`
- Page $N+1$ header: `{{hwe|suffix|fullword}}`
- **Mandatory**: Always provide `|title=` with plain text (no nested templates or formatting) whenever parameter 2 contains markup or `{{ls}}`.

---

## 5. Small Capitals (`{{sc}}` / `<hi rend="smallcaps">`)
- Divine names and sacred titles (`LORD`, `GOD`, `IESVS`, `CHRIST`) are encoded with small caps:
  - Print: **L<small>ORD</small>** → Wiki: `{{sc|Lord}}` → XML: `<hi rend="smallcaps">Lord</hi>`
  - Print: **G<small>OD</small>** → Wiki: `{{sc|God}}` → XML: `<hi rend="smallcaps">God</hi>`
- Chapter incipit drop-caps and continuous display capitals are encoded with `<seg rend="decorInit">...</seg><hi rend="smallcaps">...</hi>`.

---

## 6. TEI XML Maintenance & Validation
- Always validate the XML using `python3 -c "import xml.etree.ElementTree as ET; ET.parse('A11777.xml')"` before committing.
- Ensure all restored Greek text uses `<foreign xml:lang="grc">...</foreign>` with polytonic Unicode NFC.
- Ensure all Hebrew words or phrases use `<foreign xml:lang="heb">...</foreign>`.
