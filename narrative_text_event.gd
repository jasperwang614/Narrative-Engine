@tool
class_name NarrativeTextEvent
extends NarrativeEvent
## A single line of dialogue, optionally spoken by a character.
## Inspired by Dialogic's DialogicTextEvent.

@export_multiline var text: String = ""
@export var character: NarrativeCharacter
@export var portrait_override: String = ""
## If true, text appends to previous instead of replacing
@export var append: bool = false
