@tool
class_name NarrativeDisplay
extends Control
## Default dialogue display UI.
## Connects to NarrativeRunner signals and renders text/choices.
## Can be extended or replaced with custom UI.

signal choice_made(choice_index: int)

var runner: NarrativeRunner
var current_choices: Array = []

@onready var name_label: Label = /VBox/NameLabel
@onready var text_label: RichTextLabel = /VBox/TextLabel
@onready var choices_container: VBoxContainer = /VBox/Choices
@onready var panel: Panel = 


func _ready() -> void:
	visible = false


func connect_runner(r: NarrativeRunner) -> void:
	runner = r
	runner.text_event.connect(_on_text)
	runner.choice_event.connect(_on_choices)
	runner.sequence_started.connect(func(_id: String): visible = true)
	runner.sequence_finished.connect(func(_id: String): visible = false; _clear_choices())


func _on_text(text: String, character: NarrativeCharacter, append: bool) -> void:
	_clear_choices()
	if character:
		name_label.text = character.display_name
		name_label.modulate = character.color
	else:
		name_label.text = ""
	
	if append:
		text_label.text += text
	else:
		text_label.text = text


func _on_choices(choices: Array, prompt: String) -> void:
	_clear_choices()
	current_choices = choices
	
	if prompt != "":
		text_label.text = prompt
	
	for i in range(choices.size()):
		var c: NarrativeChoice = choices[i]
		var btn := Button.new()
		btn.text = c.text
		btn.custom_minimum_size = Vector2(300, 40)
		btn.pressed.connect(_on_choice_pressed.bind(i))
		choices_container.add_child(btn)


func _on_choice_pressed(index: int) -> void:
	_clear_choices()
	choice_made.emit(index)
	runner.advance()


func _clear_choices() -> void:
	current_choices.clear()
	for child in choices_container.get_children():
		child.queue_free()


func _input(event: InputEvent) -> void:
	if visible and event.is_action_pressed("ui_accept"):
		if current_choices.is_empty():
			runner.advance()
		get_viewport().set_input_as_handled()
