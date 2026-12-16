extends SceneTree

const Text = preload("../game/chapter.gd")
var game
var ui
var pointer = false
var failed = false
var steps = 0

func _init():
	play.call_deferred()

func check(ok, message):
	if not ok:
		printerr("FAIL ",ui.page," ",ui.stage," • ",message)
		failed = true

func inspect():
	await process_frame
	await process_frame
	var boxes = []
	for c in ui.paper.get_children():
		var rect = c.get_rect()
		check(rect.end.x<=1441 and rect.end.y<=900, str(rect)+" outside viewport: "+c.text)
		if rect.position.y>530:
			for other in boxes:
				check(not other.intersects(rect),"overlap: "+c.text)
			boxes.append(rect)

func key(code):
	var e = InputEventKey.new()
	e.keycode = code
	e.pressed = true
	root.push_input(e,true)
	e = e.duplicate()
	e.pressed = false
	root.push_input(e,true)

func click(control):
	for value in [true,false]:
		var e = InputEventMouseButton.new()
		e.position = control.get_global_rect().get_center()
		e.button_index = MOUSE_BUTTON_LEFT
		e.pressed = value
		root.push_input(e,true)

func step(index, expected):
	var b = ui.actions[index]
	if pointer: click(b)
	elif index==0: key(KEY_ENTER)
	else: key(KEY_1+index)
	await inspect()
	check(ui.stage==expected,"expected "+expected)
	steps += 1
	if failed:
		quit(1)

func exercise(field,correct,count,after):
	if not pointer:
		for i in count:
			if i==correct: continue
			await step(i,"response")
			check(ui.status[1]=="Revise this line","unexpected verdict")
			await step(0,field)
	await step(correct,"response")
	check(ui.status[1]=="A line worth keeping","correct reply rejected")
	await step(0,after)

func play():
	game = load("res://game/main.tscn").instantiate()
	root.add_child(game)
	ui = game.get_node("Debate")
	await inspect()
	check(game.has_node("Luther") and game.has_node("Erasmus"),"missing models")
	var music = game.get_node("Music")
	check(music.playing and music.stream.loop and music.volume_db < 0,"background hymn")
	for pass_index in 2:
		pointer = pass_index==1
		await step(0,"scene")
		for p in 3:
			var r = Text.ROUNDS[p]
			check(game.active_page==p and game.illustration.get_child_count()>0,"illustration missing")
			if pointer: click(ui.paper.get_child(-2))
			else: key(KEY_N)
			await inspect()
			check(ui.notes,"notes inaccessible")
			if pointer: click(ui.actions[0])
			else: key(KEY_ESCAPE)
			await inspect()
			check(not ui.notes,"notes still open")
			await step(0,"evidence")
			await exercise("evidence",r.premise,3,"reply")
			await exercise("reply",r.answer,3,"counter")
			await exercise("counter",r.fair,2,"printed")
			check(ui.printed[p]==r.replies[r.answer][2],"printed line")
			check(game.ink.all(func(mark): return mark.visible),"ink missing")
			await step(0,"scene" if p<2 else "finish")
		if pointer:
			await step(1,"write")
			await step(0,"write")
			ui.writing.insert_text_at_caret("Grace is necessary. What gives us the will to respond?")
			await step(0,"end")
			check(ui.proof.begins_with("Grace is necessary"),"lost sentence")
		else:
			await step(0,"select")
			await step(2,"revise")
			await step(0,"finish")
			await step(0,"select")
			await step(1,"end")
		await step(0,"book")
		await step(0,"intro")
		check(ui.printed.is_empty() and ui.page==0 and ui.draft=="","stale replay")
		check(music.playing,"music stopped on replay")
	music.stop()
	game.queue_free()
	# Let the audio mixer release the playing stream before the test process exits.
	await create_timer(.35).timeout
	await process_frame
	print("Game input transitions: ",steps,". Passed: ",not failed)
	quit(1 if failed else 0)
