#import "./requirements_doc_parts/cover-page.typ": cover-page
#import "requirements_doc_parts/introduction/introduction.typ": introduction
#import "requirements_doc_parts/behavioural_requirements/behavioural_requirements.typ": behavioural_requirements
#import "requirements_doc_parts/project_development/project_development.typ": project_development

#show: doc => page(
    // Page Format Settings
    paper: "a4",
    margin: (top: 2cm, bottom: 2cm, x: 2.5cm),
    numbering: none
)[
    #cover-page(
     title: "\nOriental Museum Image-based Recommender",
     authors: (
       "Anelise Sumar Congrains, xbfh46",
       "Emilia M.N. Sams, cmjm15",
       "Huseyin E. Ozden, tlcj35",
       "Karrison Thirrupathy, fkfz62",
       "Malina M. Wyszynska, lztx76",
       "Yuvraj Gill, nmwc44"
     ), 
     date: "November 2025",
     version-no: "Version 0.0.2",
    )             
    #pagebreak()
    #outline() // Contents page
    #set page(numbering: "1")
    #counter(page).update(1) 
    #introduction
    #behavioural_requirements
    #project_development
]
