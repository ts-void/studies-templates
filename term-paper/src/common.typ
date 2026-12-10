#let document_mode = "expose" // "expose" oder "hausarbeit"

#let university = "FernUniversität in Hagen"
#let faculty = "Fakultät für Kultur- und Sozialwissenschaften"
#let degree_program = "Studiengang"
#let module_number = "XXXXX"
#let module_name = "Modulname"

#let first_name = "Vorname"
#let last_name = "Nachname"
#let student_id = "XXXXXXX"
#let address = "Straße, PLZ, Ort"
#let phone = "Telefonnummer"
#let email = "E-Mail-Adresse"

#let examiner = "Prof. Dr. Vorname Nachname"
#let module_advisor = "Name der Modulbetreuung"
#let semester = "Wintersemester 2026 / 2027"

#let logo_file = "../images/fernuni-logo.svg"
#let logo_alt = "FernUniversität in Hagen Logo"

#let working_title = [
  *Titel der wissenschaftlichen Arbeit*

  *Optionaler Untertitel*
]

// ---------------------------- Dokumenttyp

#let is_expose = document_mode == "expose"
#let current_document_type = if is_expose {
  "Exposé für eine Hausarbeit"
} else {
  "Hausarbeit"
}

#let safe-image(path, alt: none, ..args) = {
  box(
    stroke: 0.5pt + gray,
    inset: 6pt,
    fill: luma(245),
    text(size: 24pt, fill: gray.darken(20%))[#alt]
  )
}

#let todo(body) = highlight(fill: rgb("#ffbba0"), body)