
extends Node

@export var room_effects_path: NodePath
@export var button_path: NodePath
@export var wheel_paths: Array[NodePath]

@onready var room_effects = get_node(room_effects_path)
@onready var button = get_node(button_path)

@onready var wheels = wheel_paths.map(
    func(path): return get_node(path)
)

var guess_in_progress := false


func _ready() -> void:
    button.pressed.connect(_on_button_pressed)


func _on_button_pressed() -> void:
    process_guess()


func process_guess() -> void:
    if guess_in_progress:
        return

    guess_in_progress = true

    # Disable interaction.
    button.set_interaction_enabled(false)

    for wheel in wheels:
        wheel.set_interaction_enabled(false)

    # Temporary test result.
    var is_correct := false

    # Play suspense effect.
    room_effects.start_suspense_effect(3.0)
    await room_effects.effect_finished

    # Play result effect.
    room_effects.start_result_effect(is_correct)
    await room_effects.effect_finished

    # Re-enable interaction.
    for wheel in wheels:
        wheel.set_interaction_enabled(true)

    button.set_interaction_enabled(true)

    guess_in_progress = false
