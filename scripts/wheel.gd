extends "res://scripts/interactable.gd"

@onready var drum_pivot = $DrumPivot
@onready var outline: MeshInstance3D = $DrumPivot/Outline

var is_highlighted := false
var interaction_enabled := true

func set_interaction_enabled(enabled: bool) -> void:
    interaction_enabled = enabled

    if not enabled:
        set_highlighted(false)

func _ready() -> void:
    outline.visible = false

func set_highlighted(highlighted: bool) -> void:
    is_highlighted = highlighted
    outline.visible = is_highlighted and interaction_enabled

func handle_interaction_input(event: InputEvent) -> void:
    if not interaction_enabled:
        return

    if event.is_action_pressed("ui_up"):
        drum_pivot.rotate_forward()
    elif event.is_action_pressed("ui_down"):
        drum_pivot.rotate_backward()