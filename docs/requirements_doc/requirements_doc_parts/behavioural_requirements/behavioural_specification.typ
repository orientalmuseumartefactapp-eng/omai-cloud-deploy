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
  As a museum visitor, I want to take a photo of an artefact so that the app can tell me what it is and show me information about it.

  #set text(font: "Ubuntu Mono")
  BR1: #text(fill: orange)[Feature:] Image Capture and Recognition \
  #h(0.8cm) BR1.1 #text(fill: rgb("#ff0fa3"))[Scenario:] Opening the camera from the home screen \
  #h(2.0cm) #text(fill: blue)[Given] the user has opened our app \
  #h(2.0cm) #text(fill: blue)[And] the device camera is available to be used by the app \
  #h(2.0cm) #text(fill: blue)[When] the user taps the #text(fill: green)["Scan artefact"] button \
  #h(2.0cm) #text(fill: blue)[Then] the app should open the camera view \
  #h(2.0cm) #text(fill: blue)[And] the user should see a live camera preview \

  #h(0.8cm) BR1.2 #text(fill: rgb("#ff0fa3"))[Scenario:] User exits the camera without taking a photo \
  #h(2.0cm) #text(fill: blue)[Given] the camera interface is open \
  #h(2.0cm) #text(fill: blue)[When] the user taps the #text(fill: green)[“Back”] button \
  #h(2.0cm) #text(fill: blue)[Then] the app should return to the home screen \

  #h(0.8cm) BR1.3 #text(fill: rgb("#ff0fa3"))[Scenario:] Capturing a photo of an artefact \
  #h(2.0cm) #text(fill: blue)[Given] the camera view is open \
  #h(2.0cm) #text(fill: blue)[And] the artefact is visible in the camera preview \
  #h(2.0cm) #text(fill: blue)[When] the user clicks the capture button \
  #h(2.0cm) #text(fill: blue)[Then] the app should capture the image \
  #h(2.0cm) #text(fill: blue)[And] the app should display a preview of the captured image \
  #h(2.0cm) #text(fill: blue)[And] the app should allow the user to either submit or retake the photo \

  #h(0.8cm) BR1.4 #text(fill: rgb("#ff0fa3"))[Scenario:] Submitting the confirmed photo for identification \
  #h(2.0cm) #text(fill: blue)[Given] the user has captured a photo \
  #h(2.0cm) #text(fill: blue)[And] the photo preview is displayed \
  #h(2.0cm) #text(fill: blue)[When] the user taps the #text(fill: green)["Submit photo"] button \
  #h(2.0cm) #text(fill: blue)[Then] the app should send the image to the identification service \
  #h(2.0cm) #text(fill: blue)[And] the app should display a loading indicator \

  #h(0.8cm) BR1.5 #text(fill: rgb("#ff0fa3"))[Scenario:] User chooses to retake the photo before submission \
  #h(2.0cm) #text(fill: blue)[Given] the user has captured a photo \
  #h(2.0cm) #text(fill: blue)[And] the photo preview is displayed \
  #h(2.0cm) #text(fill: blue)[When] the user taps the #text(fill: green)["Retake photo"] button
  #block(
    inset: (left: 2.0cm),
    spacing: 0.6em,
    text(fill: blue)[Then] + " the app should reopen the camera interface, so the correct artefact can be captured",
  )

  #h(0.8cm) BR1.6 #text(fill: rgb("#ff0fa3"))[Scenario:] Multiple possible artefacts detected \
  #h(2.0cm) #text(fill: blue)[Given] the user has submitted a photo for identification \
  #h(2.0cm) #text(fill: blue)[When] the system finds several matches with similar confidence scores \
  #h(2.0cm) #text(fill: blue)[Then] the app should display the top three candidates \
  #h(2.0cm) #text(fill: blue)[And] the app should allow the user to select the correct one manually \
  #set text(font: "Times New Roman")
  ==== Rationale & Priority:
  This feature is fundamental, because it provides the input that the entire recommender system depends on, aiding our client's goal of a working implementation. The AI models can only identify artefacts and generate meaningful recommendations if they receive a clear and accurate image from the user. By adding a preview screen with “Submit photo” and “Retake photo” buttons as mentioned in *BR1.4* and *BR1.5*, we make sure visitors can control what they upload. This is important because people often take the wrong photo accidentally or do not frame the artefact properly initially. Allowing them to retake the picture before it is sent to the identification service provides autonomy to the user and increases the accuracy of our data input. It therefore benefits the user as they will get higher quality recommendations as a result.
  ==== Priority: #text(fill: red)[Must Have]

  === Feature 2: Handling unrecognised or unclear images
  _User Story_: As a visitor, I want the app to tell me if my photo cannot be recognised so I can retake it.
  #set text(font: "Ubuntu Mono")
  BR2: #text(fill: orange)[Feature:] Handling Unrecognised or Poor-Quality Images \
  #h(0.8cm) BR2.1 #text(fill: rgb("#ff0fa3"))[Scenario:] Low-confidence identification \
  #h(2.0cm) #text(fill: blue)[Given] the user has submitted a photo of an artefact \
  #h(2.0cm) #text(fill: blue)[When] no match exceeds a high confidence threshold \
  #block(
    inset: (left: 2.0cm),
    spacing: 0.6em,
    text(fill: blue)[Then]
      + " the app should display a message explaining that the artefact could not be confidently recognised",
  )
  #h(2.0cm) #text(fill: blue)[And] the app should display a #text(fill: green)[“Retake photo”] button  \

  #h(0.8cm) BR2.2 #text(fill: rgb("#ff0fa3"))[Scenario:] Photo is unreadable due to blur or poor lighting \
  #h(2.0cm) #text(fill: blue)[Given] the user has submitted a photo of an artefact \
  #block(
    inset: (left: 2.0cm),
    spacing: 0.6em,
    text(fill: blue)[When] + " the identification service fails to extract enough features to recognise the artefact",
  )
  #block(
    inset: (left: 2.0cm),
    spacing: 0.6em,
    text(fill: blue)[Then] + " the app should display a message explaining that the photo is unclear",
  )
  #h(2.0cm) #text(fill: blue)[And] the app should display a #text(fill: green)[“Retake photo”] button \
  #set text(font: "Times New Roman")

  ==== Rationale & Priority:
  This improves reliability and avoids user confusion when the classifier is uncertain. It adds transparency and helps maintain users' trust, though it’s not part of the minimum viable product’s core requirements. This links to Professor Cristea's goal on ensuring that we have a working minimum viable product, so instead of trying to process unclear images and potentially delivering incorrect results, by merely asking the user again, we can reduce that uncertainty and provide a working, and useful end result to the user while they are within the museum.

  ==== Priority: #text(fill: red)[Should Have]

  === Feature 3: Artefact Recommendations
  _User Story_: As a visitor, I want the app to recommend a few other artefacts similar to the one I scanned, so I can explore more of the museum based on what I like.

  #set text(font: "Ubuntu Mono")
  BR3: #text(fill: orange)[Feature:] Recommendations for Related Artefacts \
  #h(0.8cm) BR3.1 #text(fill: rgb("#ff0fa3"))[Scenario:] Showing recommended artefacts after identification \
  #h(2.0cm) #text(fill: blue)[Given] an artefact has been successfully identified \
  #h(2.0cm) #text(fill: blue)[When] the system finds similar artefacts in the dataset \
  #h(2.0cm) #text(fill: blue)[Then] the app should display up to three recommended artefacts \
  #h(2.0cm) #text(fill: blue)[And] each recommendation should include the artefact’s name and image \
  #h(2.0cm) #text(fill: blue)[And] the recommendations should be ordered by relevance \

  #h(0.8cm) BR3.2 #text(fill: rgb("#ff0fa3"))[Scenario:] No related artefacts available \
  #h(2.0cm) #text(fill: blue)[Given] an artefact has been successfully identified \
  #h(2.0cm) #text(fill: blue)[When] no artefacts meet the similarity threshold \
  #block(
    inset: (left: 2.0cm),
    spacing: 0.6em,
    text(fill: blue)[Then] + " the app should display a message explaining that no related artefacts were found",
  )
  #h(2.0cm) #text(fill: blue)[And] the app should allow the user to return to the home screen \

  #h(0.8cm) BR3.3 #text(fill: rgb("#ff0fa3"))[Scenario:] User selects a recommended artefact for more details \
  #h(2.0cm) #text(fill: blue)[Given] the app is displaying a list of recommended artefacts \
  #h(2.0cm) #text(fill: blue)[When] the user taps on a recommended artefact \
  #h(2.0cm) #text(fill: blue)[Then] the app should display a detailed view for that artefact \
  #block(
    inset: (left: 2.0cm),
    spacing: 0.6em,
    text(fill: blue)[And] + " the detailed view should show its description and location information if available",
  )
  #set text(font: "Times New Roman")
  ==== Rationale & Priority:
  //Added some stuff from my part
  Showing up to three relevant recommendations, as described in *BR3.1*, directly supports both clients’ aims of demonstrating AI in practice and increasing visitor engagement with the museum’s collection. This feature is core to our application, as the main purpose of identifying an artefact is to provide users with more recommendations for what to explore next. The additional behaviours in *BR3.2* and *BR3.3* ensure the feature remains clear and useful, even when no recommendations are available or when users want to learn more about a suggested artefact.

  ==== Priority: #text(fill: red)[Must Have] \
  === Feature 4: AI Awareness Message
  _User Story_: As a workshop participant, I want the app to clearly state that it uses artificial intelligence so that I can reflect on how AI influences the identification and recommendations. \
  #set text(font: "Ubuntu Mono")
  BR4: #text(fill: orange)[Feature:] AI Awareness Message \
  #h(0.8cm) BR4.1 #text(fill: rgb("#ff0fa3"))[Scenario:] Displaying an AI label when recommendations are shown \
  #h(2.0cm) #text(fill: blue)[Given] the user is viewing recommended artefacts \
  #h(2.0cm) #text(fill: blue)[When] the recommendations are displayed \
  #block(
    inset: (left: 2.0cm),
    spacing: 0.6em,
    text(fill: blue)[Then]
      + " the app should show a small, non-intrusive label indicating that the recommendations were generated using AI",
  )
  #h(0.8cm) BR4.2 #text(fill: rgb("#ff0fa3"))[Scenario:] Providing more information through an information icon \
  #h(2.0cm) #text(fill: blue)[Given] the AI label is visible on the recommendations screen \
  #h(2.0cm) #text(fill: blue)[When] the user taps the information icon next to the label \
  #block(
    inset: (left: 2.0cm),
    spacing: 0.6em,
    text(fill: blue)[Then]
      + " the app should display a brief explanation of how AI is used to identify artefacts and generate recommendations",
  )
  #h(2.0cm) #text(fill: blue)[And] the explanation should appear in a non-disruptive panel \
  #block(
    inset: (left: 0.8cm),
    spacing: 0.6em,
    "BR4.3 " + text(fill: rgb("#ff0fa3"))[Scenario:] + " Accessible AI information with no user interruption",
  )
  #h(2.0cm) #text(fill: blue)[Given] the user navigates away from the recommendations screen \
  #h(2.0cm) #text(fill: blue)[When] they view other parts of the app \
  #block(
    inset: (left: 2.0cm),
    spacing: 0.6em,
    text(fill: blue)[Then] + " the AI label should only appear on screens that display AI-generated results",
  )
  #block(
    inset: (left: 2.0cm),
    spacing: 0.6em,
    text(fill: blue)[And]
      + " the information panel should remain accessible through the same info icon wherever the label appears",
  )

  #set text(font: "Times New Roman")
  ==== Rationale & Priority:
  This feature is important for supporting our client’s objective of encouraging discussion about artificial intelligence within her museum workshops. It must be taken into account that this feature is not important to our technical operation of the recommender system, which we are developing, but I still believe it is useful for achieving the wider goals of this project. With the use of a subtle label, as mentioned in *BR4.1*, and a clickable information icon, as eluded to in *BR4.2*, it emphasises our focus on transparency and explicitly provides users with the knowledge that artificial intelligence was utilised. Furthermore, this aligns with Professor Warwick’s aim of critical conversation and discussion on the wider role of AI in culture and in the workshop attendees’ lives.

  ==== Priority: #text(fill: red)[Should Have] \
  === Feature 5: Artefact Location Guidance
  _User Story_: As a visitor, I want to know where the recommended artefacts are located so that I can find them in the museum. \
  #set text(font: "Ubuntu Mono")
  BR5: #text(fill: orange)[Feature:] Artefact Location Guidance \
  #h(0.8cm) BR5.1 #text(fill: rgb("#ff0fa3"))[Scenario:] Displaying basic location information \
  #h(2.0cm) #text(fill: blue)[Given] a recommended artefact is on display \
  #h(2.0cm) #text(fill: blue)[And] valid display location data is available \
  #h(2.0cm) #text(fill: blue)[When] the user views the artefact’s details \
  #h(2.0cm) #text(fill: blue)[Then] the app should display the exhibition area that it's located in \

  #h(0.8cm) BR5.2 #text(fill: rgb("#ff0fa3"))[Scenario:] Location data is unavailable \
  #h(2.0cm) #text(fill: blue)[Given] the artefact exists in the museum’s collection \
  #h(2.0cm) #text(fill: blue)[And] there is no valid location data for that artefac \
  #h(2.0cm) #text(fill: blue)[When] the user views the artefact’s details \
  #h(2.0cm) #text(fill: blue)[Then] the app should display a message saying #text(fill: green)[“Location unavailable”] \
  #h(2.0cm) #text(fill: blue)[And] the app should allow the user to continue browsing other artefacts \
  #set text(font: "Times New Roman")

  ==== Rationale & Priority:
  By displaying location, we can add another dimension to our app. One of the aims of our applications is to maximise the time users spend in the museum interacting with the artefacts. By directly guiding them to the locations of these artefacts, as mentioned in *BR5.1*, we can increase the time they spend in the museum, learning and interacting with AI. This again encourages conversations about the benefits of AI experienced by users, thereby helping our client, Professor Warwick, show her attendees the visible effects of AI, rather than merely informing them about it. \ \ Providing location information about each recommended artefact supports one of the main goals of the application, which is helping visitors navigate the museum more effectively and encouraging them to explore artefacts that match their interests. Showing the gallery or room where an artefact is located, as stated in *BR5.1*, makes the recommendations more actionable and increases the likelihood that visitors will continue engaging with the museum’s collection.
  ==== Priority: #text(fill: red)[Should Have (core display)] \
  === Feature 6: Camera Guidance and Optional Auto-Capture
  _User Story_: As a visitor, I want the app to guide me when taking a photo and, optionally, capture it automatically so that it’s easy to scan an artefact correctly.

  #set text(font: "Ubuntu Mono")
  BR6: #text(fill: orange)[Feature:] Camera Guidance and Optional Auto-Capture \
  #h(0.8cm) BR6.1 #text(fill: rgb("#ff0fa3"))[Scenario:] Showing framing guidance to the user \
  #h(2.0cm) #text(fill: blue)[Given] the camera view is open \
  #h(2.0cm) #text(fill: blue)[When] the artefact is not fully within the suggested frame \
  #block(
    inset: (left: 2.0cm),
    spacing: 0.6em,
    text(fill: blue)[Then]
      + " the app should display simple guidance such as "
      + text(fill: green)["Move closer"]
      + " or "
      + text(fill: green)["Centre the artefact"],
  )
  #h(2.0cm) #text(fill: blue)[And] the guidance should disappear once the artefact is well framed \

  #h(0.8cm) BR6.2 #text(fill: rgb("#ff0fa3"))[Scenario:] Automatic capture when the artefact is stable and in focus \
  #h(2.0cm) #text(fill: blue)[And] the artefact is centred and stable in the camera view \
  #h(2.0cm) #text(fill: blue)[When] the system detects that the image quality is sufficient \
  #block(
    inset: (left: 2.0cm),
    spacing: 0.6em,
    text(fill: blue)[Then] + " the app should capture the image without requiring the user to press the capture button",
  )
  #h(2.0cm) #text(fill: blue)[And] the app should clearly indicate that the picture has been taken \
  #h(0.8cm) BR6.3 #text(fill: rgb("#ff0fa3"))[Scenario:] Switching between manual and automatic capture modes \
  #h(2.0cm) #text(fill: blue)[Given] the user is viewing the camera screen \
  #h(2.0cm) #text(fill: blue)[When] the user toggles between #text(fill: green)["Manual"] and #text(fill: green)["Automatic"] capture modes \
  #h(2.0cm) #text(fill: blue)[Then] the app should switch to the selected mode \
  #h(2.0cm) #text(fill: blue)[And] the app should remember the user’s choice for the current session \
  #set text(font: "Times New Roman")
  ==== Rationale & Priority:
  Our user demographic consists mainly of elderly individuals; this was proven by the market research we conducted through surveys and speaking with employees at the Oriental Museum. Hence, we need to ensure that we clearly provide the users instructions on how to take the photos to allow for proper recognition. This was suggested in *BR6.1*. This links to our client’s objective of increasing convenience for the user and creating a seamless experience for them.

  Although this feature could improve the user experience, it has been given a Won’t Have priority. It requires additional technical work, such as live camera analysis and stability detection, which goes beyond the scope of our minimum viable product. It is a feature that may be considered in the future, but will not be implemented in this version of the system.
  ==== Priority: #text(fill: red)[Won't Have]

  === Feature 7: Artefact Information Display
  _User Story_: As a visitor, I want to view clear and concise information about any identified or recommended artefact in the app so that I can learn more about it during my museum visit.

  #set text(font: "Ubuntu Mono")
  BR7: #text(fill: orange)[Feature:] Artefact Information Display \
  #h(0.8cm) BR7.1 #text(fill: rgb("#ff0fa3"))[Scenario:] Displaying full artefact details \
  #h(2.0cm) #text(fill: blue)[Given] the user selects an identified or recommended artefact \
  #h(2.0cm) #text(fill: blue)[When] the artefact details screen is displayed \
  #h(2.0cm) #text(fill: blue)[Then] the app should show the artefact’s name \
  #h(2.0cm) #text(fill: blue)[And] the app should show an image of the artefact \
  #h(2.0cm) #text(fill: blue)[And] the app should show more information about the artefact \

  #h(0.8cm) BR7.2 #text(fill: rgb("#ff0fa3"))[Scenario:] Returning from the artefact details screen \
  #h(2.0cm) #text(fill: blue)[Given] the user is viewing the artefact details screen \
  #h(2.0cm) #text(fill: blue)[When] they tap the #text(fill: green)[“Back”] button \
  #h(2.0cm) #text(fill: blue)[Then] the app should return to the previous screen \
  #block(
    inset: (left: 2.0cm),
    spacing: 0.6em,
    text(fill: blue)[And] + " the previous state, for example a recommendation list, should remain unchanged",
  )
  #set text(font: "Times New Roman")
  ==== Rationale & Priority:
  The Oriental Museum’s main goal is to foster learning of various histories, and our app should seamlessly align with that. By displaying information about the artefact (*BR7.1*), users can gain valuable contextual information, which deepens their understanding of recommended artefacts. This feature also directly supports both clients’ objectives by making the artefacts more accessible and stimulates further enquiry into AI’s role in learning. Due to the importance of this feature, and how intrinsically linked it is to our clients’ aims and objectives, this feature is categorised as a Must Have feature, especially because this app is an extension of the museum, thus, it is vital that we follow their ethos of inspiring intellectual curiosity.
  ==== Priority: #text(fill: red)[Could Have] \

  === Feature 8: Manual Artefact Search
  _User Story_: As a visitor, I want to be able to search for artefacts by their name or identifier so that I can still access information and recommendations when image recognition fails. \
  #set text(font: "Ubuntu Mono")
  BR8: #text(fill: orange)[Feature:] Artefact Information Display \
  #h(0.8cm) BR8.1 #text(fill: rgb("#ff0fa3"))[Scenario:] Show artefact after successful search by name \
  #h(2.0cm) #text(fill: blue)[Given] the user is on the search page \
  #h(2.0cm) #text(fill: blue)[When] the users enter an artefact name in the search field \
  #h(2.0cm) #text(fill: blue)[And] the user selects the search action \
  #h(2.0cm) #text(fill: blue)[When] an artefact matches the searched name \
  #h(2.0cm) #text(fill: blue)[Then] the system should display information about the artefact \

  #h(0.8cm) BR8.2 #text(fill: rgb("#ff0fa3"))[Scenario:] No match given for the search \
  #h(2.0cm) #text(fill: blue)[Given] the user is on the search page \
  #h(2.0cm) #text(fill: blue)[When] the user enters an artefact name in the search field \
  #h(2.0cm) #text(fill: blue)[And] the user selects the search action \
  #h(2.0cm) #text(fill: blue)[When] no artefact matches the searched name \
  #block(
    inset: (left: 2.0cm),
    spacing: 0.6em,
    text(fill: blue)[Then] + " the app should display a message explaining that no related artefacts were found",
  )
  #h(2.0cm) #text(fill: blue)[And] the app should allow the user to search again \

  #h(0.8cm) BR8.3 #text(fill: rgb("#ff0fa3"))[Scenario:] Autocomplete search suggestion \
  #h(2.0cm) #text(fill: blue)[Given] the user is on the search page \
  #h(2.0cm) #text(fill: blue)[When] the user enters an artefact name in the search field \
  #h(2.0cm) #text(fill: blue)[Then] the system should display a dropdown list of suggestions \
  #h(2.0cm) #text(fill: blue)[And] when the user selects an artefact from the suggestions \
  #block(
    inset: (left: 2.0cm),
    spacing: 0.6em,
    text(fill: blue)[Then] + " the system should automatically populate the search field with the artefact name",
  )
  #set text(font: "Times New Roman")

  ==== Rationale & Priority:
  This feature provides an alternative for situations where image recognition does not work as intended. During stakeholder discussions, we identified several conditions under which recognition may fail, including low lighting, unusual camera angles, and artefacts that could be missing from the training dataset. Offering a manual search could help users still access information when the AI model is unable to generate a confident match. \ \ However, despite these potential benefits, this feature has been assigned a Won’t Have priority. Implementing a robust search functionality with autocomplete suggestions, as described in *BR8.3*, requires significant additional technical work that goes beyond the scope of our minimum viable product. \ \ Additionally, introducing a manual search mechanism would undermine our clients’ primary motivation to encourage visitors to engage with and reflect on the role of artificial intelligence. If users could bypass image recognition entirely through a traditional text-based search, this would reduce their exposure to the AI element and weaken the opportunity for discussion.
  ==== Priority: #text(fill: red)[Won't Have] \
  // === Feature 9: Save for Later

  // _User Story_: As a visitor, I want to save artefacts I find interesting so that I can view them again later during my museum visit, especially if the recommended artefact is in another section of the building.


  // #set text(font: "Ubuntu Mono")
  // BR9: #text(fill: orange)[Feature:] Save for later \
  // #h(0.8cm)BR9.1 #text(fill: rgb("#ff0fa3"))[Scenario:] Saving an artefact to view later \
  // #h(2.0cm) #text(fill: blue)[Given] the user is viewing an artefact’s details \
  // #h(2.0cm) #text(fill: blue)[When] the user taps the “Save or later” button \
  // #h(2.0cm) #text(fill: blue)[Then] the artefact should be added to the user’s saved-for-later list \
  // #h(2.0cm) #text(fill: blue)[And] the app should confirm that it has been saved \
  // #h(0.8cm) BR9.2 #text(fill: rgb("#ff0fa3"))[Scenario:]  Viewing the saved-for-later list \
  // #h(2.0cm) #text(fill: blue)[Given] the user has saved one or more artefacts \
  // #h(2.0cm) #text(fill: blue)[When] the user opens the “Saved items” page/tab \
  // #h(2.0cm) #text(fill: blue)[Then] the app should display all artefacts the user has saved \
  // #h(2.0cm) #text(fill: blue)[Abd] each item should show its name, image abd location in the museum if available \
  // #h(0.8cm) BR9.3 #text(fill: rgb("#ff0fa3"))[Scenario:] Removing an artefact from the saved-for-later list \
  // #h(2.0cm) #text(fill: blue)[Given] an artefact is already saved for later \
  // #h(2.0cm) #text(fill: blue)[When] the user taps the “Remove” button for that artefact \
  // #h(2.0cm) #text(fill: blue)[Then] the app should delete the artefact from the saved-for-later list \
  // #h(2.0cm) #text(fill: blue)[And] the list should update immediately \
  // #set text(font: "Times New Roman")
  // ==== Rationale & Priority:
  // With this feature, we help visitors make their time in the museum more efficient. By saving an artefact to view later (*BR9.1*), they can better plan their route through the museum without having to backtrack. Many recommended artefacts may be located in different rooms or floors, and users may not want to interrupt their current visit path. This aligns with Professor Cristea’s goal of increasing the accessibility of our app. Through this, we can better help our users have a positive experience of the museum without it being a physically gruelling experience. This is especially useful for older visitors or workshop participants who want to revisit specific items at the end of their tour.
  // ==== Priority: #text(fill: red)[Won't Have]
  == Summary of Priorities
  #set table(
    stroke: 0.2pt,
    fill: (x, y) => if y == 0 { rgb("#832e89") },
    inset: (right: 1.5em),
  )
  // #show table.header(
  //     fill:  rgb("#832e89")
  // )
  #show table.cell: it => {
    if it.y == 0 {
      set text(white)
      strong(it)
    } else {
      it
    }
  }
  #set align(center)
  #table(
    columns: 3,
    inset: 10pt,
    align: horizon,
    table.header([*Feature*], [*Title*], [*Priority*]),
    [1], [Image Capture and Recognition], [Must Have],
    [2], [Artefact Recommendations], [Must Have],
    [3], [Handling of Unclear/Unrecognised Images], [Should Have],
    [4], [Educational AI Awareness Message], [Should Have],
    [5], [Artefact Location Guidance], [Should Have],
    [6], [Artefact Information Display], [Could Have],
    [7], [Manual Artefact Search], [Won't Have],
    [8], [Camera Guidance], [Won't Have],
  )
  #set align(left)


]

#behavioural_specification
