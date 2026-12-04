extends StaticBody2D
class_name UnstablePlatform

## Viga rota o saliente inestable que tiembla y cede brevemente tras ser pisada.

signal crumbled

@export var collapse_delay: float = 0.65
@export var respawn_delay: float = 2.6

var _triggered: bool = false
var _elapsed: float = 0.0
var _base_visual_pos: Vector2

@onready var _collision: CollisionShape2D = $CollisionShape2D
@onready var _visual: ColorRect = $Visual
@onready var _detector: Area2D = $StepDetector


func _ready() -> void:
	_base_visual_pos = _visual.position
	_detector.body_entered.connect(_on_step_detector_body_entered)


func _process(delta: float) -> void:
	if not _triggered:
		return

	_elapsed += delta
	if _elapsed < collapse_delay:
		# Vibración visual de advertencia antes de ceder
		_visual.position = _base_visual_pos + Vector2(randf_range(-2.5, 2.5), randf_range(-1.5, 1.5))
		_visual.color = Color(0.76, 0.43, 0.25)
	else:
		_collapse()


func _on_step_detector_body_entered(body: Node2D) -> void:
	if _triggered or not (body is Player):
		return
	_triggered = true
	_elapsed = 0.0


func _collapse() -> void:
	_triggered = false
	crumbled.emit()
	_collision.set_deferred("disabled", true)
	_detector.set_deferred("monitoring", false)
	_visual.visible = false
	_visual.position = _base_visual_pos
	_visual.color = Color(0.45, 0.34, 0.26)

	await get_tree().create_timer(respawn_delay).timeout
	_collision.set_deferred("disabled", false)
	_detector.set_deferred("monitoring", true)
	_visual.visible = true
