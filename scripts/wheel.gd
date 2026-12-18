class_name Wheel
extends Interactable

@onready var drum_pivot = $DrumPivot
@onready var outline: MeshInstance3D = $DrumPivot/Outline

var current_digit := 0

var is_highlighted := false
var interaction_enabled := true

func _ready() -> void:
    outline.visible = false

func get_current_digit() -> int:
    return current_digit

#HIGHLIGHTING AND INTERACTION HANDLING

func set_highlighted(highlighted: bool) -> void:
    is_highlighted = highlighted
    outline.visible = is_highlighted and interaction_enabled

func set_interaction_enabled(enabled: bool) -> void:
    interaction_enabled = enabled

    if not enabled:
        set_highlighted(false)

#INPUT

func handle_interaction_input(event: InputEvent) -> void:
    if event.is_action_pressed("ui_up"):
        rotate_wheel(1)
    elif event.is_action_pressed("ui_down"):
        rotate_wheel(-1)

#ROTATION

func rotate_wheel(direction: int) -> void:
    # Don't rotate if interaction is disabled.
    if not interaction_enabled:
        return

    # Don't rotate if the drum is already animating.
    if drum_pivot.is_rotating:
        return

    # Update the numerical value.
    current_digit = posmod(current_digit + direction, 10)

    # Tell the drum to perform the visual rotation.
    if direction == 1:
        drum_pivot.rotate_forward()
    elif direction == -1:
        drum_pivot.rotate_backward()
