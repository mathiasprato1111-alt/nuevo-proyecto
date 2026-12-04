extends Node
class_name SfxManager

## Generador ligero de efectos de sonido procedurales sin dependencias externas.

const SAMPLE_RATE := 22050

var _player: AudioStreamPlayer


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_player = AudioStreamPlayer.new()
	_player.volume_db = -8.0
	add_child(_player)


func play_jump() -> void:
	_play_tone(240.0, 440.0, 0.11, 0.25)


func play_brazier_lit() -> void:
	_play_tone(330.0, 660.0, 0.24, 0.3)


func play_crumble() -> void:
	_play_noise(0.18, 0.22)


func play_respawn() -> void:
	_play_tone(280.0, 140.0, 0.22, 0.25)


func play_victory() -> void:
	_play_tone(440.0, 880.0, 0.45, 0.35)


func _play_tone(freq_start: float, freq_end: float, duration: float, amp: float) -> void:
	var sample_count := int(SAMPLE_RATE * duration)
	var data := PackedByteArray()
	data.resize(sample_count * 2)

	var phase := 0.0
	for i in range(sample_count):
		var t := float(i) / float(sample_count)
		var freq := lerpf(freq_start, freq_end, t)
		var env := 1.0 - t
		phase += TAU * freq / float(SAMPLE_RATE)
		var sample := int(clampf(sin(phase) * amp * env, -1.0, 1.0) * 32767.0)
		data[i * 2] = sample & 0xFF
		data[i * 2 + 1] = (sample >> 8) & 0xFF

	_play_pcm(data)


func _play_noise(duration: float, amp: float) -> void:
	var sample_count := int(SAMPLE_RATE * duration)
	var data := PackedByteArray()
	data.resize(sample_count * 2)

	for i in range(sample_count):
		var t := float(i) / float(sample_count)
		var env := (1.0 - t) * (1.0 - t)
		var sample := int(clampf(randf_range(-1.0, 1.0) * amp * env, -1.0, 1.0) * 32767.0)
		data[i * 2] = sample & 0xFF
		data[i * 2 + 1] = (sample >> 8) & 0xFF

	_play_pcm(data)


func _play_pcm(data: PackedByteArray) -> void:
	var stream := AudioStreamWAV.new()
	stream.format = AudioStreamWAV.FORMAT_16_BITS
	stream.mix_rate = SAMPLE_RATE
	stream.stereo = false
	stream.data = data
	_player.stream = stream
	_player.play()
