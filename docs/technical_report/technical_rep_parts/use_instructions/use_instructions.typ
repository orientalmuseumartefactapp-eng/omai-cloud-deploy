#import "installation.typ": installation
#import "deployment.typ": deployment
#import "launching.typ": launching
#import "troubleshooting.typ": troubleshooting


#let use_instructions = [
  // -----------------------------------------------------------------------------------------------------------------------------------------------
  // Percentage: 40%
  // -----------------------------------------------------------------------------------------------------------------------------------------------
  #set text(fill: rgb("#832e89"))
  #heading(level: 1)[3 - Use Instructions]
  #set text(fill: rgb("#000000"))
  #source_materials
  #technical_development
  #launching
  #troubleshooting
]

#use_instructions

