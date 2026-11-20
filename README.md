# The Douay Old Testament (1609–1610) — TEI XML Edition

A TEI P5 XML edition of the **1609–1610 Douay Old Testament** ("The Holie Bible Faithfvlly Translated into English, Ovt of the Avthentical Latin"). It was translated by Gregory Martin and the scholars of the English College of Douai, annotated and edited by Thomas Worthington, and printed by Laurence Kellam in two tomes (1609 and 1610).

The text is the [EEBO-TCP](https://textcreationpartnership.org/) Phase I transcription `A11777` (STC 2207, ESTC S101944, Herbert 300). It is currently the unmodified EEBO-TCP text. The plan is to audit it against the print, fill gaps, restore Greek and Hebrew, and keep it aligned with English Wikisource, following the same method as the [New Testament edition](https://github.com/janvier-s/original-douay-rheims-nt).

## Contents

| File | Description |
| :--- | :--- |
| [`A11777.xml`](A11777.xml) | The edition (TEI P5, both tomes). |
| [`RULES.md`](RULES.md) | Editorial and transcription conventions. Read before editing. |

## The two tomes

| Tome | Contents | Scans / Wikisource |
| :--- | :--- | :--- |
| **1 (1609)** | Preliminaries, Genesis to Job (pp. 1–1115), closing address and errata | [1609 Doway Old Testament](https://en.wikisource.org/wiki/Index:1609_Doway_Old_Testament.pdf) |
| **2 (1610)** | Psalms to 2 Machabees (pp. 3–1004), apocryphal appendix (Prayer of Manasses, 3 and 4 Esdras, 3 Machabees), censura, errata | [1610 Douai Old Testament](https://en.wikisource.org/wiki/Index:1610_Douai_Old_Testament.pdf) |

## Related projects

- [original-douay-rheims-nt](https://github.com/janvier-s/original-douay-rheims-nt): the 1582 Rhemes New Testament (`A16049.xml`).
- [douayrheimsbible](https://github.com/janvier-s/douayrheimsbible): the public web app and data pipeline.

## Validation

```bash
python3 -c "import xml.etree.ElementTree as ET; ET.parse('A11777.xml'); print('Valid XML')"
```

## License

The EEBO-TCP Phase I text is released under [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/).
