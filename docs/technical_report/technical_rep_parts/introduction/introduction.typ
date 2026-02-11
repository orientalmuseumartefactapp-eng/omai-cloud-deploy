#import "summary.typ": summary
#import "access.typ": access
#import "behavioural_req_status.typ": behavioural_req_status

#let introduction = [
  // -----------------------------------------------------------------------------------------------------------------------------------------------
  // Percentage: 20%
  // -----------------------------------------------------------------------------------------------------------------------------------------------
  #set text(fill: rgb("#832e89"))
  #heading(level: 1)[1 - Introduction]
  #set text(fill: rgb("#000000"))
  #summary
  #access
  #behavioural_req_status
]

#introduction
