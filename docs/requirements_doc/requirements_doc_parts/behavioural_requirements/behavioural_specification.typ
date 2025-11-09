#let behavioural_specification = [
  #heading(level: 2)[2.2 - Behavioural Specification]
  #v(0.2cm)
  // -----------------------------------------------------------------------------------------------------------------------------------------------
  // Percentage: 20% (Max: 10 pages) (Recommended: 1 page per specification)
  // Provides a set of behavioural requirements that cover the core functionality of the solution 
  // Correctly implements the User Story approach to capture client requirements 
  // Faithfully models features and scenarios that are relevant to the User Story using valid Gherkin pseudocode 
  // Clearly links each feature to the overall objectives of the client and prioritises appropriately
  // -----------------------------------------------------------------------------------------------------------------------------------------------
  // Just start writing here
  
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
	Then a message should appear informing the user thet artificial intelligence, and more specifically image classification has been used to retrieve these recommendations for the user

    ```
  This feature is integral to supporting our client’s objective of encouraging discussion about artificial intelligence within her museum workshops. It must be taken into account that this feature is not important to our technical operation of the recommender system which we are developing, I still believe it is required for achieving the wider goals of this project. The focus on transparency and explicitly providing users with the knowledge that artificial intelligence was utilised, through the AI awareness message, aligns with Professor Warwick’s aim of prompting critical conversation and discussion on the wider role of AI in culture and in the workshop attendees’ lives. As a result, this feature should be prioritised as a Must feature, since it is important for our client’s wider aims of this project, even if our product can function technically without this feature.
 
 
 
 
 
 
 
 
 
  
]

#behavioural_specification
