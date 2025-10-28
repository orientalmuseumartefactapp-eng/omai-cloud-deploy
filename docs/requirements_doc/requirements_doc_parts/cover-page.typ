#let cover-page(title: "", authors: (), group-number: 26, date: none, version-no: none) = [
  #align(center)[
    #v(2cm)
    #text(size: 24pt, weight: "bold")[Requirements Document for\n #title]
    #v(0.5cm)
    #for author in authors [
      #text(size: 12pt)[#author]
      #v(0.3cm)
    ]
    #if group-number != none [
        #v(0.5cm)
        #text(size: 11pt)[Group #group-number]
    ]
    #v(1.5cm)
    #if date != none [
      #text(size: 11pt, style: "italic")[#date]
    ]
    #v(1.5cm)
    #if version-no != none [
        #text(size: 11pt, style: "italic")[#version-no]
    ]
  ]
]















