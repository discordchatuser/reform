extends Control

const Text = preload("chapter.gd")
const INK = Color("372128")
const GOLD = Color("dfb477")
const RUSSET = Color("842e2a")
const TEAL = Color("20564f")
const LINE = Color("b18a50")
var spread := 0
var voice := ""
var passage := ""
var utterance := 0
var speaking := false
var paused := false
var listen: Button
var stop: Button
var original_volume: float
@onready var ui = get_parent()
@onready var music = ui.get_node("../Music")

func _ready():
	hide()
	mouse_filter = MOUSE_FILTER_IGNORE
	if DisplayServer.has_feature(DisplayServer.FEATURE_TEXT_TO_SPEECH):
		DisplayServer.tts_set_utterance_callback(DisplayServer.TTS_UTTERANCE_ENDED, finished)
		DisplayServer.tts_set_utterance_callback(DisplayServer.TTS_UTTERANCE_CANCELED, finished)

func _exit_tree():
	stop_reading()
	if DisplayServer.has_feature(DisplayServer.FEATURE_TEXT_TO_SPEECH):
		DisplayServer.tts_set_utterance_callback(DisplayServer.TTS_UTTERANCE_ENDED, Callable())
		DisplayServer.tts_set_utterance_callback(DisplayServer.TTS_UTTERANCE_CANCELED, Callable())

func _draw():
	draw_rect(Rect2(0,0,1440,900),Color("170d16c7"))
	draw_rect(Rect2(38,97,1364,680),Color("30131a"))
	draw_rect(Rect2(43,102,1354,670),Color("713136"))
	draw_rect(Rect2(50,109,1340,656),GOLD,false,1.5)
	for side in [-1,1]:
		var x = 720 if side==1 else 68
		for i in range(4,0,-1):
			draw_rect(Rect2(x+side*i*2,119+i*4,652,619),Color("c4a375") if i%2 else Color("edd1a1"))
		draw_rect(Rect2(x,119,652,619),Color("fbefd4"))
		for i in 30:
			draw_rect(Rect2(720+side*i,119,side*1.1,619).abs(),Color(.27,.11,.06,.2*pow(1.0-i/30.0,2)))
		for y in [151,696]:
			draw_line(Vector2(x+42,y),Vector2(x+610,y),LINE,1)
			var mid = Vector2(x+326,y)
			draw_colored_polygon(PackedVector2Array([mid+Vector2(-10,0),mid+Vector2(0,-5),mid+Vector2(10,0),mid+Vector2(0,5)]),RUSSET)
	draw_colored_polygon(PackedVector2Array([Vector2(1283,105),Vector2(1317,105),Vector2(1317,180),Vector2(1300,166),Vector2(1283,180)]),RUSSET)

func show_spread():
	show()
	var r = Text.ROUNDS[ui.page]
	var authors = spread==r.scripture.size()
	ui.caption("READING ROOM     /     "+ui.ROMAN[ui.page],68,39,315,19,GOLD,true)
	ui.caption(r.topic,389,26,662,34,ui.CREAM,false,true)
	ui.caption("SPREAD   %d   /   %d"%[spread+1,r.scripture.size()+1],1100,39,260,18,GOLD,true,true)
	passage = ""
	for side in 2:
		var x = 113 + side*652
		if authors:
			var author = "Erasmus of Rotterdam" if side==0 else "Martin Luther"
			var source = r.erasmus if side==0 else r.luther
			var edition = Text.ERASMUS_EDITION if side==0 else Text.LUTHER_EDITION
			var color = RUSSET if side==0 else TEAL
			ui.caption("TRANSLATED EXCERPT    /    "+("1524" if side==0 else "1525"),x,181,558,16,color,true)
			ui.caption(author,x,217,555,37,INK)
			ui.caption(Text.ERASMUS if side==0 else Text.LUTHER,x,271,555,23,color)
			ui.caption("“"+source[1]+"”",x,329,558,24,INK)
			ui.caption("COMMENTARY",x,522,558,15,color,true)
			ui.caption(source[2],x,551,558,20,ui.MUTED)
			ui.caption(edition%source[0],x,657,558,15,color,true)
			passage += author+". "+source[1]+"\n"
		else:
			var leaf = r.scripture[spread][side]
			ui.caption("SCRIPTURE    /    "+Text.BIBLE.to_upper(),x,181,558,16,RUSSET,true)
			ui.caption(leaf[0],x,219,558,36,INK)
			passage += leaf[0]+". "
			var y = 299
			var font_size = 22 if leaf[1].length()>285 else 25
			for line in leaf[1].split("\n"):
				var verse = line.split("  ",true,1)
				ui.caption(verse[0],x,y+3,39,18,RUSSET,true)
				var words = ui.caption(verse[1],x+44,y,514,font_size,INK)
				words.add_theme_constant_override("line_spacing",7)
				y += words.get_minimum_size().y+15
				passage += verse[1]+" "
			passage += "\n"
		ui.caption("—    %d    —"%(spread*2+side+1),x,705,558,15,ui.MUTED,true,true)
	var forward = "Compare authors" if spread==r.scripture.size()-1 else "Next pages"
	if authors: forward = "Return to debate" if ui.notes else "Answer the question"
	var next = ui.button(forward+"   →",Rect2(1035,804,340,60),turn.bind(1),true)
	ui.actions.append(next)
	ui.button("←   Previous" if spread else "←   Back",Rect2(65,804,202,60),turn.bind(-1))
	if ui.notes and not authors:
		ui.button("Return to debate",Rect2(279,804,196,60),close,false,true)
	if voice.is_empty() and DisplayServer.has_feature(DisplayServer.FEATURE_TEXT_TO_SPEECH):
		var voices = DisplayServer.tts_get_voices_for_language("en")
		if not voices.is_empty(): voice = voices[0]
	if voice.is_empty():
		ui.caption("No local English voice available",500,822,448,17,GOLD,true,true)
	else:
		listen = ui.button("Read aloud",Rect2(509,804,235,60),toggle_speech)
		stop = ui.button("Stop",Rect2(758,804,146,60),stop_reading)
		stop.disabled = true
	next.grab_focus()

func _input(event):
	if not visible or not event is InputEventKey or not event.pressed or event.echo: return
	# Handle page keys before the focused buttons consume them for focus travel.
	match event.keycode:
		KEY_ESCAPE, KEY_N: close()
		KEY_LEFT: turn(-1)
		KEY_RIGHT: turn(1)
		_: return
	get_viewport().set_input_as_handled()

func turn(delta):
	stop_reading()
	var target = spread+delta
	if target<0 or (ui.notes and target>Text.ROUNDS[ui.page].scripture.size()):
		close()
	elif target>Text.ROUNDS[ui.page].scripture.size():
		ui.go("evidence")
	else:
		spread = target
		ui.refresh()

func close():
	stop_reading()
	if ui.notes: ui.toggle_notes()
	else: ui.go("scene")

func toggle_speech():
	if not speaking:
		original_volume = music.volume_db
		utterance += 1
		speaking = true
		DisplayServer.tts_speak(passage,voice,75,1.0,.92,utterance)
	elif paused:
		DisplayServer.tts_resume()
		paused = false
	else:
		DisplayServer.tts_pause()
		paused = true
	listen.text = "Resume" if paused else "Pause"
	stop.disabled = false
	music.volume_db = original_volume if paused else original_volume-16

func stop_reading():
	if speaking:
		DisplayServer.tts_stop()
		finished(utterance)

func finished(id):
	if id!=utterance or not speaking: return
	speaking = false
	paused = false
	music.volume_db = original_volume
	if is_instance_valid(listen):
		listen.text = "Read aloud"
		if stop.has_focus(): listen.grab_focus()
		stop.disabled = true
