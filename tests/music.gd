extends SceneTree

func _init():
	run.call_deferred()

func run():
	var scene = load(ProjectSettings.get_setting("application/run/main_scene"))
	var game = scene.instantiate()
	var music = game.get_node("Music")
	var config = "user://test-music-%s.cfg"%Time.get_ticks_usec()
	music.settings_path = config
	var capture = AudioEffectCapture.new()
	capture.buffer_length = 2.0
	AudioServer.add_bus_effect(0, capture)
	root.add_child(game)
	var passed = music.songs.get_buttons().size()==6
	music.open()
	await process_frame
	passed = passed and music.panel.visible and music.level.has_focus()
	var original = music.volume_linear
	music.level.value = 34
	passed = passed and music.volume_linear>0 and music.volume_linear<original
	for song in music.songs.get_buttons():
		song.button_pressed = true
		await process_frame
		passed = passed and music.stream==music.TRACKS[song.text] and music.stream.loop
		music.seek(music.stream.get_length() - .19)
		await create_timer(.45).timeout
		capture.clear_buffer()
		await create_timer(.55).timeout
		var peak = 0.0
		for frame in capture.get_buffer(capture.get_frames_available()):
			peak = max(peak, abs(frame.x), abs(frame.y))
		print(song.text," peak ",peak)
		passed = passed and peak > .001 and peak < .55 and music.playing and music.get_playback_position()<3
	var last = music.stream
	music.panel.hide()
	for track in [music.INQUIRY,music.DISCOVERY,music.RESOLUTION]:
		music.cue(track)
		await create_timer(.34).timeout
		capture.clear_buffer()
		await create_timer(.22).timeout
		var peak = 0.0
		for frame in capture.get_buffer(capture.get_frames_available()):
			peak = max(peak,abs(frame.x),abs(frame.y))
		print(track.resource_path," peak ",peak)
		passed = passed and music.volume_linear==0 and peak>.001 and peak<.26 and music.playing
		var before = music.score.volume_linear
		music.level.value=17
		passed = passed and is_equal_approx(music.score.volume_linear,before*.25)
		music.level.value=34
		music.mute.button_pressed=true
		await create_timer(.15).timeout
		capture.clear_buffer()
		await create_timer(.12).timeout
		for frame in capture.get_buffer(capture.get_frames_available()):
			if frame.length()>.0001: passed=false
		music.mute.button_pressed=false
		if track==music.INQUIRY:
			music.score.seek(track.get_length()-.13)
			await create_timer(.38).timeout
			passed = passed and music.score.playing and music.score.get_playback_position()<1.0
			music.restore()
		else:
			passed = passed and not track.loop
			music.score.seek(track.get_length()-.22)
		await create_timer(.84).timeout
		passed = passed and not music.score.playing and music.stream==last and is_equal_approx(music.volume_linear,.34**2)
	print("Dramatic cues and hymn return: ",passed)
	music.reduced=true
	music.stop()
	await create_timer(.15).timeout
	capture.clear_buffer()
	music.accent()
	await create_timer(.17).timeout
	var cue = capture.get_buffer(capture.get_frames_available())
	var audible = false
	for frame in cue:
		if frame.length()>.001: audible = true
	music.mute.button_pressed = true
	music.accent()
	await create_timer(.13).timeout
	capture.clear_buffer()
	await create_timer(.22).timeout
	var silent = capture.get_frames_available()>0
	for frame in capture.get_buffer(capture.get_frames_available()):
		if frame.length()>.0001: silent = false
	print("Notebook sound and mute: ",audible and silent)
	passed = passed and music.volume_linear==0 and audible and silent
	AudioServer.remove_bus_effect(0, 0)
	game.queue_free()
	await create_timer(.35).timeout
	game = scene.instantiate()
	music = game.get_node("Music")
	music.settings_path = config
	root.add_child(game)
	passed = passed and music.reduced and music.stream==last and music.level.value==34 and music.mute.button_pressed and music.volume_linear==0
	music.mute.button_pressed = false
	passed = passed and is_equal_approx(music.volume_linear,.34**2)
	music.stop()
	game.queue_free()
	DirAccess.remove_absolute(ProjectSettings.globalize_path(config))
	await create_timer(.35).timeout
	print("Background music check: ", passed)
	quit(0 if passed else 1)
