# Accessibility
## WCAG 2.1 AA Guidelines

### Home Screen seems to be accessibility friendly
+ WCAG 1.1.1 (Text Alternatives): Semantic Labels added for screen readers. Without this, screen readers (like TalkBack or VoiceOver) will usually just read the raw file path or generic "Image" aloud.
+ WCAG 2.2.2 (Pause, Stop, Hide): People with vestibular disorders can experience nausea from slide/fade animations.
The app will instantly snap to the final state if the user has "Reduce Motion" enabled in their OS settings and not play the animations.
+ WCAG 1.3.1 (Info and Relationships): Oriental Museum text in a Semantic Widget. This allows screen reader users to navigate your app by headings, making it easier to understand the screen's structure
+ WCAG 1.4.3 (Contrast Minimum): Normal text needs a contrast ratio of at least 4.5:1 against its background. I removed .withValues(alpha: 0.85) and 0.9 from the smaller texts. While partially transparent text looks stylish, it often fails contrast checkers against lighter gradients (like your lightOrangeyGray). I also darkened the "Powered by AI" pill background slightly to ensure the text pops.

+ WCAG 4.1.2 (Name, Role, Value): Wrapped the GlassOptionCard in a Semantics widget explicitly marking it as a button, along with a hint that explains exactly what happens when double-tapped by a screen rea

#### In the Glass Option Card more specifically:
+ WCAG 4.1.2 (Name, Role, Value) & Merged Semantics: I wrapped the whole widget in a Semantics ndoe and set button. This forces screen readers to read the card as one unified button ("Scan Artefact, Take a photo to identify... Button") instead of tabbing through the icon, the title, the description, and the arrow separately.

+ WCAG 2.5.5 (Target Size): 48x48 pressable size for the button

+ WCAG 1.4.3 (Contrast Minimum): Standard text needs a 4.5:1 contrast ratio, and graphical components (like icons) need 3:1 - I increased the description text (alpha: 0.85) and the forward arrow (Colors.white70) to pure white.

+ WCAG 2.2.2 (Pause, Stop, Hide): The animation cancels to 0, if user has reduce motion enabled
