#let system_description = [
  #heading(level: 2)[1.3 - System Description]
  #v(0.2cm)
  // -----------------------------------------------------------------------------------------------------------------------------------------------
  // Percentage: 10% (1 page)
  // Provides details of the system design, including relevant technical details
  // Provides evidence of research on existing or alternative solutions and why they might be appropriate or inappropriate in this case.
  // Identifies the advantages and disadvantages of these solutions, and any of their features which might be useful to the planned solution.
  // Provides a summary of any links with or integrations to existing systems used by the client or any other integration requirements demanded by the client.
  // -----------------------------------------------------------------------------------------------------------------------------------------------
  #heading(level: 3)[#link("https://github.com/DurhamARC/OrientARC")[OrientARC]]
  #v(-22pt)
  #block(inset: 2em, spacing: 0.65em)[
    #text(fill: rgb("#0AAF00"))[Advantages]
    #h(2em)
    #list(
      [Working Proof of Concept],
    )
  ]
  #v(-22pt)
  #block(inset: 2em, spacing: 0.65em)[
    #text(fill: rgb("#ff3131"))[Disadvantages]
    #h(2em)
    #list(
      [Web App - Mobile App preferred],
    )
  ]
]

#system_description
