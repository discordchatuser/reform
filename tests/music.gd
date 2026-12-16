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
	var ui = game.get_node("Debate")
	ui.go("reading")
	if not ui.reader.voice.is_empty():
		var narrated = await check_reader(ui.reader,music)
		print("Narration and hymn volume check: ",narrated)
		passed = passed and narrated
	else:
		print("Speech skipped. No English voice available.")
	music.stop()
	AudioServer.remove_bus_effect(0, 0)
	game.queue_free()
	await create_timer(.35).timeout
	quit(0 if passed else 1)

func check_reader(reader,music):
	var db = music.volume_db
	reader.listen.pressed.emit()
	var ok = reader.speaking and music.volume_db < db
	reader.listen.pressed.emit()
	ok = ok and reader.paused and music.volume_db==db
	reader.listen.pressed.emit()
	ok = ok and not reader.paused and music.volume_db < db
	reader.stop.pressed.emit()
	ok = ok and not reader.speaking and music.volume_db==db
	reader.listen.pressed.emit()
	reader.turn(1)
	ok = ok and not reader.speaking and music.volume_db==db and reader.passage.contains("Erasmus")
	reader.passage = "Grace."
	reader.listen.pressed.emit()
	await create_timer(.12).timeout
	ok = ok and reader.speaking and music.volume_db < db
	for i in 60:
		if not reader.speaking: break
		await create_timer(.1).timeout
	return ok and not reader.speaking and music.volume_db==db and music.playing
