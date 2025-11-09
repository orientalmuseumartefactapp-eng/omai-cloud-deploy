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
  User Story:
  As a workshop facilitator, I want to encourage discussion surrounding artificial intelligence, so I want the app to aid me in this journey by informing users that this tool in the palm of their hands is in fact using a form of artificial intelligence.
 
  ```Gherkin
    BR1: Feature: AI awareness message
            As a workshop facilitator
	    I want users to be aware that this app uses artificial intelligence
	    So this can encourage discussion about the role of artificial intelligence in our everyday lives

	BR1.1:  Scenario: Display AI information message at start-up
	        Given the user opens the app
	        Then a small message should appear stating that the image classification tool utilises artificial intelligence

	BR1.2: Scenario: Display AI information message when recommendations given
		Given a user uploads a photo and utilises the artefact recommendation service
	        When the app loads recommendation results
	        Then a message should appear informing the user that artificial intelligence, and more specifically image classification has been used to retrieve these recommendations for the user

    ```
  This feature is integral to supporting our client’s objective of encouraging discussion about artificial intelligence within her museum workshops. It must be taken into account that this feature is not important to our technical operation of the recommender system which we are developing, I still believe it is required for achieving the wider goals of this project. The focus on transparency and explicitly providing users with the knowledge that artificial intelligence was utilised, through the AI awareness message, aligns with Professor Warwick’s aim of prompting critical conversation and discussion on the wider role of AI in culture and in the workshop attendees’ lives. As a result, this feature should be prioritised as a Must feature, since it is important for our client’s wider aims of this project, even if our product can function technically without this feature.
 
    User Story: 
  As a museum visitor, I want to be able to take photos of interesting exhibits I see within the museum, so the system can analyse it and help me find related objects to learn more about.

  ```Gherkin
    BR2: Feature: Image Capture
            As a museum visitor
            I want to take a photo of the artefact using a phone
            So the app can find similar objects on display in the museum
            
            BR2.1: Scenario: Capturing an image of an artefact
                    Given the user has opened our app
                    And the device camera is available to be used by our app
                    When the user clicks on the camera icon
                    Then the app should open the camera interface
                    And the app should allow the user to capture and upload an image of 
                    the artefact

            BR2.2: Scenario: Capturing an unclear image
                    Given the user has opened our app
                    And the device camera is available to be used by our app
                    When the user takes a photo of an artefact
                    And the user uploads the photo
                    And the image is detected as unclear or blurry		
                    Then our app should prompt the user to retake the photo
                    So only clear images are uploaded for recommendation
            
            BR2.3: Scenario: Capturing another person accidentally
                    Given the user has opened our app
                    And the device camera is available to be used by our app
                    When the user takes the photo
                    And a person is detected in the frame
                    Then our app should allow the user to retake the photo
                    So only intended artefact images are uploaded
                    And the user only uploads photos they wish to upload
    ```

  This feature is assigned as a MUST since it is fundamental to the core concept of a recommender system. This is the input mechanism in which images are provided to the artificial intelligence models that classify images and find recommendations based on the input. Therefore, for the models to provide recommendations, they require clear input which is why we will offer users the ability to retake images and only upload images in which they wish to be uploaded to provide autonomy to the user and increase the accuracy of our data input, to therefore benefit the user as they will get higher quality recommendations as a result.
	
    User Story:

    As a museum visitor, I want the app to show me recommendations of similar artefacts after I take a photo so I can learn more about other interesting related artefacts.

    ```Gherkin
    BR3: Feature: Image Recommendation

            As a museum visitor
            I want to receive recommendations to similar artefacts
            So that I can learn more about related artefacts in the Oriental Museum

            BR3.1: Scenario: Generate and display recommendations
                    Given the user has uploaded a photo of the exhibit
                    When the backend processes the image and classifies it
                    Then the AI model finds recommendations
                    Then the app should display at least one visually or thematically similar image from the museum’s collection
            
            BR3.2: Scenario: Only similar objects found in the database are not on display
                    Given the user has uploaded a photo of the exhibit
                    When the backend processes the image and classifies it
                    Then the AI model finds recommendations
                    And all similar artefacts are currently identified as not on display
                    Then the app should recommend a thematically similar object on display
                    So the user can find a related artefact within the museum
                    
            BR3.3: Scenario: No visually similar objects are recommended
                    Given the user has uploaded a clear photo of the exhibit
                    When the backend processes the image and classifies it
                    And no visually similar objects are found in the database
                    Then the app should recommend a thematically similar object on display
    ```

    This feature is classified as a MUST since this is the core requirement that the clients have tasked us with. The primary goal of the clients is to build an image-recommender system and produce recommendations for other objects within the museum. Furthermore, for the additional goal of education and increasing awareness of artificial intelligence and its potential benefits, this feature is essential in providing a live showcase on how it can be used to benefit the user’s life, increasing their knowledge and enriching their experience in a novel way.

 
 
 
 
 
 
 
 
  
]

#behavioural_specification
