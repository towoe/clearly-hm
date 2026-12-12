# clearly-hm

An unofficial [Touying](https://github.com/touying-typ/touying) theme for
presentations at [HM](https://www.hm.edu), Hochschule München University of
Applied Sciences.

![Title page](thumbnail.png)

## Usage

Start a new presentation from the template:

```sh
typst init @preview/clearly-hm
```

Or add the theme to a document:

```typst
#import "@preview/clearly-hm:0.1.1": *

#show: clearly-hm-theme.with(
  config-info(
    title: [Project Title],
    author: [Your Name],
  ),
)

#title-slide()

= Section

== Slide Title

- Content
```

The package re-exports Touying, so `#pause`, `config-colors` and the rest are
available without a second import.

The main font is _Helvetica Neue_, with _Nimbus Sans_ as fallback.
