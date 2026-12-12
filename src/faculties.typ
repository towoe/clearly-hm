// The HM faculties and central institutions, by their code. Colors are
// `--main-faculty-color` on their websites, e.g. `cs.hm.edu` for FK07, and match
// the design guidelines.

/// Faculty codes with their color and name.
#let faculties = (
  FK01: (color: rgb("#89AA9F"), name: "Fakultät für Architektur"),
  FK02: (color: rgb("#0033CC"), name: "Fakultät für Bauingenieurwesen"),
  FK03: (
    color: rgb("#008DD0"),
    name: "Fakultät für Maschinenbau, Fahrzeugtechnik, Flugzeugtechnik",
  ),
  FK04: (
    color: rgb("#33CCCC"),
    name: "Fakultät für Elektrotechnik und Informationstechnik",
  ),
  FK05: (
    color: rgb("#80DE27"),
    name: "Fakultät für Technische Systeme, Prozesse und Kommunikation",
  ),
  FK06: (
    color: rgb("#3366CC"),
    name: "Fakultät für Angewandte Naturwissenschaften und Mechatronik",
  ),
  FK07: (color: rgb("#5555FC"), name: "Fakultät für Informatik und Mathematik"),
  FK08: (color: rgb("#003333"), name: "Fakultät für Geoinformation"),
  FK09: (color: rgb("#3E46D9"), name: "Fakultät für Wirtschaftsingenieurwesen"),
  FK10: (color: rgb("#00677F"), name: "HM Business School"),
  FK11: (
    color: rgb("#FF9900"),
    name: "Fakultät für Angewandte Sozialwissenschaften",
  ),
  FK12: (color: rgb("#000000"), name: "Fakultät für Design"),
  FK13: (
    color: rgb("#73F1A2"),
    name: "Fakultät für Studium Generale und Interdisziplinäre Studien",
  ),
  FK14: (color: rgb("#A1E3B8"), name: "Fakultät für Tourismus"),
  "MUC.DAI": (
    color: rgb("#6200FF"),
    name: "MUC.DAI Munich Center for Digital Sciences and AI",
  ),
  "MUC.HEALTH": (
    color: rgb("#96F0EB"),
    name: "MUC.HEALTH Munich Campus for Health and Engineering",
  ),
)

/// A faculty by its code such as `"FK07"`, in any case: its `color` and `name`.
#let faculty-info(code) = {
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
