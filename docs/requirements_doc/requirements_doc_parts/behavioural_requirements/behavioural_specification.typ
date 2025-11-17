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

#set text(font: "Ubuntu Mono")
BR1: #text(fill: orange)[Feature:] Image Capture and Recognition \

#h(0.8cm) BR1.1 #text(fill: blue)[Scenario:] Opening the camera from the home screen \
#h(2.0cm) #text(fill: blue)[Given] the user has opened our app \
#h(2.0cm) #text(fill: blue)[And] the device camera is available to be used by the app \
#h(2.0cm) #text(fill: blue)[When] the user taps the #text(fill: green)["Scan artefact"] button \
#h(2.0cm) #text(fill: blue)[Then] the app should open the camera view \
#h(2.0cm) #text(fill: blue)[And] the user should see a live camera preview \ \

#h(0.8cm) BR1.2 #text(fill: blue)[Scenario:] User exits the camera without taking a photo \
#h(2.0cm) #text(fill: blue)[Given] the camera interface is open \
#h(2.0cm) #text(fill: blue)[When] the user taps the “Back” button \
#h(2.0cm) #text(fill: blue)[Then] the app should return to the home screen \ \

#h(0.8cm) BR1.3: #text(fill: blue)[Scenario:] Capturing a photo of an artefact \
#h(2.0cm) #text(fill: blue)[Given] the camera view is open \
#h(2.0cm) #text(fill: blue)[And] the artefact is visible in the camera preview \
#h(2.0cm) #text(fill: blue)[When] the user clicks the capture button \
#h(2.0cm) #text(fill: blue)[Then] the app should capture the image \
#h(2.0cm) #text(fill: blue)[And] the app should display a preview of the captured image \
#h(2.0cm) #text(fill: blue)[And] the app should allow the user to either submit or retake the photo \ \

#h(0.8cm) BR1.4 #text(fill: blue)[Scenario]: Submitting the confirmed photo for identification \
#h(2.0cm) #text(fill: blue)[Given] the user has captured a photo \
#h(2.0cm) #text(fill: blue)[And] the photo preview is displayed \
#h(2.0cm) #text(fill: blue)[When] the user taps the "Submit photo" button \
#h(2.0cm) #text(fill: blue)[Then] the app should send the image to the identification service \
#h(2.0cm) #text(fill: blue)[And] the app should display a loading indicator \
    
#h(0.8cm) BR1.5 #text(fill: blue)[Scenario]: User chooses to retake the photo before submission \
#h(2.0cm) #text(fill: blue)[Given] the user has captured a photo \ 
#h(2.0cm) #text(fill: blue)[And] the photo preview is displayed \
#h(2.0cm) #text(fill: blue)[When] the user taps the "Retake photo" button \
#h(2.0cm) #text(fill: blue)[Then] the app should reopen the camera interface, so the correct artefact can be captured \ \
    
#h(0.8cm) BR1.6 #text(fill: blue)[Scenario]: Multiple possible artefacts detected \
#h(2.0cm) #text(fill: blue)[Given] the user has submitted a photo for identification \
#h(2.0cm) #text(fill: blue)[When] the system finds several matches with similar confidence scores \
#h(2.0cm) #text(fill: blue)[Then] the app should display the top three candidates \
#h(2.0cm) #text(fill: blue)[And] the app should allow the user to select the correct one manually \ \

#set text(font: "Times New Roman")


==== Rationale & Priority:
This feature is fundamental, because it provides the input that the entire recommender system depends on. The AI models can only identify artefacts and generate meaningful recommendations if they receive a clear and accurate image from the user. By adding a preview screen with “Submit photo” and “Retake photo” buttons as mentioned in BR1.4 and BR1.5, we make sure visitors can control what they upload. This is important because people often take the wrong photo accidentally or do not frame the artefact properly initially. Allowing them to retake the picture before it is sent to the identification service provides autonomy to the user and increases the accuracy of our data input. It therefore benefits the user as they will get higher quality recommendations as a result. 

 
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
This improves reliability and avoids user confusion when the classifier is uncertain. It adds transparency and helps maintain users' trust, though it’s not part of the minimum viable product’s core requirements. This links to Professor Cristea's goal on ensuring that we have a working minimum viable product, so instead of trying to process unclear images and potentially delivering incorrect results, by merely asking the user again, we can reduce that uncertainty and provide a working, and useful end result to the user while they are within the museum.
==== Priority: Should Have.

=== Feature 3: Recommendations for related artefacts
_User Story_: As a visitor, I want the app to recommend a few other artefacts similar to the one I scanned, so I can explore more of the museum based on what I like.

#set text(font: "Ubuntu Mono")
BR3: #text(fill: orange)[Feature:] Recommendations for Related Artefacts \
#h(0.8cm) BR3.1 #text(fill: blue)[Scenario:] Showing recommended artefacts after identification \
#h(2.0cm) #text(fill: blue)[Given] an artefact has been successfully identified \
#h(2.0cm) #text(fill: blue)[When] the system finds similar artefacts in the dataset \
#h(2.0cm) #text(fill: blue)[Then] the app should display up to three recommended artefacts \
#h(2.0cm) #text(fill: blue)[And] each recommendation should include the artefact’s name and image \
#h(2.0cm) #text(fill: blue)[And] the recommendations should be ordered by relevance \ \

#h(0.8cm) BR3.2 #text(fill: blue)[Scenario:] No related artefacts available \
#h(2.0cm) #text(fill: blue)[Given] an artefact has been successfully identified \
#h(2.0cm) #text(fill: blue)[When] no artefacts meet the similarity threshold \
#h(2.0cm) #text(fill: blue)[Then] the app should display a message explaining that no related artefacts were found \
#h(2.0cm) #text(fill: blue)[And] the app should allow the user to return to the home screen \ \


#h(0.8cm) BR3.3: #text(fill: blue)[Scenario:] User selects a recommended artefact for more details \
#h(2.0cm) #text(fill: blue)[Given] the app is displaying a list of recommended artefacts \
#h(2.0cm) #text(fill: blue)[When] the user taps on a recommended artefact \
#h(2.0cm) #text(fill: blue)[Then] the app should display a detailed view for that artefact \
#h(2.0cm) #text(fill: blue)[And] the detailed view should show its description and location information if available \ \


==== Rationale & Priority:
//Added some stuff from my part
Showing up to three relevant recommendations, as described in *BR3.1*, directly supports both clients’ aims of demonstrating AI in practice and increasing visitor engagement with the museum’s collection. This feature is core to our application, as the main purpose of identifying an artefact is to provide users with more recommendations for what to explore next. The additional behaviours in *BR3.2* and *BR3.3* ensure the feature remains clear and useful, even when no recommendations are available or when users want to learn more about a suggested artefact.

==== Priority: Must Have. \ \

=== Feature 4: AI Awareness Message
_User Story_: As a workshop participant, I want the app to clearly state that it uses artificial intelligence so that I can reflect on how AI influences the identification and recommendations.
#set text(font: "Ubuntu Mono")
BR4: #text(fill: orange)[Feature:] AI Awareness Message \
#h(0.8cm) BR4.1 #text(fill: blue)[Scenario:] Displaying an AI label when recommendations are shown \
#h(2.0cm) #text(fill: blue)[Given] the user is viewing recommended artefacts \
#h(2.0cm) #text(fill: blue)[When] the recommendations are displayed \
#h(2.0cm) #text(fill: blue)[Then] the app should show a small, non-intrusive label indicating that the recommendations were generated using AI \ \

#h(0.8cm) BR4.2 #text(fill: blue)[Scenario:] Providing more information through an information icon \
#h(2.0cm) #text(fill: blue)[Given] the AI label is visible on the recommendations screen \
#h(2.0cm) #text(fill: blue)[When] the user taps the information icon next to the label \
#h(2.0cm) #text(fill: blue)[Then] the app should display a brief explanation of how AI is used to identify artefacts and generate recommendations \ \
#h(2.0cm) #text(fill: blue)[And] the explanation should appear in a non-disruptive panel \ \

#h(0.8cm) BR4.3 #text(fill: blue)[Scenario:] Keeping AI information accessible without interrupting the user \
#h(2.0cm) #text(fill: blue)[Given] the user navigates away from the recommendations screen \
#h(2.0cm) #text(fill: blue)[When] they view other parts of the app \
#h(2.0cm) #text(fill: blue)[Then] the AI label should only appear on screens that display AI-generated results \ \
#h(2.0cm) #text(fill: blue)[And] the information panel should remain accessible through the same info icon wherever the label appears \ \


==== Rationale & Priority:
This feature is important for supporting our client’s objective of encouraging discussion about artificial intelligence within her museum workshops. It must be taken into account that this feature is not important to our technical operation of the recommender system, which we are developing, but I still believe it is useful for achieving the wider goals of this project. With the use of a subtle label, as mentioned in BR4.1, and a clickable information icon, as eluded to in BR4.2, it emphasises our focus on transparency and explicitly provides users with the knowledge that artificial intelligence was utilised. Furthermore, this aligns with Professor Warwick’s aim of critical conversation and discussion on the wider role of AI in culture and in the workshop attendees’ lives.
==== Priority: Should Have. \ \

=== Feature 5: Artefact Location Guidance
_User Story_: As a visitor, I want to know where the recommended artefacts are located so that I can find them in the museum.

BR5: #text(fill: orange)[Feature:] Artefact Location Guidance \
#h(0.8cm) BR5.1 #text(fill: blue)[Scenario:] Displaying basic location information \
#h(2.0cm) #text(fill: blue)[Given] a recommended artefact is on display \
#h(2.0cm) #text(fill: blue)[And] valid display location data is available \
#h(2.0cm) #text(fill: blue)[When] the user views the artefact’s details \
#h(2.0cm) #text(fill: blue)[Then] the app should display the exhibition area that it's located in \ \

#h(0.8cm) BR5.2 #text(fill: blue)[Scenario:] Location data is unavailable \
#h(2.0cm) #text(fill: blue)[Given] the artefact exists in the museum’s collection \
#h(2.0cm) #text(fill: blue)[And] there is no valid location data for that artefac \
#h(2.0cm) #text(fill: blue)[When] the user views the artefact’s details \
#h(2.0cm) #text(fill: blue)[Then] the app should display a message saying “Location unavailable” \
#h(2.0cm) #text(fill: blue)[And] the app should allow the user to continue browsing other artefacts \ \

==== Rationale & Priority:
By displaying location, we can add another dimension to our app. One of the aims of our applications is to maximise the time users spend in the museum interacting with the artefacts. By directly guiding them to the locations of these artefacts, as mentioned in BR5.1, we can increase the time they spend in the museum, learning and interacting with AI. This again encourages conversations about the benefits of AI experienced by users, thereby helping our client, Professor Warwick, show her attendees the visible effects of AI, rather than merely informing them about it. \ \ Providing location information about each recommended artefact supports one of the main goals of the application, which is helping visitors navigate the museum more effectively and encouraging them to explore artefacts that match their interests. Showing the gallery or room where an artefact is located, as stated in BR5.1, makes the recommendations more actionable and increases the likelihood that visitors will continue engaging with the museum’s collection.
==== Priority: Should Have \ \

=== Feature 6: Off-Display Artefact Handling
_User Story_: As a visitor, I want the app to tell me when a recommended artefact is not currently on display, so I know I cannot see it in person.

```Gherkin
BR6: Feature: Off-Display Artefact Handling
    BR6.1: Scenario: Recommended artefact in storage
        Given the system selects related artefacts
        When one of them is marked as “not on display”
        Then the app should show its image and details
        And clearly state that it is not currently visible in the museum

    BR6.2: Scenario: All recommended artefacts on display
        Given the system generates recommendations
        When all are viewable
        Then the app should simply display their names and locations normally

```
==== Rationale & Priority:
This prevents confusion from the user's perspective when an artefact cannot be found on site, however it does rely on the regularity and accuracy of database updates. This links into Professor Cristea's requirement of wanting a working image-recommender system since we cannot recommend an object that is not there. Furthermore, trust is a key part of an application. Some users may be skeptical about AI, an issue Professor Warwick is tackling through her workshops; she is attempting to delve into the reasons why this stigma of AI exists, especially amongst certain demographics. Therefore, by being transparent, and alerting the user that the product is currently not available, they are able to gain trust in our application, and potentially also begin to feel changing opinions on the field of artificial intelligence.
==== Priority: Should Have

=== Feature 7: System Reliability and Data Updates
_User Story_: As a developer or museum staff member, I want the system to stay synchronised with the museum’s public database, so the artefact information and display statuses remain accurate.

```Gherkin

BR7: Feature: System Reliability and Data Updates
  BR8.1: Scenario: Regular database synchronisation
    Given the museum database is updated daily
    When updates occur
    Then the app should automatically refresh its artefact information
   BR7.2: Scenario: Temporary data access failure
        Given the museum’s API is unavailable
        When the app cannot retrieve data
        Then it should display the most recent cached data
        And notify the user that live updates are temporarily unavailable

```

==== Rationale & Priority:
We wish to ensure that the data displayed to visitors is correct so reducing and preventing inconsistencies between the app and the museum's internal database is imperative. This will be done utilising the regular database synchronisation between the Adlib and inspire databases. This links to Professor Cristea's goal of having a working, and usable minimum viable product, and for it to be automated and still be used after we have finished developing, we have to find ways to automate this process. Therefore, by using the regular update mechanism, we can also ensure that our application is up to date with the current state of the museum.
==== Priority: Could Have
// Text colour: Change `Could Have` to different colour
 
== Summary of Priorities
#set table(
    stroke: 0.2pt,
    fill: (x, y) =>
        if y == 0 { rgb("#832e89") },
    inset: (right: 1.5em),
)
// #show table.header(
//     fill:  rgb("#832e89")
// )
#show table.cell: it => {
    if it.y == 0 {
        set text(white)
        strong(it)
    } else{
        it
    }
}
    #set align(center)
    #table(
        columns: 3,
        inset: 10pt,
        align: horizon,
        table.header(
            [*Feature*], [*Title*], [*Priority*],
        ),
        [1], [Image Capture], [Must Have],
        [2], [Artefact Identification], [Must Have],
        [3], [Recommendation Generation], [Must Have],
        [4], [Educational AI Awareness Message], [Should Have],
        [5], [Location Display], [Should Have],
        [6],  [Advanced Navigation], [Could Have],
        [7], [Off-Display Artefact Handling], [Should Have],
        [8], [Feedback-loop Training], [Could Have],


    ) 
    #set align(left)
 
  
]

#behavioural_specification
