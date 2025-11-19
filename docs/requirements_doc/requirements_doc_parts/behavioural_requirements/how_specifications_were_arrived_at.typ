#let how_specifications_were_arrived_at = [
  #heading(level: 2)[2.1 - Requirements Elicitation]
  #v(0.2cm)
  // -----------------------------------------------------------------------------------------------------------------------------------------------
  // Percentage: 10% (1 page)
  // Describes activities that took place during the project, intended to elicit requirements
  // Clearly shows how efforts to understand the client’s requirements influenced the design of the specifications
  // Describes the process of gathering and validating User Stories, citing any relevant approaches or methodologies
  // Describes the process by which User Stories informed the preparation of Gherkin features, citing any relevant approaches or methodologies Accounts for any difficulties encountered in preparing the User Stories or the Gherkin pseudocode listing, and how they were overcome
  // -----------------------------------------------------------------------------------------------------------------------------------------------
  // Just start writing here

  === 2.1.1 Overview
  To gather the requirements for this project, we had to acknowledge the differing points of focus of each of our two clients. Both share the same overall goal of developing our image-based recommendation software, but within that process, they had different priorities which we had to recognise. Professor Cristea, being a Computer Science professor, had her main goal of utilising novel ways of artificial intelligence to build our recommender model, whereas Professor Warwick, being a Digital Humanities professor, wished to use our software as the platform to encourage discussion about artificial intelligence in her workshops and among museum visitors.

  === 2.1.2 Information Gathering Process
  Before the first meeting we prepared a plethora of points to discuss with each stakeholder. We did this to gain greater clarity over our clients' ideal vision and work alongside them in order to transform their idea into a functioning reality, through the implementation of structured requirements.

  To understand both the clients’ expectations and the users’ needs, we split our information gathering into two main parts: client side and user side.

  ==== Client side:
  We first contacted both clients by email in mid-October, leading to a meeting on 22nd October with them and key stakeholders also present: Dr Samantha Finnigan (ARC), Helen Armstrong (museum database manager), and Alin (creator of a previous image classifier prototype). We discussed practical and technical requirements. We asked about database access, data formats, database update frequency, which artefacts are on display, and what information can be safely shown to the public. Helen explained that Adlib and Discover are separate systems that sync roughly every 24 hours and that Adlib contains some confidential fields like storage locations. From this we learned that we could not access Adlib directly, therefore we planned to parse the XML data given to us, and then seek alternative strategies with the museum for real-time data.

  We also enquired about how the museum defines “related” artefacts. The clients informed us that there were no strict rules to define similarity and provided us the autonomy to make these decisions, which gives us the freedom to experiment with visual and metadata-based recommendations. We noted that some data fields are inconsistent or missing, which will affect how we can train models and display results.

  During this discussion, Professor Warwick's passing for promoting conversations about AI particularly stood out. To directly support her educational goal, we conceived the idea of an 'AI Awareness Message' within the UI to transparently inform users that they are interacting with AI and to encourage reflection of this. This feature seeks to benefit our client's educational goals and provides an opportunity for her to gather the thoughts of the workshop participants about this topic, and as a result to stimulate critical discussion within her workshops.

  ==== User Side:
  Since our primary user base are the visitors of the Oriental Museum and attendees of museum workshops, we decided that we also needed to collect user-focused requirements. To achieve this, we organised a team visit to the Oriental Museum on November 12th, where we observed how visitors interacted with exhibits and conducted a short survey. This helped us better understand usability and it guided our future interface design, tying in one of our crucial goals which is ensuring that we provide users with an intuitive and accessible user interface. Moreover,  asking visitors to name a few artefacts they liked the most gave us a clearer idea of what makes objects feel “connected” from a user’s perspective. From this, we learned which features (such as colour, material, shape, or cultural theme) could be most useful when building our recommendation logic and deciding how the system links artefacts together.

  === 2.1.3 Developing and Prioritising Requirements
  After the meeting on the 22nd October, we held an internal group session on 10th November. We discussed each point raised by the clients and turned them into short “user stories” written from various perspectives like the visitor’s point of view (for example: “As a visitor, I want to take a photo of an artefact so that the system can tell me what it is.”). Interpreting their points in this manner aided us in aligning our thinking with user behaviours rather than the discrete nature of features. This then supported us when writing them into Gherkin scenarios, which are short “Given-When-Then” descriptions that can later be translated into test cases.

  To clarify our order of priorities, we utilised the MoSCoW method. Following our clients’ advice, we agreed to focus on a primitive Minimum Viable Product(MVP) before adding further complexity. The first version should only identify an artefact, and provide relevant recommendations. In conclusion, our iterative approach gives us a stable base and ensures we always have a usable prototype.
  With certain client requirements offering us a degree of flexibility, we agreed that, when there may be several design/functionality options, we will attempt to gather the opinions of the clients within our decision making process, before proceeding. This allows us to reach a mutuality between the client’s vision and our developmental process.





















]
#how_specifications_were_arrived_at
