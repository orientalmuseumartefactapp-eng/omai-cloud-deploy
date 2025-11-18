#import "@preview/wrap-it:0.1.1": wrap-content
#show link: underline

#let fig = [
  #figure(image("system_redesign.png", scaling: "smooth", fit: "contain"), caption: "Proposed architecture of system")
]

#let overview = [
  #heading(level: 5)[Legacy System Limitations and Possible Workarounds]
  Our client has made it clear to us that it will unfortunately not be possible for our team to have direct read access to either of the databases. They have however provided us with an XML-dump of all entries relevant to our project in the Local Museum database. This changes our approach very little, as we can use this XML-dump to mirror the museum database locally as well as in a production environment. We have also considered enabling our Museum clients to be able to update our mirror records via an admin dashboard so that we can dynamically recommend only artefacts that are on display. This does however have the drawback of adding another step to the museum's book-keeping operations, which they may not be keen on. It is important to highlight that in the case this approach is taken, being transparent with the user as to when the mirror was last updated will be very important from a trust perspective.
]

#let tech = [
  As a group, we have decided to use start with the following technology stack:

  #heading(level: 4)[Mobile Application/Client - *Flutter*]
  We chose *Flutter* due to it's robust support for high-performance cross-platform development, its opinionated approach to app development, and its outstanding documentation.

  The reason we are prioritising performance for our application is because our client's target audience is generally older people, hence we believe their mobile devices (in general) may be quite basic and not as performant.

  Our team have also considered alternative solutions/frameworks to developing this mobile app. Our 2 other options that we considered were deciding to either:

  - Write a responsive web-application and use web-views on Android and IOS
    - We decided against this as web-view poses problems in the form of reduced functionality (i.e. mainly camera functionality)
    - Web-view also doesn't offer the performance native applications give
    - Web-views is also more challenging to debug compared to native applications as it requires dealing simultaneously with mobile and web environments.

  - Opt to *React Native* instead of Flutter
    - *React Native* is more suitable for complex mobile apps with a longer timeline; for our (relatively) short development timeline it is unsuitable
    - *React Native* depends on a JavaScript Bridge to communicate with native components, affecting performance, whereas Dart compiles directly to the native platform for IOS and Android
    - We concluded that this framework is more suitable for commercial, large-scale mobile apps.
      - Since, in terms of functionality, our mobile app will be relatively simple - a commercial-grade solution, we decided, would be unrealistic and inapplicable for this project.
  #heading(level: 4)[API/Server - *Nest.js*]
  In choosing our technology stack for our back-end API, we had to decide on something with the following criteria:
  - Easy for teammates to learn and develop code with relatively fast
  - Easy to set up and does a lot of the heavy-lifting for project setup by default
  - Has many security features (e.g. rate limiting) out the box
  - Is exceptionally well documented with a healthy amount of guides and templates for reference
  - Has an opinionated development model, so as to minimize ambiguity during development
  Since many in our team, as a result of having taken Programming Black/Gold, have experience with JavaScript for back-end/API development, we narrowed our choices down to JavaScript/TypeScript frameworks. We were left with the following choices:
  - *Express.js*
    - #text(fill: green)[Pros]
      - Very minimal and light-weight
      - Team already has experience working with Express.js
      - Well supported and has a wide ecosystem of community supported packages
    - #text(fill: red)[Cons]
      - Lack of strong typing - can cause ambiguity as code-base grows
      - Lack of structure and convention - being unopinionated could cause misunderstandings within the team during development (deal breaker)
      - Lacks built-in features such as dependency injection and schema validation
  - *Fastify*
    - #text(fill: green)[Pros]
      - Supports strong typing - i.e. TypeScript
      - Is opinionated - has strict technical principles in the framework's development and tends to adhere to a plugin-per-feature model
      - Is incredibly high-performance
    - #text(fill: red)[Cons]
      - Smaller community - makes it harder to get support
      - Steeper learning curve than Express.js
      - Very little documentation/support on rate-limiting and other security features
  - *Nest.js*
    - #text(fill: green)[Pros]
      - Has built-in support and documentation for many security features (i.e. rate-limiting, helmet,)
      - Very opinionated and enforces a strict structure and conventions - strictly adheres to MVC (model-view-controller)
      - Enforces strong typing
      - Very easy to set up and create more modules in application - makes development
    - #text(fill: red)[Cons]
      - Steeper learning curve than both Express.js and Fastify
      - Has more overhead compared to frameworks like Express.js and Fastify


  Ultimately, we decided to go with Nest.js due to it's enterprise-level applicability and quick set-up time. We also agreed that having bells and whistles such as dependency injection, schema validation, automatic documentation generation, and security features out of the box or with very little configuration and setting-up very appealing.

  #heading(level: 4)[AI/ML models - to be determined and tested]
  The AI/ML models that will be built will interface with the API via exposing its own API endpoints to GET and POST data from the image recognition model and the recommender model. This approach decouples the development of the AI/ML models from the development of the API and the mobile app, making it easier to develop each of these components separately and concurrently.

  We have yet to determine the machine learning approach to take with the image classification and recommender models. As a part of our research, we have collected a small sample of our own data, i.e. images from the museum to test different methods of developing an image classification model. We are currently considering either using a pre-built model and training it on our data, or developing a model that takes a kNN (k Nearest-Neighbours) approach to determine which image is being classified.
]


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
  /*
    #heading(level: 3)[1.3.1 - Overview]
    #wrap-content(box(fig, inset: 0.25em))[
      Our system will be comprised of the following components:
      - the front-end mobile application
      - the application programming interface (API) responsible for controlling the flow of information within the system
      - two separate AI models - one which identifies the image being taken by the client and one which generates recommendations based on the image that is identified.
      - the database that is used by the Durham Collections website, as well as a local database that is stores data on the location in which the artefacts in display are located as well as data similar to that on the Durham Collections website
    ]
    #overview

    #heading(level: 3)[1.3.2 - Technologies to be Used]
    #tech

    #heading(level: 3)[1.3.3 - Existing Alternative Solutions and their Analyses]

    During our research for similar alternative solutions that could easily be adapted to the Oriental Museum's use-case, we came across the following paper on PubMed, documenting the development of a platform to be used for Herakleidon Museum in Greece. View the paper #link("https://pmc.ncbi.nlm.nih.gov/articles/PMC7256405/")[here].

    The reason this solution isn't appropriate for our use-case is because the system architecture is greatly different from our use-case. We unfortunately do not have access to an exhibit views database. As well as this, MuseLearn (the name of the platform for Herakleidon Museum) does not fit our requirement. The recommendations for artefacts in MuseLearn are generated using the user profile which gets updated during the user's time at the museum.

    What is however interesting about this paper is that it gives us a new method to approach training our image recognition model. This paper details using a Pose Estimation System to identify query images. We could use a similar approach, however we are limited by the lack of images we have and the infeasibility of taking videos of the 20,000 artefacts in the museum. Despite this, the approach is novel and we believe we can use this approach for a subset of artefacts currently on display for experimental purposes.
  */

  #heading(level: 3)[1.3.1 - System Design & Technical Details]
  #wrap-content(box(fig, inset: 0.25em))[
    - The RESTful API will be the main point of communication and synchronisation for the application.
    - Client-side (mobile application) will send images in their requests for recommendations to be generated - the database and AI API are never directly accessed by the client.
    - Recommendations and Image classifications will be generated by AI models and the results will be communicated to the main RESTful API by exposing their own private API endpoints that can only be queried by the main API.
    - The mirror of the Museum's Local database (containing location information) will be generated and maintained using a *NoSQL* database management system, namely, *MongoDB*. This choice was made due to the unstructured structure of the data.
  ]
  - The main RESTful API is to be built with *Nest.js* - an opinionated *NodeJS* framework with many built-in security features, dependency injection, and well-documented methods and practices for quick setup.
  - The mobile application (client-side) is to be built with *Flutter* - a mobile development framework that enables cross-platform development for Android, IOS, Web, and Desktop with native-level performance.
  - Although our training strategy for the AI models is not yet set in stone, we are considering taking a kNN approach to training the image recognition model or a pose estimation system like the one discussed below.
  - The machine learning approach that fits our requirement for the recommender model best, we believe, is a *Context-Aware Recommender System* model. This can be implemented using libraries and frameworks such as *CARSKit*, *DeepCARSKit*, and *scikit-learn*


  #heading(level: 3)[1.3.2 - Existing/Alternative Solutions]

  *Recommender System - #link("https://gorse.io/", [#text(fill: blue)[Gorse]])*

  Gorse is an open-source recommendation system written in Go. It is meant to be an easily integrable recommender system for various different systems. It automatically trains models to generate recommendations for users via simply importing items, users, and interaction data.

  #text(fill: green)[Pros:]
  - Easy to set up and configure - very easy to integrate with the rest of the application
  - Well documented ecosystem and built to scale. Architecture such that horizontal scaling is made very easy

  #text(fill: red)[Cons:]
  - Does not have support for context variables (such as location in the museum)
  - Requires data to be in a very specific structure - i.e. categories and labels, limiting our ability to use the data we have to its full extent
  - Does not support context-based non-personalized  item-to-item recommendations

  *Similar Project - #link("https://pmc.ncbi.nlm.nih.gov/articles/PMC7256405/", text(fill: blue)[The MuseLearn Platform])*

  The MuseLearn Platform is a project developed by the University of Patras (Greece) meant to enhance presentations of exhibits in Herakleidon Museum. MuseLearn is meant to be used as a guide platform, providing additional personalized multi-media content by detecting the exhibition with a pose estimation system and getting additional multi-media content via a recommendation system

  Although this system does not apply to our use case we think that the pose estimation system is a very innovative approach to the artefact detection and identification problem and we think we can make use of some of the ideas in the article to inform our decision making in training our artefact recognition model.

  #heading(level: 3)[1.3.3 - Existing Legacy Systems and Integration Requirements]
  A significant challenge faced at the beginning was getting access to the data stored by the museum in a way that can be easily kept up to date and processed for our purposes. The museum maintains 2 databases of artefacts --- one used by the Oriental Museum's online website, and one used locally in the museum. Both these databases, we were told, contain more or less the same data, however the local database has data as to which items are on display and where in the museum they're located. We are unfortunately unable to directly connect to these databases due to security concerns.

  As a work-around to this problem, the museum has provided us with an XML-dump of the local database, the information of which we will be parsing and storing in a *MongoDB* database ourselves. We will use this database to train our recommender model, and also have plans of providing a way for the client to update records in our mirror database so that we can have up-to-date recommendations made based on what is on display.
]

#system_description
