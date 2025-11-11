# Project Information

## Questions to the clients

### Questions to Claire (English professor)

1. Is it possible to get access to the museums data base so that we can get a better understanding of the data that the museum possesses?

2. What's the demographics of the clients? <span style="color:red"> Average County Durham Resident -> Former mining village -> May not have education post 16+. May not understand how AI works</strong></span>

3. Which artefacts are currently on display?

4. Some items have pictures, some items do not have pictures, is there a reason why certain items do not have pictures? Are these items not on display for the general public? If they are on display, then if an image set is not visible for the item then we cannot provide them recommendations since we ourselves do not know what item it is because we have no data except text
5. Is this project solely for the use of workshops? What sort of devices do you require the app to be on?<span style="color:red"> School Trips</strong></span>
6. If we're supposed to be big on spreading awareness about AI usage in daily life, do you want us to link to some particular educatinal resource. for eg to read more about AI? (ofc that would be somewhere in the very bottom, but if that is a big part of the project then we could link that at the bottom of the page or write smth ourselves (fun fact type of citation))

<br />

### Questions to Helen (Adlib and Online Collection Database Manager )

1. Are these 2 databases connected? <span style="color:red"> I think she said tha the online one is a copy of adlib with a few changes to make it cleaner, and they aren't connected, since they are updated seperately.</span>
2. How often is the adlib database updated? <span style="color:red"> Every 24h</span>
3. How often is the online database updated? <span style="color:red"> Almost every 24h, sometimes every couple of days</span>

<span style="color:red"> Db from Adlib -> pulled out from API -> pushed into Library database pretending to be a book -> Shown on Discover <br>
ObjectID is the same in both databases There is an API that can talk to Adlib There is an API that can talk to Discover
Based on previous pic, or all thepictures Potential user feedback
Upscaling Images for the old one Tensorflow for Image classification
</span>

<br />

### Questions to Alexandra

1. How often do you want to meet? <span style="color:red"> Every 2 weeks with <strong>Samantha.</strong></span>

2. Does the museum have any criteria on how they consider two items to be related? Do they have any preferences on what items should be grouped together to provide said recommendations since currently I presume from my current understanding than an object is identified, and then other objects which have the highest confidence score are declared as the other recommendations to the initial object? Do we prioritise any specific categories? E.g. Age, Location, Type, etc.

3. Does the museum have a system to differentiate between items on display and items not on display?

4. For various entries, the metadata does not feel standardised. This makes it very difficult for us to potentially create groups using certain categories as their commonality because we have no base guarantee that every object will have these fields as compulsory.

5. Will there be any standardisation requirements for our app to align with the Durham University design guidelines?

6. Does Durham have a Durham design guide?

7. When showing recommendations, do you require us to show us where the item may be placed?

8. Does the software show multiple items or one singular items
9. SHould we check the location to make sure that the perosn i son the museum premises (if we choose to use the user taken pictures for even more training, cause then someone can simply be messing around with our app). Possibly let's think of more solutions to that.

<br />

## Information we've got

1. User interface made by Alin --> A website/user interface written in TypeScript that enables the user to take a picture of an artifact and later on it tries to classify it as an existing artifact in the database. It never throws an error/ notification about the picture not matching any artifact, and it barely ever say something is less than 70% of a match(confidence score). We will defintely want that changed. link to all the options of handling such things. Applied for hosting through cis. Repository OrientARC, conceptual design. No js app.

2. They are asking us to connect the app to perform AI recommendations rather than order of most likelihood.

3. <strong>Main requirement:</strong> HAVE PHONE IN MUSEUM, LOOK AT OBJECT -> TAKE PIC OF IT/SCAN -> GET OBJECT IDENTIFIED -> GIVE SUGGESTIONS ALSO SHOW WHERE IN THE MUSEUM IT IS Since some on display, some in storage. If it’s not on the display then maybe recommend it but say that its not there to see. Create a simple to use App working in the oriental museum.

4. Eventually we should speak to the ARC Team.

5. To stop abuse, the more inputs a user provides in one session, we exponentially lower the weighting of what that user's input is worth.

6. Accidental photo -> Nah never seen it. Not recognised.

7. Biweekly meetings Samantha FIlligan -> Leads ARC <span style="color:red"> Idk does she?<span>

8. We should consider security of our app so that it isn't connected to any data that we cannot expose and if we decide to teach our model by using the users pictures, then we have to consider what security measures to use, to make sure our model doesn't break.

9. Some confidential info on Adlib
    - E.g. Object location in storage
    - Stored in the same field so need to differentiate between storage and display
    - Export in XML, or use API
    - Colours, different names, numbers = locations

10. Bigger goal: Use this to provoke discussion -> What is AI? How does it work? Potential use in other industries. Make people aware of what AI is, how is it useful, and show them how that's the future. maybe when you open the app, we says that it was powered by some ai model, or that it's an innovative app using AI? It's also a bit of a research on how people would feel about trusting ai in health system, educational system etc.

11. Produce lightweight system that people can carry out for a simple and user friendly UI.  

12. Adlib database: -> ADDITIONAL ACTUAL PHYSICAL LOCATION OF OBJECTS IN MUSEUM

13. HeDAP database search <span style="color:red"> I have no clue what's meant by that. Karrison?<span>
14. We should speak to Craig about having hosting capabilities.
15. Right now (or generally) there is 1731 records from OM on display.
16. Up to 300 fields filled in about an object
17. Reverse image search could also find another subset
18. Use text metadata or combo of both
19. 6 images per object however some objects may be outdated
        - Think of perspective -> odd angles where image is taken if user is tall or short
        - Need to cope if object does not have imaegs
20. 3% of collection is on display
    - Chinese bed, Indian door in Permenant storage
    - Museum curators prioritise -> tombstone data -> Name, Date, Place

21. What is the MVP
    - List the features, and order them
    - What the ask is? Try and understand, and try and filter that?
    - Part of the requirements, put the specification for the MVP
    - Then add stretch goals if time permits

22. <strong>Charlotte Spink</strong> is PEOPLE ORIENTATED for OM
23. <strong>Helen Armstrong</strong> is DATABASE RELATED
24. Try to make our project unique for our group.
25. We should say why we recommend the particular item.
26. The <span style="color:red"> Adlib</span> db is messy inconsistent, incorrect, missing data
27. We were provided with maps of the museum, we should analize if everything is consistent and given a certian index, or do we have to prepare that data differently.
28. Maybe it should ask for an age group at the begining so that the recommendations are age appropriate (But idk if that's ethically correct to assume that younger people for eg. care more abt the same colors of artifacts while older people care more about for eg. the materials used for the artifact.
29. We have to figure out what's the best way to describe locations in the museum to the user.
30. Database might be just the online one. What if the website is currently under maintenance? we probs don't care abt such a situation, but worth mentioning it.
31. Research different AI learning/training models.
32. <strong>Think of a basic idea that we can easily add things , to just get something working in an early stage and within time get it more advanced</strong>
33. Ideas for future app imporvement, after we're done with the first version of it: trying different Ai models for image classification, rating the artifacts, handling situations like: when the app won’t recognise the artifact, making sure it recommends something nearby and not in the other side of the museum constantly, so that the visitor isn’t constantly being sent 2 floor up, and 2 floors down, back and forth. to avoid being annoyed by the app visitors. Maybe adding an option of saving artifacts to see “later” if it’s far away; “Google maps” feature that shows you how to get to the artefact) 
<br>

## Tools we might use

- Use [flutter](https://flutter.dev) for apps
