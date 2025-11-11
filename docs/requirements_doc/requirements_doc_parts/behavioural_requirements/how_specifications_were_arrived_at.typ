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

==  2.1.1 Overview
To gather the requirements for this project, we had to acknowledge the differing points of focus of each of our two clients. Both share the same overall goal of developing our image-based recommendation software, but within that process they had different priorities which we had to recognise. Professor Cristea, being a Computer Science professor, had her main goal of utilising novel ways of artificial intelligence to build our recommender model, whereas Professor Warwick, being a Digital Humanities professor, wished to use our software as the platform to encourage discussion about artificial intelligence in her workshops and among museum visitors.

== 2.1.2 Information Gathering Process
Before the first meeting we prepared a plethora of points to discuss with each stakeholder. We did this to gain greater clarity over our clients' ideal vision and be able to cooperate with them in order to transform their idea into a functioning reality, through the implementation of structured requirements. 

To understand both the clients’ expectations and the users’ needs, we split our information gathering into two main parts: client side and user side.

==== Client side:
We first contacted both clients by email in mid-October to confirm access to data and meeting times. During the meeting on 22 October, which also included Dr Samantha Finnigan from ARC, Helen Armstrong, the database manager at the Oriental Museum, and Alin, the student who built a previous prototype of an image classifier, we discussed practical and technical requirements. We asked about database access, data formats, database update frequency, which artefacts are on display, and what information could be safely shown to the public. Helen explained that Adlib and Discover are separate systems that sync roughly every 24 hours and that Adlib contains some confidential fields like storage locations. From this we learned that we could not access Adlib directly, therefore we planned to use the public Discover API and explore, with the museum, the possibility of receiving regular updates about any changes to object locations.

We also enquired about how the museum defines “related” artefacts. The clients informed us that there are no strict rules to define similarity and provided us the autonomy to make these decisions, which gives us freedom to experiment with visual and metadata-based recommendations. We noted that some data fields are inconsistent or missing, which affects how we can train models and display results. 

During this discussion, we noticed one of our clients, Professor Warwick, was particularly passionate about promoting conversations about artificial intelligence within her workshops. She desired this tool to not only recommend artifacts within the museum but also act as a catalyst in creating conversations regarding the presence and impact of artificial intelligence in everyday lives, and what change, whether beneficial or detrimental in the eyes of the discussee, it has resulted in. 

To support this goal and deepen reflection, we came up with an idea to potentially incorporate an AI awareness message within the user interface. The purpose of this feature is to explicitly inform users that they are using a form of artificial intelligence, namely image classification, when they are using our product. Therefore, through our transparency, we wish to encourage users to reflect on the role of artificial intelligence in the museum’s and the wider world’s experiences. This feature seeks to  benefit our client’s educational goals and provides an opportunity for them to gather the thoughts of the workshop participants and stimulate critical discussion in her workshops.

==== User Side:
Since our primary user base are the visitors of the Oriental Museum and attendees of Museum workshops, we decided that we also needed to collect user-focused requirements. To achieve this, we organised a team visit to the Oriental Museum on November 12th, where we observed how visitors interacted with exhibits and conducted a short survey (around 50 responses). This helped us better understand usability and it guided our future interface design, tying in one of our crucial goals which is ensuring that we provide users with an intuitive and accessible user interface. Moreover,  asking visitors to name a few artefacts they liked the most gave us a clearer idea of what makes objects feel “connected” from a user’s perspective. From this, we learned which features (such as colour, material, shape, or cultural theme) could be most useful when building our recommendation logic and deciding how the system links artefacts together.

== 2.1.3 Developing and Prioritising Requirements
After the meeting on the 22nd October, we held an internal group session on 10 November to organise all the information. We discussed each point raised by the clients and turned them into short “user stories” written from various perspectives like the visitor’s point of view (for example: “As a visitor, I want to take a photo of an artefact so that the system can tell me what it is.”). Interpreting their points in this manner,  aided us in aligning our thinking with user behaviours rather than the discrete nature of features, which then supported us when writing them into Gherkin scenarios, which are short “Given-When-Then” descriptions that can later be tested.
To clarify our order or priorities, we utilised the MoSCoW method. Following our clients’ advice, we agreed to start with a primitive but working application before adding greater complexity. The first version should only identify an artefact, and provide relevant recommendations. Further versions can add optional features such as feedback forms to allow greater dynamism for Professor Warwick’s workshop sessions. Another feature that we consider important to add after our initial product has been created, is the use of location guidance to inform users where relevant artefacts may be located. In conclusion, our iterative approach gives us a stable base and ensures we always have a usable prototype.
With certain client requirements offering us a degree of flexibility, we agreed that, when there may be several design/functionality options, we will attempt to gather the opinions of the clients within our decision making process, before proceeding. This allows us to reach a mutuality between the client’s vision and our developmental process..
In conclusion, through these efforts, we built a set of realistic, grounded requirements that combine the goals of both clients with the needs of the museum’s visitors, which when fulfiled should result in satisfied clients.



  

  

  
  
  
 
 
 
 
 
 
 
 
 
 
  
]
#how_specifications_were_arrived_at
