
extends CharacterBody3D

@export var speed := 5.0
@export var mouse_sensitivity := 0.002

@onready var interaction_ray: RayCast3D = $Camera3D/InteractionRay
@onready var camera: Camera3D = $Camera3D

var current_interactable = null

var gravity: float = ProjectSettings.get_setting(
    "physics/3d/default_gravity"
)

func _ready():
    Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event):
    if event.is_action_pressed("ui_cancel"):
        Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

    if event is InputEventMouseMotion:
        if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
            rotate_y(-event.relative.x * mouse_sensitivity)

            camera.rotate_x(-event.relative.y * mouse_sensitivity)
            camera.rotation.x = clamp(
                camera.rotation.x,
                deg_to_rad(-85),
                deg_to_rad(85)
            )
    
    if current_interactable != null:
        current_interactable.handle_interaction_input(event)

    

func _physics_process(delta):
    if not is_on_floor():
        velocity.y -= gravity * delta

    var input_dir = Input.get_vector(
        "move_left",
        "move_right",
        "move_forward",
        "move_backward"
    )

    var direction = (
        transform.basis * Vector3(input_dir.x, 0, input_dir.y)
    ).normalized()

    velocity.x = direction.x * speed
    velocity.z = direction.z * speed

    move_and_slide()

    update_interaction_target()

func update_interaction_target() -> void:
    var new_interactable = null

    if interaction_ray.is_colliding():
        var collider = interaction_ray.get_collider()

        var potential_interactable = collider.get_parent()

        if potential_interactable is Interactable:
            var distance = global_position.distance_to(
                potential_interactable.global_position
            )

            if distance <= potential_interactable.interaction_distance:
                new_interactable = potential_interactable

    if new_interactable != current_interactable:
        if current_interactable != null:
            current_interactable.set_highlighted(false)

        current_interactable = new_interactable

        if current_interactable != null:
            current_interactable.set_highlighted(true)
