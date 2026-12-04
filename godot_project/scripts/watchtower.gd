extends Area2D
class_name Watchtower

## Torre de vigía en la cima del acantilado: meta del nivel único.

signal beacon_ignited

var _ignited: bool = false

@onready var _beacon_beam: Polygon2D = $BeaconBeam
@onready var _lantern_core: ColorRect = $LanternCore


func _ready() -> void:
	body_entered.connect(_on_body_entered)
	_beacon_beam.visible = false


func _on_body_entered(body: Node2D) -> void:
	if _ignited or not (body is Player):
		return
	_ignited = true
	_beacon_beam.visible = true
	_lantern_core.color = Color(1.0, 0.88, 0.42)
	beacon_ignited.emit()
