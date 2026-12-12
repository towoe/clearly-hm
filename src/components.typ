// Building blocks of the slides. Each takes `self`, the current touying
// configuration, so it follows `config-info`, `config-colors` and `config-store`.

#import "@preview/touying:0.8.1": *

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
  self.colors.primary,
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
