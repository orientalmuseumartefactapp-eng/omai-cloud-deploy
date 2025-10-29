# Why are there so many files?
The reason is because each section has its own file, and so if all you want to do is edit one section of the requirements documents. Just start typing in that file. 
As a result, this means that many of us can work on the files at once, and it all goes into the same main file.

Let me give an example:

We have three big sections
+ Introduction
+ Behavioural requirements
+ Project Development

Say that multiple of us wanted to work on the Introduction section at the same time. When using git, this can make it very complicated, and we would have to deal with merge conflicts quite often.
So what Emre has kindly done is separate the introduction section, for example, into each subsection
+ [Overview and Justification](./introduction/overview.typ)
+ [Project Scope](./introduction/project_scope.typ)
+ [System Description](./introduction/system_description.typ)

This way each of us can work on each subsection at once, and it should work pretty well. (Again, we may find that we do run into certain difficulties, but we can see how it goes then make other decisions).

## What alternatives are there?
+ We can use Google Docs.
    + Pros:
        + Easier to collaborate on the same document since we can see live changes
    + Cons:
        + Harder to format - Looks less pretty
        + Would require use of personal gmail account. I am unsure if we can use our personal emails, or if everything in this project has to be related to Durham.
        + Do not learn a new language -> The time spent now can also help you acclimatise for future courseworks.

# Where is the final requirements document?
This is called [main.pdf](../main.pdf).

# What language is this?
We are using a language called [Typst](https://typst.app/). It is more simple than Latex, but again it is a new language so do not worry if you get stuck. 

## How to get started with Typst?
In VSCode, install an extension called Tinymist Typst, and another extension called vscode-pdf.

Then go to Settings in VSCode
Then go to Extensions
Look for Tinymist Typst or search for Tinymist Export PDF
Change the Export PDF Setting to onType, so you can see the how you typing changes the pdf live.

*If you have any issues setting it up, just text me and I will try my best to help*
*If you have any questions also, please feel free to ask and again I will try my best to clarify anything*
