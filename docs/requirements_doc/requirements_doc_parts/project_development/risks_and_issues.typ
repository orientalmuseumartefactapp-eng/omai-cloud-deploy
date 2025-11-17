#let risks_and_issues = [
  #heading(level: 2)[3.1 - Risks and Issues]
  #v(0.2cm)
  // -----------------------------------------------------------------------------------------------------------------------------------------------
  // Percentage: 10% (1 page)
  // Describes a clearly and carefully considered risk assessment
  // Provides a clear and plausible prioritisation of risks identified
  // Offers a plausible and relevant mitigation strategy for the risks identified
  // -----------------------------------------------------------------------------------------------------------------------------------------------
  For our risk assessment, we will be using the following 5x5 risk matrix:

  #table(
    columns: (1fr, auto, auto, auto, auto, auto),
    align: (
      center,
      center,
      center,
      center,
      center,
      center,
    ),
    inset: 1em,
    table.header([], table.cell(colspan: 5, [Impact])),
    [Likelihood], [Insignificant (1)], [Minor (2)], [Moderate (3)], [Major (4)], [Critical (5)],
    [Certain (5)], [5], [10], [15], [20], [25],
    [Likely (4)], [4], [8], [12], [16], [20],
    [Possible (3)], [3], [6], [9], [12], [15],
    [Unlikely (2)], [2], [4], [6], [8], [10],
    [Rare (1)], [1], [2], [3], [4], [5],
    fill: (x, y) => if (x == 5) and (y == 2) {
      rgb("#8b0000")
    } else if (x == y - 1 or x - y + 1 == 1) and x > 0 and y > 1 {
      yellow
    } else if (x < y) and x > 0 and y > 1 {
      green
    } else if (x > 0) and (y > 1) { red },
  )

  #heading(level: 3)[#link("https://github.com/DurhamARC/OrientARC")[OrientARC]]

  #heading(level: 4)[Data Quality & Bias]
  _Likelihood: 4; Impact: 5_

  Description: Training data may be incomplete or biased, leading to inaccurate exhibit recommendations or misclassification of artifacts.

  Mitigation:

  _New Likelihood: ; New Impact:_

  #heading(level: 4)[Technical Integration]
  _Likelihood: 3; Impact: 4_

  Description: Compatibility issues between the ML system and the museum’s database could delay deployment or cause data loss.

  Mitigation:

  _New Likelihood: ; New Impact:_

  #heading(level: 4)[Ethical & Privacy Concerns]
  _Likelihood: 3; Impact: 5_

  Description: The system may collect personal visitor data (e.g., location tracking) raising compliance and reputational risks.

  Mitigation:

  _New Likelihood: ; New Impact:_

  #pagebreak()

  #heading(level: 4)[Team Skill Gaps]
  _Likelihood: 4; Impact: 3_

  Description: Limited ML expertise within the project team may slow model development or lead to poor performance.

  Mitigation:

  _New Likelihood: ; New Impact:_

  #heading(level: 4)[Model Drift & Maintenance]
  _Likelihood: 3; Impact: 4_

  Description: Over time, the model may lose accuracy as visitor behaviours or exhibits change.

  Mitigation:

  _New Likelihood: ; New Impact:_

  #heading(level: 4)[Stakeholder Misalignment]
  _Likelihood: 3; Impact: 4_

  Description: Differences between client expectations (curation-oriented) and developer focus (technical performance) could lead to dissatisfaction.

  Mitigation:

  _New Likelihood: ; New Impact:_
]

#risks_and_issues
