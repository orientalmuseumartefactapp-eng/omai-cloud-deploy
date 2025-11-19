#let risks_and_issues = [
  #heading(level: 2)[3.1 - Risks and Issues]
  #v(0.2cm)
  // -----------------------------------------------------------------------------------------------------------------------------------------------
  // Percentage: 10% (1 page)
  // Describes a clearly and carefully considered risk assessment
  // Provides a clear and plausible prioritisation of risks identified
  // Offers a plausible and relevant mitigation strategy for the risks identified
  // -----------------------------------------------------------------------------------------------------------------------------------------------
  #heading(level: 4)[Data Quality & Bias (R1)]
  _Likelihood: 4; Impact: 5; Score 20_

  Description: Training data may be incomplete or biased, leading to inaccurate exhibit recommendations or misclassification of artefacts.

  Mitigation: *Perform extensive data auditing and cleansing* before model training. Implement *fairness metrics* and *bias detection tools* (e.g., using AIF360) to monitor and adjust model outputs, and use *data augmentation* techniques to balance underrepresented categories.

  _New Likelihood: 2; New Impact: 3; New Score: 6_ \
  #heading(level: 4)[Technical Integration (R2)]
  _Likelihood: 3; Impact: 4; Score 12_

  Description: Compatibility issues between the ML system and the museum’s database could delay deployment or cause data loss.

  Mitigation: Establish a *clear API and data contract* with the museum's database team early in the project. Develop *integration tests and a staging environment* that precisely mimics the production database setup to identify and fix issues before deployment.

  _New Likelihood: 1; New Impact: 2; New Score: 2_ \
  #heading(level: 4)[Ethical & Privacy Concerns (R3)]
  _Likelihood: 3; Impact: 5; Score: 15_

  Description: The system may collect personal visitor data (e.g., location tracking) raising compliance and reputational risks.

  Mitigation: Implement a *"privacy-by-design"* approach. *Minimize data collection* to only what is strictly necessary (e.g., use aggregated or anonymized data, utilising the K-anonymity model). Ensure *explicit user consent* is obtained for any tracking and *strictly adhere to GDPR/data protection regulations.*

  _New Likelihood: 1; New Impact: 2; New Score: 2_ \
  #heading(level: 4)[Team Skill Gaps (R4)]
  _Likelihood: 4; Impact: 3; Score: 12_

  Description: Limited ML expertise within the project team may slow model development or lead to poor performance.

  Mitigation: Invest in *targeted external consultation or upskilling workshops* for the team on specific ML techniques (e.g., recommender systems). *Prioritise the use of established, well-documented ML frameworks* (like scikit-learn or TensorFlow Lite) for faster development and easier maintenance.

  _New Likelihood: 2; New Impact: 2; New Score: 4_ \
  #heading(level: 4)[Model Drift & Maintenance (R5)]
  _Likelihood: 3; Impact: 4; Score: 12_

  Description: Over time, the model may lose accuracy as visitor behaviours or exhibits change.

  Mitigation: Implement an *automated monitoring system* for model performance metrics (e.g., recommendation accuracy) in production. Schedule *regular model retraining* (e.g., monthly) using the latest data, and set up a *clear rollback plan* in case a new model version performs poorly.

  _New Likelihood: 2; New Impact: 2; New Score: 4_ \
  #heading(level: 4)[Stakeholder Misalignment (R6)]
  _Likelihood: 3; Impact: 4; Score: 12_

  Description: Differences between client expectations (curation-oriented) and developer focus (technical performance) could lead to dissatisfaction.

  Mitigation: *Establish clear, measurable, and mutually agreed-upon "success metrics"* that blend technical performance (accuracy) with curatorial goals (e.g., exhibit diversity). Conduct *weekly demo and feedback sessions* with key stakeholders to ensure continuous alignment.

  _New Likelihood: 1; New Impact: 1; New Score: 1_

  #pagebreak()

  The following risk matrix can be used to visualise the various risks described above.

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
    [Certain (5)], [], [], [], [], [],
    [Likely (4)], [], [], [R4], [], [ R1 ],
    [Possible (3)], [], [], [], [ R2, R5, R6 ], [R3],
    [Unlikely (2)], [], [R4', R5'], [R1'], [], [],
    [Rare (1)], [R6'], [R2', R3'], [], [], [],
    fill: (x, y) => if (x == 5) and (y == 2) {
      rgb("#8b0000")
    } else if (x == y - 1 or x - y + 1 == 1) and x > 0 and y > 1 {
      yellow
    } else if (x < y) and x > 0 and y > 1 {
      green
    } else if (x > 0) and (y > 1) { red },
  )
]

#risks_and_issues
