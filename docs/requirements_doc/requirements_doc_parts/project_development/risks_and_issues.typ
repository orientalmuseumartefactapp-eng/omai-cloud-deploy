#let risks_and_issues = [
  #heading(level: 2)[3.1 - Risks and Issues]
  #v(0.2cm)
  // -----------------------------------------------------------------------------------------------------------------------------------------------
  // Percentage: 10% (1 page)
  // Describes a clearly and carefully considered risk assessment
  // Provides a clear and plausible prioritisation of risks identified
  // Offers a plausible and relevant mitigation strategy for the risks identified
  // -----------------------------------------------------------------------------------------------------------------------------------------------
  #heading(level: 3)[#link("https://github.com/DurhamARC/OrientARC")[OrientARC]]
  #v(-22pt)
  #block(inset: 2em, spacing: 0.65em)[

type Risk = {
  id: number;
  category: string;
  description: string;
  likelihood: number; // 1 = rare, 5 = almost certain
  impact: number;     // 1 = negligible, 5 = critical
  riskScore: number;
  mitigation: string;
};

const risks: Risk[] = [
  {
    id: 1,
    category: "Data Quality & Bias",
    description: "Training data may be incomplete or biased, leading to inaccurate exhibit recommendations or misclassification of artifacts.",
    likelihood: 4,
    impact: 5,
    riskScore: 20,
    mitigation:
  },
  {
    id: 2,
    category: "Technical Integration",
    description: "Compatibility issues between the ML system and the museum’s database could delay deployment or cause data loss.",
    likelihood: 3,
    impact: 4,
    riskScore: 12,
    mitigation: 
  },
  {
    id: 3,
    category: "Ethical & Privacy Concerns",
    description: "The system may collect personal visitor data (e.g., location tracking) raising compliance and reputational risks.",
    likelihood: 3,
    impact: 5,
    riskScore: 15,
    mitigation: "Apply data minimisation principles; anonymise visitor data at source."
  },
  {
    id: 4,
    category: "Team Skill Gaps",
    description: "Limited ML expertise within the project team may slow model development or lead to poor performance.",
    likelihood: 4,
    impact: 3,
    riskScore: 12,
    mitigation:
  },
  {
    id: 5,
    category: "Model Drift & Maintenance",
    description: "Over time, the model may lose accuracy as visitor behaviours or exhibits change.",
    likelihood: 3,
    impact: 4,
    riskScore: 12,
    mitigation: 
  },
  {
    id: 6,
    category: "Stakeholder Misalignment",
    description: "Differences between client expectations (curation-oriented) and developer focus (technical performance) could lead to dissatisfaction.",
    likelihood: 3,
    impact: 4,
    riskScore: 12,
    mitigation:
  }
];

/**
 * Sort and display risks by priority (highest risk score first)
 */
const prioritisedRisks = risks.sort((a, b) => b.riskScore - a.riskScore);

console.table(prioritisedRisks);
  ]
]

#risks_and_issues
