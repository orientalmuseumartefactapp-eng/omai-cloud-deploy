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
  */
  #heading(level: 3)[1.3.1 - Overview]
  Our system will be composed of 4 main components --- the front-end mobile application, the server-side API, the 2 databases provided by the client, and the AI models. One of the main points of concern for this project will be our source of data (i.e. the databases provided by the client), as this will be crucial in the development of our API and the training of our AI models.

  To clarify more on the databases --- we are provided access to 2 DBMS systems by the client, one of which supplies data to the DU Oriental Museum Website, and a legacy system, which goes by "AdLib", which contains, as we were told, more or less the same data as the website DB and the location data if that item is on display. Henceforth, the legacy AdLib DBMS will be referred to as *AdLibDBMS* and the website database will be referred to *WebDB*. The way we connect to these databases as well as their schema are yet to be clarified.
  
  
  #heading(level: 3)[1.3.2 - Technologies to be Used]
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
  #heading(level: 4)[API/Server]
  #heading(level: 4)[AI/ML models]
  To be discussed
]

#system_description
