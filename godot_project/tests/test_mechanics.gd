extends SceneTree

## Pruebas headless básicas para las mecánicas de La Antorcha del Acantilado.

var _failures: int = 0


func _initialize() -> void:
	_test_main_scene_loads()
	_test_rising_fog_movement()
	_test_player_respawn_resets_velocity()

	if _failures > 0:
		push_error("Tests fallidos: %d" % _failures)
		quit(1)
	else:
		print("OK: Todas las pruebas headless pasaron correctamente.")
		quit(0)


func _assert(condition: bool, message: String) -> void:
	if not condition:
		_failures += 1
		push_error("ASSERT FAILED: %s" % message)


func _test_main_scene_loads() -> void:
	var packed := load("res://scenes/main.tscn") as PackedScene
	_assert(packed != null, "main.tscn debe cargarse como PackedScene")
	if packed:
		var instance := packed.instantiate()
		_assert(instance != null, "main.tscn debe instanciarse sin errores")
		if instance:
			_assert(instance.has_node("Player"), "main.tscn debe contener Player")
			_assert(instance.has_node("RisingFog"), "main.tscn debe contener RisingFog")
			_assert(instance.has_node("Watchtower"), "main.tscn debe contener Watchtower")
			instance.free()


func _test_rising_fog_movement() -> void:
	var fog_script := load("res://scripts/rising_fog.gd") as Script
	var fog := Area2D.new()
	fog.set_script(fog_script)
	root.add_child(fog)
	fog.global_position = Vector2(0, 200)
	fog._process(1.0)
	_assert(fog.global_position.y < 200.0, "La niebla debe ascender (disminuir Y) con el tiempo")
	fog.push_down(100.0)
	_assert(fog.global_position.y > 200.0, "push_down debe empujar la niebla hacia abajo")
	root.remove_child(fog)
	fog.free()


func _test_player_respawn_resets_velocity() -> void:
	var packed := load("res://scenes/player.tscn") as PackedScene
	var player := packed.instantiate()
	_assert(player != null, "player.tscn debe instanciarse como Player")
	if player:
		root.add_child(player)
		player.velocity = Vector2(150, 320)
		player.respawn_at(Vector2(40, -100))
		_assert(player.global_position == Vector2(40, -100), "respawn_at debe mover al jugador")
		_assert(player.velocity == Vector2.ZERO, "respawn_at debe reiniciar la velocidad")
		root.remove_child(player)
		player.free()
