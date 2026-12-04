extends CharacterBody2D
class_name Player

## Controlador de Valeria: movimiento 2D con coyote time, jump buffer y antorcha.

signal jumped

@export var move_speed: float = 260.0
@export var jump_velocity: float = -500.0
@export var gravity_scale: float = 1350.0
@export var coyote_duration: float = 0.12
@export var jump_buffer_duration: float = 0.12

var _coyote_timer: float = 0.0
var _jump_buffer_timer: float = 0.0
var _controls_locked: bool = false

@onready var _torch_glow: Polygon2D = $TorchGlow
@onready var _visual_body: Polygon2D = $VisualBody


func _ready() -> void:
	_ensure_input_actions()


func _physics_process(delta: float) -> void:
	_flicker_torch()

	if _controls_locked:
		velocity.x = move_toward(velocity.x, 0.0, move_speed * 4.0 * delta)
		if not is_on_floor():
			velocity.y += gravity_scale * delta
		move_and_slide()
		return

	# Gravedad
	if not is_on_floor():
		velocity.y += gravity_scale * delta
		_coyote_timer = maxf(_coyote_timer - delta, 0.0)
	else:
		_coyote_timer = coyote_duration

	# Buffer de salto
	if Input.is_action_just_pressed("jump"):
		_jump_buffer_timer = jump_buffer_duration
	else:
		_jump_buffer_timer = maxf(_jump_buffer_timer - delta, 0.0)

	# Ejecutar salto si hay coyote time y buffer activo
	if _jump_buffer_timer > 0.0 and _coyote_timer > 0.0:
		velocity.y = jump_velocity
		_coyote_timer = 0.0
		_jump_buffer_timer = 0.0
		jumped.emit()

	# Salto variable al soltar la tecla
	if Input.is_action_just_released("jump") and velocity.y < -150.0:
		velocity.y *= 0.55

	# Movimiento horizontal
	var direction := Input.get_axis("move_left", "move_right")
	if direction != 0.0:
		velocity.x = direction * move_speed
		_visual_body.scale.x = signf(direction)
		_torch_glow.position.x = 12.0 * signf(direction)
	else:
		velocity.x = move_toward(velocity.x, 0.0, move_speed * 8.0 * delta)

	move_and_slide()


func respawn_at(target_position: Vector2) -> void:
	global_position = target_position
	velocity = Vector2.ZERO
	_coyote_timer = 0.0
	_jump_buffer_timer = 0.0


func set_controls_locked(locked: bool) -> void:
	_controls_locked = locked


func _flicker_torch() -> void:
	var pulse := 1.0 + 0.12 * sin(Time.get_ticks_msec() * 0.015)
	_torch_glow.scale = Vector2(pulse, pulse)


func _ensure_input_actions() -> void:
	_add_key_action("move_left", [KEY_A, KEY_LEFT])
	_add_key_action("move_right", [KEY_D, KEY_RIGHT])
	_add_key_action("jump", [KEY_SPACE, KEY_W, KEY_UP])
	_add_key_action("restart", [KEY_R])
	_add_key_action("pause", [KEY_ESCAPE])


func _add_key_action(action_name: String, keys: Array[Key]) -> void:
	if not InputMap.has_action(action_name):
		InputMap.add_action(action_name)
	for key in keys:
		var ev := InputEventKey.new()
		ev.physical_keycode = key
		if not InputMap.action_has_event(action_name, ev):
			InputMap.action_add_event(action_name, ev)
