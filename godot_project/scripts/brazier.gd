extends Area2D
class_name Brazier

## Farol / brasero que actúa como punto de control visual y despeja la niebla cercana.

signal brazier_lit(spawn_position: Vector2, brazier_node: Brazier)

var is_lit: bool = false

@onready var _flame: Polygon2D = $Flame
@onready var _halo: Polygon2D = $Halo
@onready var _base: ColorRect = $Base
@onready var _sparks: CPUParticles2D = $Sparks


func _ready() -> void:
	body_entered.connect(_on_body_entered)
	_update_visuals()


func _process(_delta: float) -> void:
	if is_lit:
		var flicker := 1.0 + 0.1 * sin(Time.get_ticks_msec() * 0.012 + global_position.x)
		_flame.scale = Vector2(flicker, flicker)


func _on_body_entered(body: Node2D) -> void:
	if is_lit or not (body is Player):
		return
	is_lit = true
	_update_visuals()
	brazier_lit.emit(global_position + Vector2(0, -28), self)


func _update_visuals() -> void:
	_flame.visible = is_lit
	_halo.visible = is_lit
	_sparks.emitting = is_lit
	_base.color = Color(0.85, 0.52, 0.18) if is_lit else Color(0.28, 0.31, 0.36)
