// Preview PDF for the Zenodo record. Every sample is read from the XML file.
// Build: typst compile --root . preview/preview.typ <file>-preview.pdf
#let cfg = json("config.json")
#let source = read("/" + cfg.file)

#set document(title: cfg.title + ": preview", author: "Janvier Sabatès")
#set page(paper: "a4", margin: 2cm, numbering: "1 / 1")
#set text(font: "Libertinus Serif", size: 11pt, lang: "en", hyphenate: false)
#set par(leading: 0.65em)
#show heading: set text(size: 14pt)
#show heading: set block(above: 1.5em, below: 0.8em)
#show raw: set text(font: "DejaVu Sans Mono", size: 7.5pt)
#show raw.where(block: true): it => block(
  width: 100%, fill: luma(246), stroke: 0.5pt + luma(210), inset: 8pt, radius: 3pt, it,
)
#show link: set text(fill: rgb("#1a4f8b"))

// The <p> element that contains the anchor text, as written in the file.
#let paragraph(anchor) = {
  let at = source.position(anchor)
  let start = source.slice(0, at + anchor.len()).matches("<p>").last().start
  source.slice(start, start + source.slice(start).position("</p>") + 4)
}

// Flatten TEI into text, small-caps, italic, verse and note pieces.
#let pieces(node, style: "text") = {
  if type(node) == str { return ((style, node.replace(regex("\s+"), " ")),) }
  let kids(style: style) = node.children.map(c => pieces(c, style: style)).flatten().chunks(2)
  let a = node.attrs
  if node.tag == "note" { (("note", kids(style: "text").map(p => p.at(1)).join("")),) }
  else if node.tag == "g" and a.ref in ("char:EOLhyphen", "char:EOLunhyphen", "char:punc") { () }
  else if node.tag in ("milestone", "pb") { () }
  else if node.tag == "label" { (("verse", kids().map(p => p.at(1)).join("").replace("verse", "").trim()),) }
  else if node.tag == "hi" { kids(style: if a.at("rend", default: "") == "smallcaps" { "caps" } else { "italic" }) }
  else { kids() }
}

// Text on the left, printed margin notes on the right.
#let page-view(xml-text, verses: none, chars: none) = {
  let body = ()
  let notes = ()
  let used = 0
  let verse = 1
  let spaced = true // true when the last printed character was a space
  for (kind, value) in pieces(xml(bytes(xml-text)).first()) {
    if kind == "note" {
      notes.push(value.trim())
      body.push(super(text(fill: rgb("#8b1a1a"), str.from-unicode(96 + notes.len()))))
    } else if kind == "verse" {
      if verses != none and int(value) > verses { break }
      body.push([#strong(super(value))#h(0.15em)])
      spaced = true
    } else {
      let stop = false
      for (i, part) in value.split(if cfg.verse_mark == none { "\u{0}" } else { cfg.verse_mark }).enumerate() {
        if i > 0 {
          verse += 1
          if verses != none and verse > verses { stop = true; break }
          body.push([#cfg.verse_mark#strong(super(str(verse)))#h(0.15em)])
          spaced = true
        }
        if chars != none and used + part.clusters().len() > chars {
          part = part.clusters().slice(0, chars - used).join("", default: "").replace(regex("\S*$"), "") + "[...]"
          stop = true
        }
        if spaced { part = part.trim(" ", at: start) }
        if part == "" { continue }
        spaced = part.ends-with(" ")
        used += part.clusters().len()
        body.push(if kind == "caps" { smallcaps(part) } else if kind == "italic" { emph(part) } else { text(part) })
        if stop { break }
      }
      if stop { break }
    }
  }
  grid(
    columns: (1fr, 4.6cm), gutter: 0.6cm,
    par(body.join()),
    text(size: 8.5pt, notes.enumerate().map(((i, n)) => [#super(text(fill: rgb("#8b1a1a"), str.from-unicode(97 + i))) #n]).join(linebreak())),
  )
}
#let xml-view(xml-text, end) = raw(
  block: true, lang: "xml",
  xml-text.slice(0, xml-text.position(end) + end.len()).replace(regex("\n {" + str(cfg.indent) + "}"), "\n") + "\n[...]",
)

#text(size: 20pt, weight: "bold", cfg.title)
#v(-0.7em)
#text(size: 12pt, cfg.subtitle)

#cfg.intro

= #cfg.verses.heading
#page-view(paragraph(cfg.verses.anchor), verses: cfg.verses.count)

The same passage in #raw(cfg.file):
#xml-view(paragraph(cfg.verses.anchor), cfg.verses.xml_end)

= #cfg.annotation.heading
#page-view(paragraph(cfg.annotation.anchor), chars: 560)

#v(0.5em)
#block(breakable: false)[
  = How the print is encoded
  #table(
    columns: (auto, 1fr), stroke: none, inset: (x: 0pt, y: 3.5pt), column-gutter: 1em,
    ..cfg.markup.map(((code, meaning)) => (raw(code), text(size: 10pt, meaning))).flatten(),
  )

  The zip in this record holds the full XML file, the editorial rules (`RULES.md`) and the README. Read online: #link("https://thedouayrheims.com")[thedouayrheims.com]. License: CC0 1.0, public domain.
]
