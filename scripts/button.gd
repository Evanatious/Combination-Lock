extends "res://scripts/interactable.gd"

signal pressed

const PRESS_DEPTH := 0.08
const PRESS_DURATION := 0.1
const PRESS_COOLDOWN := 0.2

@onready var button_body: AnimatableBody3D = $ButtonBody
@onready var outline: MeshInstance3D = $ButtonBody/Outline
@onready var press_sound: AudioStreamPlayer3D = $PressSound

var is_animating := false
var is_highlighted := false
var can_press := true

var original_position: Vector3
var interaction_enabled := true

func set_interaction_enabled(enabled: bool) -> void:
	interaction_enabled = enabled

	if not enabled:
		set_highlighted(false)


func _ready() -> void:
	outline.visible = false
	original_position = button_body.transform.origin


func handle_interaction_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
			press()


func set_highlighted(highlighted: bool) -> void:
	is_highlighted = highlighted
	outline.visible = is_highlighted and interaction_enabled


func press() -> void:
	if not interaction_enabled:
		return
	if is_animating or not can_press:
		return

	can_press = false

	pressed.emit()

	press_sound.play()
	_animate_press()

	await get_tree().create_timer(PRESS_COOLDOWN).timeout
	can_press = true
	

func _animate_press() -> void:
	is_animating = true
	var tween = create_tween()

	tween.tween_property(
		button_body,
		"position",
		original_position + Vector3(0, -PRESS_DEPTH, 0),
		PRESS_DURATION
	)

	tween.tween_property(
		button_body,
		"position",
		original_position,
		PRESS_DURATION
	)

	await tween.finished
	is_animating = false
