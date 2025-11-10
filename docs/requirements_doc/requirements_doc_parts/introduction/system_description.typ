#import "@preview/wrap-it:0.1.1": wrap-content

#let fig = figure(
    image("system_design.svg", width: 60%),
    caption: [
      Fig. 1.3.1.0
    ]
  )

#let overview = [
  Our system will be composed of 4 main components --- the front-end mobile application, the server-side API, the 2 databases provided by the client, and the AI models. One of the main points of concern for this project will be our source of data (i.e. the databases provided by the client), as this will be crucial in the development of our API and the training of our AI models.

  To clarify more on the databases --- we are provided access to 2 DBMS systems by the client, one of which supplies data to the DU Oriental Museum Website, and a legacy system, which goes by "AdLib", which contains, as we were told, more or less the same data as the website DB and the location data if that item is on display. Henceforth, the legacy AdLib DBMS will be referred to as *AdLibDBMS* and the website database will be referred to *WebDB*. The way we connect to these databases as well as their schema are yet to be clarified.

  See Figure 1.3.1.0 for a more fine-grained description of our system design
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
    - Pros
      - Very minimal and light-weight
      - Team already has experience working with Express.js
      - Well supported and has a wide ecosystem of community supported packages
    - Cons
      - Lack of strong typing - can cause ambiguity as code-base grows
      - Lack of structure and convention - being unopinionated could cause misunderstandings within the team during development (deal breaker)
      - Lacks built-in features such as dependency injection and schema validation
  - *Fastify*
    - Pros
      - Supports strong typing - i.e. TypeScript
      - Is opinionated - has strict technical principles in the framework's development and tends to adhere to a plugin-per-feature model
      - Is incredibly high-performance
    - Cons
      - Smaller community - makes it harder to get support
      - Steeper learning curve than Express.js
      - Very little documentation/support on rate-limiting and other security features
  - *Nest.js*
    - Pros
      - Has built-in support and documentation for many security features (i.e. rate-limiting, helmet,)
      - Very opinionated and enforces a strict structure and conventions - strictly adheres to MVC (model-view-controller)
      - Enforces strong typing
      - Very easy to set up and create more modules in application - makes development 
    - Cons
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
  #heading(level: 3)[1.3.1 - Overview]
  #wrap-content(fig, overview, align: bottom + right)
  
  
  #heading(level: 3)[1.3.2 - Technologies to be Used]
  #tech
]

#system_description
