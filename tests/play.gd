extends SceneTree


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
		var name = c.name if c is ScrollContainer else c.text
		check(rect.end.x<=1441 and rect.end.y<=900, str(rect)+" outside viewport: "+name)
		if ui.reader.visible or rect.position.y>530:
			for other in boxes:
				check(not other.intersects(rect),"overlap: "+name)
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

func navigate(label, code):
	if pointer:
		for c in ui.paper.get_children():
			if c is Button and c.text.contains(label):
				click(c)
				await inspect()
				return
		check(false,"missing "+label)
	else:
		key(code)
		await inspect()

func revisit():
	var stage = ui.stage
	var page = ui.page
	await navigate("Reading room",KEY_N)
	check(ui.notes and ui.reader.visible,"reading room inaccessible")
	await navigate("Return to debate",KEY_ESCAPE)
	check(not ui.notes and not ui.reader.visible and ui.stage==stage and ui.page==page,"lost place")

func read_round(r):
	await step(0,"reading")
	if not ui.modern or ui.page==0:
		check(ui.reader.spread==0,"missing continuous reading")
		var scroll = ui.reader.scroll
		var body = scroll.get_child(0)
		check(body.text==(ui.chapter.PASSAGE if ui.modern else r.scripture),"incomplete text")
		check(body.size.x<=scroll.size.x,"reading width")
		if ui.ancient:
			check(ui.paper.get_children().any(func(c):return c is Label and c.text.contains("KING JAMES")),"wrong edition")
		if ui.modern or (ui.ancient and ui.page==2):
			key(KEY_PAGEDOWN)
			await inspect()
			check(scroll.scroll_vertical>0,"scroll did not move")
		await navigate("→",KEY_RIGHT)
	check(ui.reader.spread==1,"missing comparison")
	var excerpt = r.other if ui.ancient else r.white if ui.modern else r.erasmus
	check(ui.paper.get_children().any(func(c): return c.text.contains(excerpt[1])),"missing author")
	if ui.ancient:
		for expected in [r.augustine[1],"Caelestius" if ui.page==2 else "Pelagius"]:
			check(ui.paper.get_children().any(func(c):return c is Label and c.text.contains(expected)),"missing witness or quotation")
	await navigate("Scripture",KEY_LEFT)
	check(ui.reader.spread==0,"previous page")
	await step(0,"reading")
	if ui.page==1:
		await step(0,"case")
	else:
		await step(0,"evidence")

func exercise(field,correct,count,after):
	await revisit()
	if not pointer:
		for i in count:
			if i==correct: continue
			await step(i,"response")
			check(ui.status[1]=="Revise this line","unexpected verdict")
			await step(0,field)
	await step(correct,"response")
	check(ui.status[1]=="A line worth keeping","correct reply rejected")
	await step(0,after)

func act(i, mode):
	await step(i,"case")
	check(ui.investigation.mode==mode,"expected "+mode)

func investigate():
	var c = ui.investigation
	var route = 1 if pointer else 0
	check(c.pinned.is_empty() and c.earned.is_empty(),"case not fresh")
	if ui.ancient: check(game.tablet.text.contains("…"),"missing damaged tablet")
	await act(4,"press")
	await act(0,"explore")
	await act(3,"notes")
	await act(1,"inspect")
	await act(1,"inspect")
	check(ui.notes and ui.reader.visible and ui.reader.passage.contains(c.data.phrases[1]),"reading context")
	await navigate("Return to debate",KEY_ESCAPE)
	check(c.mode=="inspect" and c.clue==1,"inspection lost")
	await act(0,"explore")
	for i in [0,2,1]:
		await act(i,"inspect")
		if not ui.modern and i!=1:
			await act(1,"inspect")
			check(ui.notes and ui.reader.spread==1,"wrong author context")
			await navigate("Return to debate",KEY_ESCAPE)
		check(game.camera.size<6.65 and game.clue_light.is_visible_in_tree() and game.clue_light.light_energy>0,"inspection framing and light")
		await act(0,"explore")
	check(c.pinned.size()==3 and is_equal_approx(game.camera.size,6.65),"pin or framing")
	await act(5+route,"notes")
	var order = [1,0,2] if route==0 else ([0,2,1] if ui.modern else [2,1,0])
	await act(order[1],"retry")
	await act(0,"notes")
	check(c.matched==0 and c.route==route,"mistaken evidence advanced")
	await revisit()
	for i in 3:
		await act(order[i],"found")
		check(c.matched==i+1,"wrong evidence")
		if order[i]!=2:
			await act(1,"bonus")
			await act(0,"found")
		await act(0,"file" if i==2 else "notes")
	check(c.earned.size()==2,"insight missing")
	await act(0,"file")
	check(c.filed==0,"misattributed line passed")
	await act(3,"file")
	check(ui.notes and ui.reader.spread==1,"comparison lost")
	await navigate("Return to debate",KEY_ESCAPE)
	var owners = [1,2,0] if ui.modern else [2,0,1]
	for i in 3: await act(owners[i],"closed" if i==2 else "file")
	await act(1,"bonus")
	await act(0,"closed")
	check(c.earned.size()==3 and c.earned.has(2) and ui.printed.size()==2,"missing closing record")
	await step(0,"printed")
	check(is_equal_approx(game.camera.size,6.65),"case framing leaked")
	if ui.ancient: check(game.tablet.text=="TO WILL\nAND TO DO" and "to will and to do" in ui.printed[1],"missing restored verb")
	elif ui.modern: check(game.topic.text==c.data.board,"hall board unchanged")
	else: check(game.proof_type.text=="CAN?" and "duty" in ui.printed[1],"unchanged printer’s proof")

func play():
	game = load("res://game/main.tscn").instantiate()
	root.add_child(game)
	ui = game.get_node("Debate")
	await inspect()
	check(game.has_node("Luther") and game.has_node("Erasmus"),"missing models")
	var music = game.get_node("Music")
	check(music.playing and music.stream.loop and music.volume_db <= 0,"background hymn")
	for pass_index in 6:
		var index = floori(pass_index/2.0)
		var modern = index==1
		pointer = pass_index%2==1
		await step(index,"intro")
		check(ui.modern==modern and ui.ancient==(index==2) and game.get_node("Luther").visible==(index==0),"wrong chapter")
		if modern: check(game.hall.visible and game.hall.has_node("White") and game.hall.has_node("Flowers"),"missing speakers")

		await step(0,"scene")
		if index==2:
			check(game.archive.visible and not game.hall.visible and game.archive.has_node("Augustine") and game.archive.has_node("Pelagius"),"missing archive")
		for p in 3:
			var r = ui.chapter.ROUNDS[p]
			check(game.active_page==p and (index!=0 or game.illustration.get_child_count()>0),"illustration missing")
			await read_round(r)
			if p==1:
				await investigate()
			else:
				await exercise("evidence",r.premise,3,"reply")
				await exercise("reply",r.answer,3,"counter")
				await exercise("counter",r.fair,2,"printed")
				check(ui.printed[p]==r.replies[r.answer][2],"printed line")
			if index==0: check(game.ink.all(func(mark): return mark.visible),"ink missing")
			await step(0,"scene" if p<2 else "finish")
			if p==1:
				var c = ui.investigation
				check(ui.paper.get_children().any(func(item):return item.text==c.data.next[c.route]),"no carryover")
		if pointer:
			await step(1,"write")
			await step(0,"write")
			ui.writing.insert_text_at_caret("Grace is necessary. What gives us the will to respond?")
			await process_frame
			await revisit()
			check(ui.writing.text.begins_with("Grace is necessary"),"lost draft")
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
		check(ui.investigation.earned.is_empty() and ui.investigation.pinned.is_empty(),"stale case")
		await navigate("Chapters",KEY_TAB)
		if not pointer:
			key(KEY_TAB)
			key(KEY_ENTER)
		await inspect()
		check(ui.stage=="menu","chapter selector unavailable")
		check(game.get_node("Luther").visible and (not game.archive or not game.archive.visible),"archive visible on menu")
	ui.select_chapter(0)
	ui.go("write")
	await inspect()
	ui.writing.text = "Discard this answer"
	await navigate("Chapters",KEY_TAB)
	var dialog = ui.find_children("*","ConfirmationDialog",false,false)[0]
	dialog.confirmed.emit()
	dialog.hide()
	await inspect()
	check(ui.stage=="menu" and ui.draft.is_empty(),"discarded draft survived chapter exit")
	ui.select_chapter(1)
	ui.go("write")
	await inspect()
	check(ui.writing.text.is_empty(),"old draft reached the next chapter")
	music.stop()
	game.queue_free()
	# Let the audio mixer release the playing stream before the test process exits.
	await create_timer(.35).timeout
	await process_frame
	print("Game input transitions: ",steps,". Passed: ",not failed)
	quit(1 if failed else 0)
