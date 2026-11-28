#let day = datetime.today().display("[day padding:none]")
#let month = datetime.today().display("[month repr:long]")
#let year = datetime.today().display("[year repr:full]")

#let info(
  name: [Name],
  degree: [Degree(optional)],
  address: [Some address],
  office: [WEED---420],
  email: `john.doe@email.com`
) = {
  grid(
    columns: (1fr),
    align: bottom,
    v(0.5em),
    stack(dir: ttb, spacing: 0.5em,
      if( degree != none ){
        text( 12pt, smallcaps(name)+", "+smallcaps(degree) )
      }else{
        text( 12pt, smallcaps(name) )
      },
      smallcaps(address),
      text(12pt, style: "italic", "Office: ")+text(12pt, office),
      text(12pt, style: "italic", "Email Address: ")+
          text(12pt, email)
    )
  )
}

#let homework(
  title: "",
  class: none,
  code: none,
  section: none,
  institution: none,
  faculty: none,
  date: [#day #month #year],
  doc
) = {
  set page(
    paper: "a4",
    margin: ( x: 1in, y: 1.5in ),
    columns: 1,
    header-ascent: 0%,
    header: {
      v(10pt)
      place(
        center+horizon,
        stack(dir: ttb, spacing: 0.5em,
          text( 14pt, weight: "bold", class ),
          smallcaps(text( 12pt, weight: "semibold", code))+
                  text( 12pt, weight: "semibold", )[ --- ]+
                  text( 12pt, weight: "semibold", section ),
          text( 12pt, institution ),
          text( 12pt, faculty),v(0.5em),
          text( 12pt, date)
        ),
      )
      grid(
        columns: (1fr),
        align: center+horizon,
        line( length: 100%, stroke: 0.5pt ),
      )

      v(0.5em)
    },
    footer: {
      v(1em)
      info()
    },
    footer-descent: 0%
)
set par(
  justify: false,
  first-line-indent: 0em,
  spacing: 1em
)
set text(
  lang: "es",
  font: "Spectral",
  size: 12pt
)

v(15pt)
align( center, text( 24pt, title ) )

set heading(
  numbering: "1."
)
show heading: set text(20pt, weight: "semibold")

doc
}
