// ================================================================
// FernUniversität in Hagen - Vorlage für Exposé UND Hausarbeit
// Kompilieren: typst compile expose_hausarbeit_fernuni.typ
//
// Umschalten:
//   #let document_mode = "expose"
//   #let document_mode = "hausarbeit"
//
// Hinweis: Bitte die konkreten Vorgaben des Moduls und der Betreuung
// prüfen. Der Beipackzettel für Master-Hausarbeiten nennt u. a.
// Times New Roman 12 pt, 1,5-zeiligen Abstand sowie 2,5 cm links
// und ca. 5 cm Korrekturrand rechts.
// ================================================================

#import "src/common.typ": *

// ---------------------------- Seiteneinstellungen

#set document(
  title: working_title,
  author: first_name + " " + last_name,
)

#set text(
  font: "Nimbus Roman",
  size: 12pt,
  lang: "de",
)

#set par(
  justify: true,
  leading: 1.5em,
  spacing: 1.2em,
)

#set page(
  paper: "a4",
  margin: (
    left: 2.5cm,
    right: 5cm,
    top: 2.5cm,
    bottom: 2.5cm,
  ),
  numbering: "1",
  header: context {
    if counter(page).get().first() > 1 {
      align(right, text(size: 10pt)[#counter(page).display()])
    }
  },
  footer: none,
)

#set heading(numbering: "1.1")
#show heading: set text(font: "Nimbus Roman", weight: "bold")
#show heading.where(level: 1): set text(size: 14pt)
#show heading.where(level: 2): set text(size: 12pt)
#show heading: set block(above: 1.6em, below: 1em)

#set list(marker: [•], indent: 0.5em, body-indent: 0.8em)

// ---------------------------- Deckblatt

#page(numbering: none, header: none)[
  #align(center)[
    #safe-image(logo_file, alt: logo_alt)
    #v(0.25em)
    #text(size: 16pt)[#faculty]
  ]

  #v(2.2cm)

  #align(center)[
    #text(size: 20pt, weight: "bold")[#working_title]
    #v(1.2cm)
    #text(size: 14pt)[#current_document_type]
  ]

  #v(1.0cm)

  #align(center)[
    #text(size: 12pt)[
      #degree_program

      #module_number - #module_name
    ]
  ]

  #v(1.5cm)

  #align(left)[
    *Eingereicht von*

    #first_name #last_name

    Matrikelnummer: #student_id

    Adresse: #address

    Telefon: #phone

    E-Mail: #email
    #v(1em)
    *Prüfer/in:* #examiner

    #v(1em)

    *Semester:* #semester
  ]
]

// ---------------------------- Vorspann und Inhaltsverzeichnis

#set page(numbering: "1")

#if true [
  // ---------------------------- Vorspann und Inhaltsverzeichnis

  #set page(numbering: "1")

  #pagebreak()

  #align(left)[
    #text(size: 14pt, weight: "bold")[Inhaltsverzeichnis]
  ]

  #v(1em)

  #outline(
    title: none,
    depth: 3,
    indent: auto,
  )

  #pagebreak()
]

// ---------------------------- Inhalt: Exposé

#if is_expose [
  #include "src/expose/expose.typ"
]

// ---------------------------- Inhalt: Hausarbeit

#if not is_expose [
  #include "src/term-paper/term-paper.typ"
]

// ---------------------------- Literaturverzeichnis
#pagebreak()

#if is_expose [
  #bibliography(
    "literature.bib",
    title: "Quellen",
    style: "chicago-shortened-notes",
    full: true,
  )
] else [
  #bibliography(
    "literature.bib",
    title: "Literaturverzeichnis",
    style: "chicago-shortened-notes"
  )
]


