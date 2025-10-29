#import "./requirements_doc_parts/cover-page.typ": cover-page
#import "requirements_doc_parts/introduction/introduction.typ": introduction

#show: doc => page(
    // Page Format Settings
    paper: "a4",
    margin: (top: 2cm, bottom: 2cm, x: 2.5cm),
    numbering: "1"
)[
    #cover-page(
     title: "\nOriental Museum Image-based Recommender",
     authors: (
       "Anelise Sumar Congrains, xbfh46",
       "Emilia M.N. Sams, cmjm15",
       "Huseyin E. Ozden, tlcj35",
       "Karrison Thirrupathy, fkfz62",
       "Malina M. Wyszynska, lztx76",
     ), 
     date: "October 2025",
     version-no: "Version 0.0.1",
   )                                                   
    #pagebreak()
    #introduction
]
