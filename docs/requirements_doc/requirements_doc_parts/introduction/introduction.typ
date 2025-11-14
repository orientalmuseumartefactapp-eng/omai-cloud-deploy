#import "overview.typ": overview
#import "project_scope.typ": project_scope
#import "system_description.typ": system_description

#let introduction = [
  // -----------------------------------------------------------------------------------------------------------------------------------------------
  // Percentage: 20%
  // -----------------------------------------------------------------------------------------------------------------------------------------------
  #set text(fill: rgb("#832e89"))
  #heading(level: 1)[1 - Introduction]
  #set text(fill: rgb("#000000"))
  #overview
  #project_scope
  #system_description
]

#introduction
