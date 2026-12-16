extends SceneTree

func _init():
	run.call_deferred()

func run():
	var game = load(ProjectSettings.get_setting("application/run/main_scene")).instantiate()
	var capture = AudioEffectCapture.new()
	capture.buffer_length = 2.0
	AudioServer.add_bus_effect(0, capture)
	root.add_child(game)
	var music = game.get_node("Music")
	await create_timer(1.0).timeout
	var peak = 0.0
	for frame in capture.get_buffer(capture.get_frames_available()):
		peak = max(peak, abs(frame.x), abs(frame.y))
	music.seek(music.stream.get_length() - 0.5)
	await create_timer(1.5).timeout
	var position = music.get_playback_position()
	var passed = peak > .001 and peak < .55 and music.playing and position > 0 and position < 3
	print("Background music check: ", passed)
	music.stop()
	AudioServer.remove_bus_effect(0, 0)
	game.queue_free()
	await create_timer(.35).timeout
	quit(0 if passed else 1)
