#let behavioural_specification = [
  #heading(level: 2)[2.2 - Behavioural Requirements]
  #v(0.2cm)
  // -----------------------------------------------------------------------------------------------------------------------------------------------
  // Percentage: 20% (Max: 10 pages) (Recommended: 1 page per specification)
  // Provides a set of behavioural requirements that cover the core functionality of the solution 
  // Correctly implements the User Story approach to capture client requirements 
  // Faithfully models features and scenarios that are relevant to the User Story using valid Gherkin pseudocode 
  // Clearly links each feature to the overall objectives of the client and prioritises appropriately
  // -----------------------------------------------------------------------------------------------------------------------------------------------
  // Just start writing here
Following the client and stakeholder meetings described in Section 2.1, we translated the gathered requirements into behavioural specifications using a Behaviour-Driven Development (BDD) approach. Each feature is expressed as a User Story with Gherkin pseudocode that describes observable system behaviour. The scenarios include both expected and exceptional cases that could occur during museum use. Feature priorities are defined using the MoSCoW model.

=== Feature 1: Image Capture and Recognition
_User Story_:
As a visitor, I want to take a photo of an artefact so that the system can tell me what it is and show me related information.

```Gherkin
    BR1 : Feature: Image Capture and Recognition
        BR1.1: Scenario: Capturing an image of an artefact
            Given the user has opened our app
            And the device camera is available to be used by our app
            When the user clicks on the camera icon
            Then the app should open the camera interface
            And the app should allow the user to capture and upload an image of 
            the artefact

        BR1.2: Scenario: System identifies artefact with high confidence
            Given the user opens the app camera
            When they take a clear photo of an artefact
            Then the system should identify the arteffact from the database
            And display its name, image, and a short description
        BR1.3: Scenario: Multiple possible artefacts detected
            Given the user submits a photo
            When the system finds several matches with similar confidence scores
            Then the app should display the top three candidates
            And allow the user to select the correct one manually
        BR1.4: Scenario: Capturing another person accidentally
            Given the user has opened our app
            And the device camera is available to be used by our app
            When the user takes the photo
            And a person is detected in the frame
            Then our app should allow the user to retake the photo
            So only intended artefact images are uploaded
            And the user only uploads photos they wish to upload
    ```
==== Rationale & Priority:
This is the core behaviour of the app. Without successful identification, the rest of the system cannot function to fulfil the primary goal of our clients. Without successful identification, the rest of the system cannot function. It directly supports the project’s goal of demonstrating AI image recognition in a real-world setting.
 
==== Priority: Must Have.

=== Feature 2: Handling unrecognised or unclear images
_User Story_: As a visitor, I want the app to tell me if my photo cannot be recognised so I can retake it.
```Gherkin
    BR2: Feature: Handling unrecognised or unclear images
        BR2.1: Scenario: Low-confidence identification
             Given the user takes a photo
             When no match exceeds a 70% confidence threshold
             Then the system should display a message suggesting the user retake 
             the picture
       BR2.2: Scenario: Photo is unreadable due to poor lighting or blurriness
            Given the photo is too dark or blurry
            When the system fails to detect any artefact features
            Then the app should ask the user to adjust the photo and try again
```
==== Rationale & Priority:
This improves reliability and avoids user confusion when the classifier is uncertain. It adds transparency and helps maintain users' trust, though it’s not part of the minimum viable product’s core requirements. 
==== Priority: Should Have.

=== Feature 3: Recommendations for related artefacts
_User Story_: As a visitor, I want the system to recommend a few other artefacts similar to the one I scanned, so I can explore more of the museum.
```Gherkin
BR3: Feature: Related Artefact Recommendations
    BR3.1: Scenario: Generating recommendations
        Given the artefact has been identified
        When the system retrieves its metadata and image features
        Then it should display up to three recommended artefacts
        And order them by likelihood of visitor interest
    BR3.2: Scenario: No related artefacts available
        Given the artefact exists in the database
        When no similar items meet the similarity threshold
        Then the app should display a message explaining that no recommendations 
        were found
```

==== Rationale & Priority:
//Added some stuff from my part
This is the project’s defining functionality and directly addresses both clients’ objectives: AI demonstration and engagement. Furthermore, for the additional goal of education and increasing awareness of artificial intelligence and its potential benefits, this feature is essential in providing a live showcase on how it can be used to benefit the user’s life, increasing their knowledge and enriching their experience in a novel way.
==== Priority: Must Have.

=== Feature 4: AI Awareness Message
_User Story_: As a workshop facilitator, I want to encourage discussion surrounding artificial intelligence, so I want the app to aid me in this journey by informing users that this tool in the palm of their hands is in fact using a form of artificial intelligence.

```Gherkin
    BR4: Feature: AI Awareness and Transparency Message
        BR4.1: Scenario: Display AI awareness message at start-up
            Given the user opens the app
            When any screen is display
            Then a small message should appear stating that the image classification 
            tool utilises artificial intelligence
            And it should clearly state the recommendations were generated by AI
        BR4.2: Scenario: Message visible across the app
            Given the AI awareness message is part of the interface layout
            When the user navigates between different screens
            Then the message should remain visible
            And not interrupt any other interaction
    ```
    ==== Rationale & Priority:
    This feature is integral to supporting our client’s objective of encouraging discussion about artificial intelligence within her museum workshops. It must be taken into account that this feature is not important to our technical operation of the recommender system which we are developing, I still believe it is required for achieving the wider goals of this project. The focus on transparency and explicitly providing users with the knowledge that artificial intelligence was utilised, through the AI awareness message, aligns with Professor Warwick’s aim of prompting critical conversation and discussion on the wider role of AI in culture and in the workshop attendees’ lives. 
    ==== Priority: Should Have
=== Feature 5: Artefact Location Guidance
_User Story_: As a visitor, I want to know where in the museum the recommended artefacts are located, so I can find what I am interested in more easily.

    ```Gherkin
    BR5: Feature: Artefact Location Guidance
        BR5.1: Scenario: Showing artefact location
            Given the artefact is on display
            When the recommendation is shown
            Then the app should display the gallery or room name
            And, if available, a small map or written description of where 
            it can be found

        BR5.2: Scenario: Location data unavailable
            Given the artefact exists in the database
            When no valid location data is provided
            Then the app should display “location unavailable”
            And allow users to continue browsing other artefacts

        BR5.3: Scenario: Optional detailed navigation
            Given the artefact location is known
            When navigation functionality is implemented
            Then the app could offer step-by-step guidance or directional hints to 
            reach the artefact
    ```
==== Rationale & Priority:
Displaying location helps visitors orient themselves within the museum. The basic gallery-level location is essential, while the advanced navigation (e.g. route guidance) may be added later as a stretch goal.
==== Priority: Should Have (core display) / Could Have (advanced navigation).
 
 
 == Summary of Priorities
    #table(
        columns: 3,
        inset: 10pt,
        align: horizon,
        table.header(
            [*Feature*], [*Title*], [*Priority*],
        ),
        [1], [Artefact Identification], [Must Have],
        [2], [Recommendation Generation], [Must Have],
        [3], [AI Awareness Message], [Should Have],
        [4], [Location Display], [Should Have],
    ) 
 
 
 
 
  
  
 
  
  
  
  
  

  
  
  

  
  
  
  

  
  
 
  
  

  
  
  
  
  
  
  
  
  
  
  
  
  

  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  

  
  
  

  

  
  

  
  
  

  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  

  

 
 
 
 
 
 
 
 
  
]

#behavioural_specification
