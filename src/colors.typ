// HM brand colors, usable in documents and in `config-colors`.

/// HM brand palette.
#let colors = (
  red: rgb(252, 85, 85),
  green: rgb(74, 211, 134),
  yellow: rgb(255, 255, 0),
  blue: rgb(62, 70, 217),
  dark-gray: rgb(110, 110, 110),
  light-gray: rgb(198, 198, 198),
  accent1: rgb(87, 66, 63),
  accent2: rgb(191, 165, 163),
  accent3: rgb(110, 158, 0),
  accent4: rgb(55, 106, 0),
)

/// Neutral colors for touying's `config-colors`, on a white or a black
/// background. They are roles rather than shades: `neutral-lightest` is the
/// background, `neutral-darkest` the text, `neutral-dark` muted text and
/// `neutral-light` lines.
#let neutrals(dark: false) = if dark {
  (
    neutral-lightest: black,
    neutral-light: colors.dark-gray,
    neutral-dark: colors.light-gray,
    neutral-darkest: white,
  )
} else {
  (
    neutral-lightest: white,
    neutral-light: colors.light-gray,
    neutral-dark: colors.dark-gray,
    neutral-darkest: black,
  )
}

/// Relative luminance of a color after WCAG 2.1, from 0 for black to 1 for
/// white.
#let luminance(fill) = {
  let linear(channel) = {
    let c = channel / 100%
    if c <= .04045 { c / 12.92 } else { calc.pow((c + .055) / 1.055, 2.4) }
  }
  let (r, g, b) = rgb(fill).components(alpha: false).map(linear)
  .2126 * r + .7152 * g + .0722 * b
}

/// Contrast ratio of two colors after WCAG 2.1, from 1 to 21.
#let contrast(a, b) = {
  let (la, lb) = (luminance(a), luminance(b))
  (calc.max(la, lb) + .05) / (calc.min(la, lb) + .05)
}

/// Black or white, whichever stands out more on `background`.
#let text-on(background) = if (
  contrast(black, background) >= contrast(white, background)
) {
  black
} else {
  white
}

/// `base`, mixed towards black or white until it reaches `ratio` contrast on
/// `background`. WCAG asks for 4.5 for text and 3 for graphics.
#let readable(base, background, ratio: 4.5) = {
  let target = text-on(background)
  for percent in range(0, 100, step: 5) {
    let mixed = color.mix((base, 100% - percent * 1%), (target, percent * 1%))
    if contrast(mixed, background) >= ratio { return mixed }
  }
  target
}
