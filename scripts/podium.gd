extends Node3D

@onready var button = $Button


func _ready() -> void:
    button.pressed.connect(_on_button_pressed)


func _on_button_pressed() -> void:
    print("Podium button pressed!")