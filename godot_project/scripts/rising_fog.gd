extends Area2D
class_name RisingFog

## Niebla ascendente que oculta los salientes inferiores y obliga a avanzar hacia arriba.

signal player_swallowed

@export var rise_speed: float = 26.0
@export var min_safe_offset_below_spawn: float = 240.0

var _active: bool = true


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _process(delta: float) -> void:
	if _active:
		global_position.y -= rise_speed * delta


func push_down(amount: float) -> void:
	global_position.y += amount


func reset_below(spawn_position: Vector2) -> void:
	global_position.y = maxf(global_position.y, spawn_position.y + min_safe_offset_below_spawn)


func set_active(active: bool) -> void:
	_active = active


func _on_body_entered(body: Node2D) -> void:
	if _active and body is Player:
		player_swallowed.emit()
