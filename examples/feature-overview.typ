#import "@preview/clearly-hm:0.1.1": *

#show: clearly-hm-theme.with(
  config-info(
    title: [Project Typst HM Presentation Theme],
    subtitle: [Getting Started with Touying],
    author: [Tobias Wölfel],
    institution: [Hochschule München],
    date: datetime.today(),
  ),
)

#title-slide()

#outline-slide()

= Motivation

== Why

- Typst is great
- Touying for creating presentations
- HM theme, because logos and colors are nice

= Project Status <touying:skip>

== Status

- Early stages
  - Title page and footer with HM logos
    - Section slides

=== Lists

+ Numbered
+ Lists

== No footer

#slide(config: config-store(footer: false))[
  - The footer can be switched off for a single slide.
]

// Later sections list all sections instead.
#show: touying-set-config.with(config-store(section-style: "outline"))

= Layouts

== Columns

#slide[
  - Left
][
  - Right
]
