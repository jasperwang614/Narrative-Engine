@tool
class_name NarrativeChoice
extends Resource
## A single choice option within a choice event.
## Inspired by Dialogic's choice buttons.

@export var text: String = ""
@export var condition: String = ""
## If condition fails: hide, disable, or keep default
@export var else_action: int = 0  # 0=hide, 1=disable, 2=default
@export var disabled_text: String = ""
@export var next_event: int = -1  # Jump to event index, -1 = next in sequence
