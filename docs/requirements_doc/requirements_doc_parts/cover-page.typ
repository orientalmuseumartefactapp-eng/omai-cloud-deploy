#let cover-page(title: "", authors: (), group-number: 26, date: none, version-no: none) = [
  #let authors = (
    "Anelise Sumar Congrains, xbfh46",
      "Emilia M.N. Sams, cmjm15",
      "Huseyin E. Ozden, tlcj35",
      "Karrison Thirrupathy, fkfz62",
      "Malina M. Wyszynska, lztx76",
      "Yuvraj Gill, nmwc44",
      )
  
  #align(center)[
    #v(2cm)
    #text(size: 24pt, weight: "bold")[Requirements Document for \ Oriental Museum Image-based Recommender]
    #v(0.5cm)
    #for author in authors [
      #text(size: 12pt)[#author]
      #v(0.3cm)
    ]
        #v(0.5cm)
        #text(size: 11pt)[Group 26]
    #v(1.5cm)
      #text(size: 11pt, style: "italic")[#date]
  ]
]















