@tool
class_name NarrativeCharacter
extends Resource
## Character resource for narrative dialogue.
## Inspired by Dialogic's DialogicCharacter, but standalone.

@export var display_name: String = ""
@export var color: Color = Color.WHITE
@export var portrait: Texture2D
@export var voice_pitch: float = 1.0
@export_multiline var description: String = ""
