#import "@preview/touying:0.8.0": *
#import "@preview/showybox:2.0.4": showybox

#let color_primary = rgb("#ea233a")
#let color_secondary = rgb("#ffffff")
#let color_tertiary = rgb("#00ff00")
#let color_quaternary = rgb("#0000ff")
#let color_light = rgb("#ffffff")
#let color_dark = rgb("#444444")

#let definition(
  body,
) = {
  showybox(
    frame: (
      border-color: color_dark,
      title-color: color_primary,
      body-color: color_primary.lighten(80%)
    ),
    title-style: (
      color: color_light,
      weight: "bold",
      align: left
    ),
    shadow: (
      offset: 3pt,
    ),
    title: "Definition",
    body
  )
}

#let theorem(
  name: none,
  body,
) = {
  showybox(
    frame: (
      border-color: color_dark,
      title-color: color_primary,
      body-color: color_primary.lighten(80%)
    ),
    title-style: (
      color: color_light,
      weight: "bold",
      align: left
    ),
    shadow: (
      offset: 3pt,
    ),
    title: {
      if (name != none){
        "Theorem"+[ (#name)]
      }
      else{
        "Theorem"
      }
    },
    body
  )
}

#let lemma(
  name: none,
  body,
) = {
  showybox(
    frame: (
      border-color: color_dark,
      title-color: color_quaternary.lighten(20%),
      body-color: color_quaternary.lighten(80%)
    ),
    title-style: (
      color: color_light,
      weight: "bold",
      align: left
    ),
    shadow: (
      offset: 3pt,
    ),
    title: {
      if (name != none){
        "Lemma"+[ (#name)]
      }
      else{
        "Lemma"
      }
    },
    body
  )
}

#let corollary(
  name: none,
  body,
) = {
  showybox(
    frame: (
      border-color: color_dark,
      title-color: color_quaternary.lighten(20%),
      body-color: color_quaternary.lighten(80%)
    ),
    title-style: (
      color: color_light,
      weight: "bold",
      align: left
    ),
    shadow: (
      offset: 3pt,
    ),
    title: {
      if (name != none){
        "Corollary"+[ (#name)]
      }
      else{
        "Corollary"
      }
    },
    body
  )
}

#let slide(
  title: auto,
  header: auto,
  footer: auto,
  align: auto,
  config: (:),
  repeat: auto,
  setting: body => body,
  composer: auto,
  ..bodies,
) = touying-slide-wrapper(self => {
  if align != auto {
    self.store.align = align
  }
  if title != auto {
    self.store.title = title
  }
  if header != auto {
    self.store.header = header
  }
  if footer != auto {
    self.store.footer = footer
  }
  let new-setting = body => {
    show: std.align.with(self.store.align)
    show: setting
    body
  }
  touying-slide(
    self: self,
    config: config,
    repeat: repeat,
    setting: new-setting,
    composer: composer,
    ..bodies,
  )
})

#let title-slide(config: (:), extra: none, ..args) = touying-slide-wrapper(
  self => {
    self = utils.merge-dicts(
      self,
      config,
    )
    self.store.title = none
    let info = self.info + args.named()
    info.authors = {
      let authors = if "authors" in info {
        info.authors
      } else {
        info.author
      }
      if type(authors) == array {
        authors
      } else {
        (authors,)
      }
    }
    let body = {
      show: std.align.with(center + horizon)
      block(
        fill: self.colors.primary,
        inset: 1.5em,
        radius: 0.5em,
        breakable: false,
        {
          text(
            size: 1.2em,
            fill: self.colors.neutral-lightest,
            weight: "bold",
            info.title,
          )
          if info.subtitle != none {
            parbreak()
            text(
              size: 1.0em,
              fill: self.colors.neutral-lightest,
              weight: "bold",
              info.subtitle,
            )
          }
        },
      )
      // authors
      stack(
        dir: ttb,
        spacing: 1em,
        ..info
          .authors
          .chunks(3)
          .map(author-chunk => {
            grid(
              columns: (1fr,) * author-chunk.len(),
              column-gutter: 1em,
              ..author-chunk.map(author => text(fill: black, author))
            )
          }),
      )
      v(0.5em)
      // institution
      if info.institution != none {
        parbreak()
        text(size: 0.7em, info.institution)
      }
      if info.contact != none {
        parbreak()
        text(size: 0.7em, info.contact)
      }
      // date
      if info.date != none {
        parbreak()
        text(size: 1.0em, utils.display-info-date(self))
      }
      if extra != none {
        parbreak()
        text(size: 0.8em, extra)
      }
    }
    touying-slide(self: self, body)
  },
)

#let outline-slide(
  config: (:),
  title: utils.i18n-outline-title,
  numbered: true,
  level: none,
  ..args,
) = touying-slide-wrapper(self => {
  touying-slide(
    self: self,
    config: config,
    place(hide(heading(
      //place invisible heading so that the title is discoverable via get-current-heading
      level: self.slide-level,
      utils.call-or-display(self, title),
      bookmarked: false,
      outlined: false,
      numbering: none,
    )))
      + std.align(
        self.store.align,
        components.adaptive-columns(
          text(
            fill: self.colors.primary,
            weight: "bold",
            components.custom-progressive-outline(
              level: level,
              alpha: self.store.alpha,
              indent: (0em, 1em),
              vspace: (.4em,),
              numbered: (numbered,),
              depth: 1,
              ..args.named(),
            ),
          ),
        )
          + args.pos().sum(default: none),
      ),
  )
})

#let new-section-slide(
  config: (:),
  title: utils.i18n-outline-title,
  level: 1,
  numbered: true,
  ..args,
  body,
) = outline-slide(
  config: config,
  title: title,
  level: level,
  numbered: numbered,
  ..args,
  body,
)

#let focus-slide(
  config: (:),
  align: horizon + center,
  body,
) = touying-slide-wrapper(self => {
  self = utils.merge-dicts(
    self,
    config,
    config-common(freeze-slide-counter: true),
    config-page(
      fill: self.colors.primary,
      // 3em: was 2em scaled by the focus text's own `set text(size: 1.5em)`.
      margin: 3em,
      header: none,
      footer: none,
    ),
  )
  touying-slide(
    self: self,
    config: config,
    setting: it => std.align(
      align,
      text(fill: self.colors.neutral-lightest, weight: "bold", size: 1.5em, it),
    ),
    body,
  )
})

#let ending-slide(config: (:), title: none, body) = touying-slide-wrapper(
  self => {
    let setting(title, body) = {
      set std.align(center + horizon)
      if title != none {
        place(hide(heading(
          //place invisible heading so that the title is discoverable via get-current-heading
          level: self.slide-level,
          title,
          bookmarked: false,
          outlined: false,
          numbering: none,
        )))
        block(
          fill: self.colors.tertiary,
          inset: (top: 0.7em, bottom: 0.7em, left: 3em, right: 3em),
          radius: 0.5em,
          text(size: 1.5em, fill: self.colors.neutral-lightest, title),
        )
      }
      body
    }
    touying-slide(
      self: self,
      config: config,
      setting: setting.with(title),
      body,
    )
  },
)
/// Speaker-note panel for this theme. Only styling; `touying-notes` does the layout.
#let notes(self: none, ..args) = touying-notes(
  self: self,
  header: self => pad(x: 32pt, y: 16pt, text(
    fill: self.colors.secondary,
    utils.display-current-heading(depth: self.slide-level),
  )),
  header-fill: self.colors.primary,
  fill: self.colors.neutral-lightest,
  ..args,
)

#let stargazer-theme(
  aspect-ratio: "16-9",
  align: horizon,
  alpha: 20%,
  title: self => utils.display-current-heading(depth: self.slide-level),
  header-right: self => self.info.logo,
  progress-bar: true,
  footer-columns: (25%, 25%, 1fr, 5em),
  footer-a: self => self.info.author,
  footer-b: self => utils.display-info-date(self),
  footer-c: self => if self.info.short-title == auto {
    self.info.title
  } else {
    self.info.short-title
  },
  footer-d: context utils.slide-counter.display()
    + " / "
    + utils.last-slide-number,
  ..args,
  body,
) = {
  let header(self) = {
    set std.align(top)
    grid(
      rows: (auto, auto),
      utils.call-or-display(self, self.store.navigation),
      utils.call-or-display(self, self.store.header),
    )
  }
  let footer(self) = {
    set text(size: .5em)
    set std.align(center + bottom)
    grid(
      rows: (auto, auto),
      utils.call-or-display(self, self.store.footer),
      if self.store.progress-bar {
        utils.call-or-display(
          self,
          components.progress-bar(
            height: 2pt,
            self.colors.primary,
            self.colors.neutral-lightest,
          ),
        )
      },
    )
  }

  show: touying-slides.with(
    config-page(
      ..utils.page-args-from-aspect-ratio(aspect-ratio),
      header: header,
      footer: footer,
      header-ascent: 0em,
      footer-descent: 0em,
      margin: (top: 4em, bottom: 2em, x: 2.5em),
    ),
    config-common(
      slide-fn: slide,
      notes-fn: notes,
      new-section-slide-fn: new-section-slide,
    ),
    config-methods(
      init: (self: none, body) => {
        set text(size: 20pt)
        set list(
          marker: components.knob-marker(primary: self.colors.primary) + "",
        )
        show figure.caption: set text(size: 0.6em)
        show footnote.entry: set text(size: 0.6em)
        show heading: set text(fill: self.colors.primary)
        show link: it => if type(it.dest) == str {
          set text(fill: self.colors.primary)
          it
        } else {
          it
        }
        show figure.where(kind: table): set figure.caption(position: top)

        body
      },
      alert: utils.alert-with-primary-color,
    ),
    config-colors(
      primary: color_primary,
      primary-dark: color_primary.darken(50%),
      secondary: color_secondary,
      tertiary: color_tertiary,
      neutral-lightest: color_light,
      neutral-darkest: color_dark,
    ),
    // save the variables for later use
    config-store(
      align: align,
      alpha: alpha,
      title: title,
      header-right: header-right,
      progress-bar: progress-bar,
      footer-columns: footer-columns,
      footer-a: footer-a,
      footer-b: footer-b,
      footer-c: footer-c,
      footer-d: footer-d,
      navigation: self => components.simple-navigation(
        self: self,
        primary: white,
        secondary: gray,
        background: self.colors.neutral-darkest,
        logo: utils.call-or-display(self, self.store.header-right),
      ),
      header: self => if self.store.title != none {
        block(
          width: 100%,
          height: 1.8em,
          fill: rgb( self.colors.primary ),
          place(
            left + horizon,
            text(
              fill: self.colors.neutral-lightest,
              weight: "bold",
              size: 1.3em,
              utils.call-or-display(self, self.store.title),
            ),
            dx: 1.5em,
          ),
        )
      },
      footer: self => {
        let cell(fill: none, it) = rect(
          width: 100%,
          height: 100%,
          inset: 1mm,
          outset: 0mm,
          fill: fill,
          stroke: none,
          std.align(horizon, text(fill: self.colors.neutral-lightest, it)),
        )
        grid(
          columns: self.store.footer-columns,
          rows: (1.5em, auto),
          cell(fill: self.colors.neutral-darkest, utils.call-or-display(
            self,
            self.store.footer-a,
          )),
          cell(fill: self.colors.neutral-darkest, utils.call-or-display(
            self,
            self.store.footer-b,
          )),
          cell(fill: self.colors.primary, utils.call-or-display(
            self,
            self.store.footer-c,
          )),
          cell(fill: self.colors.primary, utils.call-or-display(
            self,
            self.store.footer-d,
          )),
        )
      },
    ),
    ..args,
  )

  body
}
