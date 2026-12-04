extends Node2D
class_name LevelManager

## Coordina puntos de control, niebla ascendente, pausa, sonido y estado de victoria.

@export var fall_limit_offset: float = 420.0

var _checkpoint_pos: Vector2
var _lit_braziers: int = 0
var _total_braziers: int = 0
var _won: bool = false
var _started: bool = false
var _sfx: SfxManager

@onready var _player: Player = $Player
@onready var _fog: RisingFog = $RisingFog
@onready var _watchtower: Watchtower = $Watchtower
@onready var _hud_status: Label = $HUD/Panel/MarginContainer/VBoxContainer/StatusLabel
@onready var _hud_fog: Label = $HUD/Panel/MarginContainer/VBoxContainer/FogLabel
@onready var _fog_veil: ColorRect = $HUD/FogVeil
@onready var _start_panel: PanelContainer = $HUD/StartPanel
@onready var _pause_panel: PanelContainer = $HUD/PausePanel
@onready var _victory_panel: PanelContainer = $HUD/VictoryPanel


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_checkpoint_pos = _player.global_position
	_victory_panel.visible = false
	_pause_panel.visible = false
	_start_panel.visible = true

	_sfx = SfxManager.new()
	add_child(_sfx)

	_fog.set_active(false)
	_player.set_controls_locked(true)

	_player.jumped.connect(_sfx.play_jump)
	_fog.player_swallowed.connect(_respawn_player)
	_watchtower.beacon_ignited.connect(_on_beacon_ignited)

	for node in get_tree().get_nodes_in_group("braziers"):
		if node is Brazier:
			_total_braziers += 1
			node.brazier_lit.connect(_on_brazier_lit)

	for node in $UnstablePlatforms.get_children():
		if node is UnstablePlatform:
			node.crumbled.connect(_sfx.play_crumble)

	_update_hud()


func _process(_delta: float) -> void:
	if not _started:
		if Input.is_action_just_pressed("jump") or Input.is_action_just_pressed("ui_accept"):
			_start_game()
		return

	if Input.is_action_just_pressed("pause") and not _won:
		_toggle_pause()
		return

	if get_tree().paused:
		if Input.is_action_just_pressed("restart"):
			get_tree().paused = false
			get_tree().reload_current_scene()
		return

	if Input.is_action_just_pressed("restart"):
		if _won:
			get_tree().reload_current_scene()
		else:
			_respawn_player()
		return

	if _won:
		return

	# Si Valeria cae muy por debajo del último punto de control, respawnea
	if _player.global_position.y > _checkpoint_pos.y + fall_limit_offset:
		_respawn_player()
		return

	# Oscurecer/velar la pantalla con niebla cuando está cerca
	var distance_to_fog := _fog.global_position.y - _player.global_position.y
	var danger_alpha := clampf(1.0 - (distance_to_fog / 260.0), 0.0, 0.72)
	_fog_veil.color.a = danger_alpha

	if distance_to_fog < 130.0:
		_hud_fog.text = "Niebla: ¡MUY CERCA! Sube rápido"
		_hud_fog.modulate = Color(1.0, 0.48, 0.42)
	else:
		_hud_fog.text = "Niebla: %d m por debajo" % maxi(int(distance_to_fog / 10.0), 0)
		_hud_fog.modulate = Color(0.82, 0.89, 0.96)


func _start_game() -> void:
	_started = true
	_start_panel.visible = false
	_fog.set_active(true)
	_player.set_controls_locked(false)


func _toggle_pause() -> void:
	var next_paused := not get_tree().paused
	get_tree().paused = next_paused
	_pause_panel.visible = next_paused


func _on_brazier_lit(spawn_position: Vector2, _brazier_node: Brazier) -> void:
	_checkpoint_pos = spawn_position
	_lit_braziers += 1
	_fog.push_down(125.0)
	_sfx.play_brazier_lit()
	_update_hud()


func _respawn_player() -> void:
	if _won:
		return
	_sfx.play_respawn()
	_player.respawn_at(_checkpoint_pos)
	_fog.reset_below(_checkpoint_pos)


func _on_beacon_ignited() -> void:
	_won = true
	_fog.set_active(false)
	_fog_veil.color.a = 0.0
	_player.set_controls_locked(true)
	_sfx.play_victory()
	_victory_panel.visible = true
	_hud_fog.text = "Niebla contenida por el haz de la torre"
	_hud_fog.modulate = Color(1.0, 0.88, 0.45)


func _update_hud() -> void:
	_hud_status.text = (
		"Faroles: %d / %d  |  [R] Reiniciar  |  [Esc] Pausa"
		% [_lit_braziers, _total_braziers]
	)
