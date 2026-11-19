# The Old Testament (Douay 1609–1610) — TEI XML Master Edition

An open, audited TEI P5 XML edition of the **Original 1609–1610 Douay Old Testament** (*The Holie Bible Faithfvlly Translated into English, Ovt of the Avthentical Latin*), translated by Gregory Martin with the scholars of the English College of Douai, annotated and edited by Thomas Worthington, and printed by Laurence Kellam in two tomes (1609 and 1610).

This repository houses the canonical TEI XML text (`A11777.xml`) derived from the [Early English Books Online Text Creation Partnership (EEBO-TCP)](http://www.textcreationpartnership.org/) Phase 1 transcription (STC 2207, ESTC S101944, Herbert 300), prepared for scholarly gap backfilling, polytonic Greek and Hebrew restoration, and synchronization with English Wikisource.

---

## 📚 Bibliographic Overview

- **Volume 1 (Tome 1, 1609)**:
  - *Title*: *The Holie Bible Faithfvlly Translated Into English, Ovt Of The Avthentical Latin*
  - *Contents*: Preliminaries (Approbatio, Preface to the Reader, Partition of Scripture, Argument of Genesis), Genesis to Job (pp. 1–1115), closing with "To the Curteous Reader" and Errata.
  - *Scans / Wikisource*: [Index:1609_Doway_Old_Testament.pdf](https://en.wikisource.org/wiki/Index:1609_Doway_Old_Testament.pdf) (1,135 pages)
- **Volume 2 (Tome 2, 1610)**:
  - *Title*: *The Second Tome of the Holie Bible Faithfvlly Translated Into English, Ovt Of The Avthentical Latin*
  - *Contents*: Approbatio, Psalms to 2 Machabees (pp. 3–1004), Apocrypha Appendix (Prayer of Manasses, 3 Esdras, 4 Esdras, 3 Machabees; unpaginated intro + pp. 1002–1124), Censura of three English theologians, and Errata.
  - *Scans / Wikisource*: [Index:1610_Douai_Old_Testament.pdf](https://en.wikisource.org/wiki/Index:1610_Douai_Old_Testament.pdf) (1,129 pages)

---

## 🗂️ Repository Structure

```
original-douay-rheims-ot/
├── A11777.xml       # Master EEBO-TCP TEI P5 XML file (Tomes 1 & 2)
├── README.md        # Project documentation and status overview
└── RULES.md         # Authoritative editorial rules & typesetting conventions
```

---

## 🔄 Relationship to Sister Projects

- **[original-douay-rheims-nt](https://github.com/janvier-s/original-douay-rheims-nt)**: The New Testament companion repository containing `A16049.xml` (Rhemes 1582).
- **[douayrheimsbible](https://github.com/janvier-s/douayrheimsbible)**: The public web application and verbatim data pipeline.
- **[original-douay-rheims-1st-edition-critical](file:///Users/Janvier/Documents/Bible-n-stuff/original-douay-rheims-1st-edition-critical)**: Master critical container workspace linking facsimiles, Wikisource scripts, Transkribus audits, and TEI editions.

---

## 🛠️ Validation

Validate the master TEI XML file at any time with Python's XML parser:

```bash
python3 -c "import xml.etree.ElementTree as ET; ET.parse('A11777.xml'); print('Valid XML')"
```
