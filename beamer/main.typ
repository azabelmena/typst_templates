#import "@preview/touying:0.8.0": *
#import "./stargazer.typ" : *

#import "@preview/theorion:0.6.0": *
#import cosmos.clouds: *

#show: stargazer-theme.with(
  aspect-ratio: "4-3",
  config-common( new-section-slide-fn: none ),
  config-info(
    title: [Your Title Here],
    author: [Author Names],
    date: datetime.today().display("[day] [month repr:long] [year]"),
    institution: [Institute],
    logo: emoji.school,
  ),
  progress-bar: false,
)

#set text( font: "Spectral" )
#set heading( numbering: "1.1." )

#title-slide()

== Outline <touying:hidden>
#components.adaptive-columns(outline(title: none, indent: 1em))

= Section 1
+ Hi #pause
+ Oogly Boogly
== Section 1.1.

= Section 2.
