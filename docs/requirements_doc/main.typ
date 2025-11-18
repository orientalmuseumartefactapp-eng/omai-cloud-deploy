#import "./requirements_doc_parts/cover-page.typ": cover-page
#import "requirements_doc_parts/introduction/introduction.typ": introduction
#import "requirements_doc_parts/behavioural_requirements/behavioural_requirements.typ": behavioural_requirements
#import "requirements_doc_parts/project_development/project_development.typ": project_development

#show: doc => page(
  // Page Format Settings
  paper: "a4",
  margin: (bottom: 2cm, x: 2.5cm),
  numbering: none,
  header: align(center, box([
    #move(dy: 10pt)[
        #figure(image("du.svg", width: 11em, fit: "cover"))]
])),
)[
  #cover-page(
    title: "\nOriental Museum Image-based Recommender",
    authors: (
      "Anelise Sumar Congrains, xbfh46",
      "Emilia M.N. Sams, cmjm15",
      "Huseyin E. Ozden, tlcj35",
      "Karrison Thirrupathy, fkfz62",
      "Malina M. Wyszynska, lztx76",
      "Yuvraj Gill, nmwc44",
    ),
    date: "November 2025",
    version-no: "Version 0.0.2",
  )
  #pagebreak()
  #show outline.entry.where(
        level: 1
    ): set block(above: 1.2em, below: 0.5em) 
  #show outline.entry.where(
        level: 1
    ): set text(size: 14pt)

  #outline(depth: 3) // Contents page
  #set page(numbering: "1")
  #counter(page).update(1)
  #introduction
  #behavioural_requirements
  #project_development
]
