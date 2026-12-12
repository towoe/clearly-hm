// Building blocks of the slides. Each takes `self`, the current touying
// configuration, so it follows `config-info`, `config-colors` and `config-store`.

#import "@preview/touying:0.8.1": *
#import "colors.typ": luminance, readable

/// The primary color, adjusted to stand out on the background with at least
/// `ratio` contrast: 3 for graphics, 4.5 for text.
#let accent(self, ratio: 3) = readable(
  self.colors.primary,
  self.colors.neutral-lightest,
  ratio: ratio,
)

// Joins two pieces of information with a dash, skipping the second if missing.
#let _join(first, second) = if second in (none, []) {
  first
} else {
  first + [ -- ] + second
}

// The short form of a piece of information, if set.
#let _short(info, key) = {
  let short = info.at("short-" + key, default: auto)
  if short == auto { info.at(key) } else { short }
}

/// Footer with the HM logo, title and author, and the slide number. Shows
/// nothing when `self.store.footer` is `false`.
#let footer(self) = {
  if not self.store.footer { return }
  set text(size: 10pt)
  let info = self.info
  grid(
    columns: (1fr, 6fr, 1fr),
    image("/img/HM_Logo.svg", height: 22pt),
    {
      text(weight: "bold", _join(_short(info, "title"), _short(
        info,
        "subtitle",
      )))
      linebreak()
      _join(info.author, info.institution)
    },
    align(right, context {
      utils.slide-counter.display()
      if self.store.footer-total [/#utils.last-slide-number]
    }),
  )
}

/// Thin bar showing how far the presentation has progressed.
#let progress-line(self) = components.progress-bar(
  height: 2pt,
  accent(self),
  self.colors.neutral-light,
)

/// The sections of the presentation: its first-level headings that appear in
/// the outline. Needs `context`.
#let sections() = query(touying-select-real(heading.where(level: 1))).filter(
  it => it.outlined,
)

/// The sections of the presentation, one per line: the current one in bold, the
/// others faded. Needs `context`.
#let section-overview(self) = {
  // Touying's lookup, as the section heading follows the slide's start.
  let current = utils.current-heading(level: 1)
  // Fixed edges, as the bold face has other metrics and would shift its line.
  set text(top-edge: .8em, bottom-edge: -.25em)
  for section in sections() {
    let is-current = (
      current != none and section.location() == current.location()
    )
    block(spacing: .5em, if is-current {
      text(weight: "bold", section.body)
    } else {
      text(fill: self.colors.neutral-dark, section.body)
    })
  }
}

/// Funding note with the BMFTR logo, placed at the bottom right of the slide.
/// On a dark page it sits on a white card.
///
/// - lang (auto, str): `"de"` or `"en"`; `auto` follows the document language.
/// - dx (length): Horizontal offset from the bottom right corner.
/// - dy (length): Vertical offset from the bottom right corner.
#let bmftr-note(lang: auto, dx: 0pt, dy: 0pt) = context {
  let lang = if lang == auto { text.lang } else { lang }
  let (note, logo) = if lang == "de" {
    ([Gefördert durch], "/img/BMFTR_Logo_DE.svg")
  } else {
    ([Funded by], "/img/BMFTR_Logo_EN.svg")
  }
  // The logo is black, so a dark page gets a white card behind it.
  let dark = type(page.fill) == color and luminance(page.fill) < .5
  let card = if dark { block.with(fill: white, inset: .5em) } else { it => it }
  place(bottom + right, dx: dx, dy: dy, card(stack(
    align(left, text(size: 8pt, fill: black, note)),
    image(logo, width: 6cm),
  )))
}
