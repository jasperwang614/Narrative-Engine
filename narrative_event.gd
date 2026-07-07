@tool
class_name NarrativeEvent
extends Resource
## Base class for narrative events (text, choice, signal, etc).
## Inspired by Dialogic's event system.

@export var event_id: String = ""

func _to_string() -> String:
	return "NarrativeEvent(%s)" % event_id
