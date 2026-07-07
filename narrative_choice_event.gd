@tool
class_name NarrativeChoiceEvent
extends NarrativeEvent
## A branching choice point in the narrative.
## Contains multiple NarrativeChoice options.
## Inspired by Dialogic's DialogicChoiceEvent.

@export var choices: Array[NarrativeChoice] = []
@export var prompt: String = ""  # Optional prompt text above choices
