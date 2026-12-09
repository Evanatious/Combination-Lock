
@tool
extends Node3D

@export_range(0, 9) var digit_value: int = 0:
    set(value):
        digit_value = value
        update_digit()


func _ready():
    update_digit()


func update_digit():
    var digit_label = get_node_or_null("Digit")

    if digit_label:
        digit_label.text = str(digit_value)
