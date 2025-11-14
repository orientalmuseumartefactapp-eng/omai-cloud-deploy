#import "risks_and_issues.typ": risks_and_issues
#import "development_approach.typ": development_approach
#import "project_schedule.typ": project_schedule


#let project_development = [
  // -----------------------------------------------------------------------------------------------------------------------------------------------
  // Percentage: 30%
  // -----------------------------------------------------------------------------------------------------------------------------------------------
  #set text(fill: rgb("#832e89"))
  #heading(level: 1)[3 - Project Development]
  #set text(fill: rgb("#000000"))
  #risks_and_issues
  #development_approach
  #project_schedule
]

#project_development

