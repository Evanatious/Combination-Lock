
extends Node3D

const ROTATION_STEP := 36.0

var current_digit := 0


func rotate_forward():
    current_digit = (current_digit + 1) % 10

    rotation_degrees.x += ROTATION_STEP

func rotate_backward():
    current_digit = (current_digit - 1 + 10) % 10

    rotation_degrees.x -= ROTATION_STEP


func _input(event):
    if event.is_action_pressed("ui_up"):
        rotate_forward()
    elif event.is_action_pressed("ui_down"):
        rotate_backward()



