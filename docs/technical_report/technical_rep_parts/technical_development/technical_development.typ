#import "source_materials.typ": source_materials
#import "technical_description.typ": technical_description
#import "usability_and_ui.typ": usability_and_ui


#let technical_development = [
  // -----------------------------------------------------------------------------------------------------------------------------------------------
  // Percentage: 40%
  // -----------------------------------------------------------------------------------------------------------------------------------------------
  #set text(fill: rgb("#832e89"))
  #heading(level: 1)[2 - Source Materials]
  #set text(fill: rgb("#000000"))
  #source_materials
  #technical_development
  #usability_and_ui
]

#technical_development
