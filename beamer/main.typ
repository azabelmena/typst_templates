#import "./stargazer.typ" : *

#show: stargazer-theme.with(
  aspect-ratio: "4-3",
  config-common(
    new-section-slide-fn: none,
  ),
  config-info(
    title: [Quantum Error-Correction using Stabalizer Codes over Small Fields],
    author: [Alec S. Zabel-Mena],
    date: datetime.today().display("[day] [month repr:long] [year]"),
    institution: [Universidad de Puerto Rico, Río Piedras],
    logo: emoji.school,
  ),
  progress-bar: false,
)

#set text( font: "Spectral" )
#set heading( numbering: "1.1." )

#title-slide()

== Outline <touying:hidden>
#components.adaptive-columns(outline(title: none, indent: 1em))

= Background
== Coding Theory Background

#pause

#definition[
  Hi
]

#lemma[
  Another lemma
]

#theorem(name: [Euclid's Theorem])[
  There are infinitely many prime numbers!
]
#corollary[]

#pause

== Algebraic Geometry Codes

= Go-Up Codes

= Quantum Stabalizers Codes
== Hermitian and Trace-Hermitian Self-Orthogonal Codes
== Self-Orthogonal Hyperbolic Codes
