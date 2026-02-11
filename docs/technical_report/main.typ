#import "technical_rep_parts/introduction/introduction.typ" : introduction
#import "technical_rep_parts/technical_development/technical_development.typ": technical_development
#import "technical_rep_parts/use_instructions/use_instructions.typ" : use_instructions
#import "technical_rep_parts/maintenance_and_implications/maintenance_and_implications.typ" : maintenance_and_implications


#set rect(
  width: 100%,
  height: 100%,
  inset: 4pt,
)
#show: doc => page(
  // Page Format Settings
  paper: "a4",
  margin: (bottom: 20mm, top: 20mm),
  numbering: none,
  header: context {
    let current = counter(page).get().at(0)

    if current > 1 [ // PAGES OF WRITING
      #align(right, box([
        #move(dy: 10pt)[
          #figure(image("du.svg", width: 9em, fit: "cover"))]
      ]))
    ] else [
      #align(center, box([
        #move(dy: 15pt)[
          #figure(image("du.svg", width: 11em, fit: "cover"))]]))
    ]
  },
)[
  #let authors = (
    "Emilia M.N. Sams, cmjm15",
    "Huseyin E. Ozden, tlcj35",
    "Karrison Thirrupathy, fkfz62",
    "Malina M. Wyszynska, lztx76",
    "Yuvraj Gill, nmwc44",
  )

  #align(center)[
    #v(0.7cm)
    #text(size: 24pt, weight: "bold")[Technical Report for \ Oriental Museum Image-based Recommender]
    #v(0.01cm)
    #for author in authors [
      #text(size: 12pt)[#author]
      #v(0.05cm)
    ]
    #v(0.06cm)
    #text(size: 11pt)[Group 26]
    #v(0.2cm)
    #text(size: 11pt, style: "italic")[Wednesday 11th February 2026]
  ]

  #show outline.entry.where(
    level: 1,
  ): set block(above: 0.7em, below: 0.3em)
  #show outline.entry.where(
    level: 1,
  ): set text(size: 12pt)
  #outline(depth: 3) // Contents page
  #set page(numbering: "1")
  #counter(page).update(1)

  #introduction
  #technical_development
  #use_instructions
  #maintenance_and_implications

]
