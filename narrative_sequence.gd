@tool
class_name NarrativeSequence
extends Resource
## An ordered sequence of narrative events (text, choices, signals).
## Drop-in replacement for Dialogic timelines.

@export var sequence_id: String = ""
@export var events: Array[NarrativeEvent] = []
@export var loop: bool = false
