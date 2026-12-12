
extends AnimatableBody3D

const ROTATION_STEP := 36.0

@onready var rotation_sound: AudioStreamPlayer3D = $"../RotationSound"

@export var rotation_duration := 0.2

var current_digit := 0
var is_rotating := false


func rotate_forward() -> void:
    rotate_one_step(1)


func rotate_backward() -> void:
    rotate_one_step(-1)


func rotate_one_step(direction: int) -> void:
    if is_rotating:
        return

    is_rotating = true

    rotation_sound.play()

    current_digit = posmod(current_digit + direction, 10)

    var target_rotation = rotation_degrees.x + (ROTATION_STEP * direction)

    var tween = create_tween()
    tween.set_trans(Tween.TRANS_CUBIC)
    tween.set_ease(Tween.EASE_OUT)

    tween.tween_property(
        self,
        "rotation_degrees:x",
        target_rotation,
        rotation_duration
    )

    await tween.finished

    is_rotating = false
