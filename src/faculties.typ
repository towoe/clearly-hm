// Colors of the HM faculties and central institutions, by their code. Taken from
// `--main-faculty-color` on their websites, e.g. `cs.hm.edu` for FK07.

/// Faculty codes with their color.
#let faculties = (
  FK01: rgb("#89AA9F"), // Architektur
  FK02: rgb("#0033CC"), // Bauingenieurwesen
  FK03: rgb("#008DD0"), // Maschinenbau, Fahrzeugtechnik, Flugzeugtechnik
  FK04: rgb("#33CCCC"), // Elektrotechnik und Informationstechnik
  FK05: rgb("#80DE27"), // Technische Systeme, Prozesse und Kommunikation
  FK06: rgb("#3366CC"), // Angewandte Naturwissenschaften und Mechatronik
  FK07: rgb("#5555FC"), // Informatik und Mathematik
  FK08: rgb("#003333"), // Geoinformation
  FK09: rgb("#3E46D9"), // Wirtschaftsingenieurwesen
  FK10: rgb("#00677F"), // HM Business School
  FK11: rgb("#FF9900"), // Angewandte Sozialwissenschaften
  FK12: rgb("#000000"), // Design
  FK13: rgb("#73F1A2"), // Studium Generale und Interdisziplinäre Studien
  FK14: rgb("#A1E3B8"), // Tourismus
  "MUC.DAI": rgb("#6200FF"), // Munich Center for Digital Sciences and AI
  "MUC.HEALTH": rgb("#96F0EB"), // Munich Campus for Health and Engineering
)

/// The color of a faculty, by its code such as `"FK07"`, in any case.
#let faculty-color(code) = {
  let key = upper(code)
  assert(
    key in faculties,
    message: "unknown faculty "
      + repr(code)
      + ", expected one of "
      + faculties.keys().join(", "),
  )
  faculties.at(key)
}
