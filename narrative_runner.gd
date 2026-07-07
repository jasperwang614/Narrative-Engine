class_name NarrativeRunner
extends Node
## Processes a NarrativeSequence, emitting signals for display.
## The game''s UI layer listens to these signals.
## Inspired by Dialogic''s DialogicGameHandler, but decoupled from UI.

signal text_event(text: String, character: NarrativeCharacter, append: bool)
signal choice_event(choices: Array, prompt: String)
signal sequence_started(sequence_id: String)
signal sequence_finished(sequence_id: String)
signal event_reached(event: NarrativeEvent)

var current_sequence: NarrativeSequence
var current_index: int = 0
var is_running: bool = false


func start_sequence(seq: NarrativeSequence) -> void:
	current_sequence = seq
	current_index = 0
	is_running = true
	sequence_started.emit(seq.sequence_id)
	_process_current()


func advance() -> void:
	if not is_running:
		return
	current_index += 1
	if current_index >= current_sequence.events.size():
		if current_sequence.loop:
			current_index = 0
		else:
			is_running = false
			sequence_finished.emit(current_sequence.sequence_id)
			return
	_process_current()


func skip_to(index: int) -> void:
	if index < 0 or index >= current_sequence.events.size():
		return
	current_index = index
	_process_current()


func _process_current() -> void:
	if not is_running or current_sequence == null:
		return
	
	var event: NarrativeEvent = current_sequence.events[current_index]
	event_reached.emit(event)
	
	if event is NarrativeTextEvent:
		var te := event as NarrativeTextEvent
		text_event.emit(te.text, te.character, te.append)
	elif event is NarrativeChoiceEvent:
		var ce := event as NarrativeChoiceEvent
		choice_event.emit(ce.choices, ce.prompt)


func get_current_event() -> NarrativeEvent:
	if current_sequence and current_index < current_sequence.events.size():
		return current_sequence.events[current_index]
	return null
