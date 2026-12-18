
extends Node

signal effect_finished

enum EffectType {
    NONE,
    SUSPENSE,
    CORRECT,
    INCORRECT
}

const REVOLUTION_DURATION := 0.5
const CIRCLE_RADIUS := 4.0
const VERTICAL_AMPLITUDE := 1.0
const VERTICAL_WAVES := 3.0

const BASE_ENERGY := 3.0
const ENERGY_FLUCTUATION := 1.0

const COLOR_CYCLE_DURATION := 1.0
const COLOR_SATURATION := 1.0
const COLOR_VALUE := 1.0

const FADE_OUT_DURATION := 0.1

@onready var effect_light_1: OmniLight3D = $"../Room/Lights/EffectLight1"
@onready var effect_light_2: OmniLight3D = $"../Room/Lights/EffectLight2"
@onready var effect_light_3: OmniLight3D = $"../Room/Lights/EffectLight3"

var circle_center := Vector3(0, 2.5, 0)

var phase_offsets := [
    0.0,
    TAU / 3.0,
    2.0 * TAU / 3.0
]

var current_effect := EffectType.NONE

var elapsed_time := 0.0
var effect_duration := 0.0

var fade_multiplier := 1.0
var is_fading := false

var fade_tween: Tween = null


func _ready() -> void:
    effect_light_1.visible = false
    effect_light_2.visible = false
    effect_light_3.visible = false

    set_process(false)


# PUBLIC EFFECT FUNCTIONS

func start_suspense_effect(duration: float) -> void:
    start_effect(EffectType.SUSPENSE, duration)


func start_result_effect(is_correct: bool, duration: float = 1.0) -> void:
    if is_correct:
        start_effect(EffectType.CORRECT, duration)
    else:
        start_effect(EffectType.INCORRECT, duration)


# EFFECT MANAGEMENT

func start_effect(effect_type: int, duration: float) -> void:
    if duration <= 0.0:
        return

    if fade_tween != null and fade_tween.is_running():
        fade_tween.kill()

    current_effect = effect_type
    elapsed_time = 0.0
    effect_duration = duration

    fade_multiplier = 1.0
    is_fading = false

    effect_light_1.visible = true
    effect_light_2.visible = true
    effect_light_3.visible = true

    set_process(true)


func _process(delta: float) -> void:
    elapsed_time += delta

    if not is_fading and elapsed_time >= effect_duration:
        begin_fade_out()

    match current_effect:
        EffectType.SUSPENSE:
            update_light(effect_light_1, phase_offsets[0])
            update_light(effect_light_2, phase_offsets[1])
            update_light(effect_light_3, phase_offsets[2])

        EffectType.CORRECT:
            update_result_lights(Color("#20ff50"))

        EffectType.INCORRECT:
            update_result_lights(Color("#ff2020"))


# SUSPENSE EFFECT

func update_light(light: OmniLight3D, phase: float) -> void:
    var angle = TAU * elapsed_time / REVOLUTION_DURATION + phase

    var x = circle_center.x + CIRCLE_RADIUS * cos(angle)
    var z = circle_center.z + CIRCLE_RADIUS * sin(angle)

    var y = circle_center.y + VERTICAL_AMPLITUDE * sin(VERTICAL_WAVES * angle)

    light.position = Vector3(x, y, z)

    var brightness_wave = sin(angle)

    light.light_energy = (
        BASE_ENERGY + ENERGY_FLUCTUATION * brightness_wave
    ) * fade_multiplier

    var hue = fposmod(
        elapsed_time / COLOR_CYCLE_DURATION + phase / TAU,
        1.0
    )

    light.light_color = Color.from_hsv(
        hue,
        COLOR_SATURATION,
        COLOR_VALUE
    )


# RESULT EFFECT

func update_result_lights(color: Color) -> void:
    effect_light_1.light_color = color
    effect_light_2.light_color = color
    effect_light_3.light_color = color

    effect_light_1.light_energy = BASE_ENERGY * fade_multiplier
    effect_light_2.light_energy = BASE_ENERGY * fade_multiplier
    effect_light_3.light_energy = BASE_ENERGY * fade_multiplier


# FADE OUT

func begin_fade_out() -> void:
    is_fading = true

    fade_tween = create_tween()

    fade_tween.tween_property(
        self,
        "fade_multiplier",
        0.0,
        FADE_OUT_DURATION
    )

    fade_tween.tween_callback(finish_effect)


func finish_effect() -> void:
    current_effect = EffectType.NONE

    effect_light_1.visible = false
    effect_light_2.visible = false
    effect_light_3.visible = false

    set_process(false)

    effect_finished.emit()

func _input(event: InputEvent) -> void:
    if event.is_action_pressed("ui_accept"):
        start_suspense_effect(5.0)

    if event.is_action_pressed("ui_cancel"):
        start_result_effect(true)

    if event.is_action_pressed("ui_down"):
        start_result_effect(false)
