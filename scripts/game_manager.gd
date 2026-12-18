
extends Node

@export var room_effects_path: NodePath
@export var button_path: NodePath
@export var wheel_paths: Array[NodePath]

@onready var room_effects = get_node(room_effects_path)
@onready var button = get_node(button_path)

var correct_combination: Array[int] = [4, 2, 7] #TESTING VARIABLE ONLY

var wheels: Array[Wheel] = []

var guess_in_progress := false


func _ready() -> void:
    button.pressed.connect(_on_button_pressed)

    for path in wheel_paths:
        var wheel := get_node_or_null(path) as Wheel

        if wheel == null:
            push_error("Invalid wheel reference: " + str(path))
            continue

        wheels.append(wheel)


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

    # Checking the guess
    var is_correct := check_guess()

    # Play suspense effect.
    var suspense_duration := randf_range(1.0, 5.0)

    room_effects.start_suspense_effect(suspense_duration)
    await room_effects.effect_finished

    # Play result effect.
    room_effects.start_result_effect(is_correct)
    await room_effects.effect_finished

    # Re-enable interaction.
    for wheel in wheels:
        wheel.set_interaction_enabled(true)

    button.set_interaction_enabled(true)

    guess_in_progress = false

func get_current_combination() -> Array[int]:
    var combo: Array[int] = []
    for wheel in wheels:
        combo.append(wheel.get_current_digit())
    return combo

func check_guess() -> bool:
    var guess := get_current_combination()

    print("Your guess: ", guess)
    print("Correct combination: ", correct_combination)

    return guess == correct_combination