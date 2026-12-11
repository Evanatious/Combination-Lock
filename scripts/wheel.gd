extends "res://scripts/interactable.gd"

@onready var drum_pivot = $DrumPivot
@onready var outline: MeshInstance3D = $DrumPivot/Outline

var is_highlighted := false

func _ready() -> void:
    outline.visible = false

func set_highlighted(highlighted: bool) -> void:
    is_highlighted = highlighted
    outline.visible = is_highlighted


func handle_interaction_input(event: InputEvent) -> void:
    if event.is_action_pressed("ui_up"):
        drum_pivot.rotate_forward()
    elif event.is_action_pressed("ui_down"):
        drum_pivot.rotate_backward()