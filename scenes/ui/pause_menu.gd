
extends CanvasLayer

signal resume_requested
signal quit_requested


func _ready() -> void:
    hide()

    $Panel/VBoxContainer/ResumeButton.pressed.connect(
        func(): resume_requested.emit()
    )

    $Panel/VBoxContainer/QuitButton.pressed.connect(
        func(): quit_requested.emit()
    )


func show_menu() -> void:
    show()
    get_tree().paused = true
    Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func hide_menu() -> void:
    get_tree().paused = false
    hide()
    Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
