// Slide functions of the theme. Each one builds on `touying-slide-wrapper`, so it
// reads the current configuration from `self` and accepts a per-slide `config`.

#import "@preview/touying:0.8.1": *
#import "components.typ" as hm

/// Content slide with the slide title at the top.
///
/// - title (auto, none, content): The slide title. `auto` shows the current heading.
/// - config (dictionary): Per-slide configuration, e.g. `config-page(fill: gray)`.
/// - bodies (content): The slide content. Several bodies are set side by side.
#let slide(
  title: auto,
  config: (:),
  repeat: auto,
  setting: body => body,
  composer: auto,
  ..bodies,
) = touying-slide-wrapper(self => {
  let header(self) = {
    set align(top)
    show: pad.with(top: 3em)
    set text(size: 28pt, weight: "bold", fill: self.colors.neutral-darkest)
    if title == auto {
      utils.display-current-heading(depth: self.slide-level)
    } else {
      title
    }
  }
  let self = utils.merge-dicts(
    self,
    config-page(header: header, footer: hm.footer),
  )
  touying-slide(
    self: self,
    config: config,
    repeat: repeat,
    setting: setting,
    composer: composer,
    ..bodies,
  )
})

/// Title slide, filled from `config-info`.
///
/// - config (dictionary): Per-slide configuration.
/// - args (arguments): Named values that override `config-info` for this slide.
#let title-slide(config: (:), ..args) = touying-slide-wrapper(self => {
  self = utils.merge-dicts(
    self,
    config-common(freeze-slide-counter: true),
    config,
  )
  let info = self.info + args.named()
  touying-slide(self: self, setting: align.with(center + horizon), {
    text(size: 22pt, weight: "bold", info.title)
    if info.subtitle != none {
      parbreak()
      info.subtitle
    }
  })
})

/// Section slide, shown for each first-level heading.
///
/// - config (dictionary): Per-slide configuration.
/// - body (none, content): Passed by touying.
#let new-section-slide(config: (:), body) = touying-slide-wrapper(self => {
  let setting(body) = {
    set align(horizon)
    text(size: 22pt, weight: "bold", utils.display-current-heading(level: 1))
    body
  }
  touying-slide(self: self, config: config, setting: setting, body)
})
