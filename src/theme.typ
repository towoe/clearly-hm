// The theme function: page, text and color defaults, wired into touying.

#import "@preview/touying:0.8.1": *
#import "colors.typ": colors
#import "faculties.typ": faculty-color
#import "components.typ" as hm
#import "slides.typ": new-section-slide, notes, slide

/// HM presentation theme.
///
/// ```typst
/// #show: clearly-hm-theme.with(config-info(title: [Title], author: [Name]))
/// ```
///
/// - aspect-ratio (string): Slide format, `"16-9"` or `"4-3"`.
/// - font (str, array): Font family; the first one installed is used.
///   Typst warns about each one that is missing.
/// - size (length): Base text size.
/// - faculty (none, str): Faculty code such as `"FK07"` or `"MUC.DAI"`, whose
///   color replaces the HM red as primary color.
/// - align (alignment): Where content sits on a slide, e.g. `horizon` to
///   center it vertically. A single slide can set its own `align`.
/// - footer (bool): Whether content slides show the footer. A single slide can
///   change it with `config: config-store(footer: false)`.
/// - footer-total (bool): Whether the footer shows the number of slides.
/// - section-style (str): Look of the section slides: `"progress"` for the
///   section name above a progress line, `"outline"` for a list of all sections.
/// - args (arguments): Further touying configuration, e.g. `config-info(..)`,
///   `config-colors(primary: colors.blue)` or `config-common(..)`.
#let clearly-hm-theme(
  aspect-ratio: "16-9",
  font: ("Helvetica Neue", "Nimbus Sans"),
  size: 16pt,
  faculty: none,
  align: top,
  footer: true,
  footer-total: true,
  section-style: "progress",
  ..args,
  body,
) = {
  set text(font: font, weight: "light", size: size)

  show: touying-slides.with(
    config-page(
      ..utils.page-args-from-aspect-ratio(aspect-ratio),
      // Top margin holds the slide title, set in the header.
      margin: (x: 3em, top: 5.5em, bottom: 4em),
      header-ascent: 0em,
    ),
    config-common(
      slide-fn: slide,
      new-section-slide-fn: new-section-slide,
      notes-fn: notes,
      // Header and footer keep to the page margins, aligned with the content.
      zero-margin-header: false,
      zero-margin-footer: false,
    ),
    config-methods(
      init: (self: none, body) => {
        set text(fill: self.colors.neutral-darkest)
        // Headings within a slide; slide titles are set in the header.
        show heading: set text(
          size: 22pt,
          weight: "bold",
          fill: self.colors.neutral-dark,
        )
        // Each nesting level moves the marker closer to the text color.
        set list(
          marker: (0%, 20%, 40%, 50%, 60%).map(amount => text(
            fill: color.mix(
              (hm.accent(self), 100% - amount),
              (self.colors.neutral-darkest, amount),
            ),
            sym.triangle.filled.r,
          )),
          indent: .25em,
        )
        set enum(indent: 1em)
        body
      },
      alert: (self: none, it) => text(fill: hm.accent(self, ratio: 4.5), it),
    ),
    config-colors(
      primary: if faculty == none {
        colors.red
      } else {
        faculty-color(faculty)
      },
      neutral-lightest: white,
      neutral-light: colors.light-gray,
      neutral-dark: colors.dark-gray,
      neutral-darkest: black,
    ),
    config-store(
      align: align,
      footer: footer,
      footer-total: footer-total,
      section-style: section-style,
    ),
    ..args,
  )

  body
}
