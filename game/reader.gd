extends Control

const Text = preload("chapter.gd")
const INK = Color("372128")
const GOLD = Color("dfb477")
const RUSSET = Color("842e2a")
const TEAL = Color("20564f")
const LINE = Color("b18a50")
var spread := 0
var scroll_top := 0
var passage := ""
var scroll: ScrollContainer
@onready var ui = get_parent()

func _ready():
	hide()
	mouse_filter = MOUSE_FILTER_IGNORE

func _draw():
	draw_rect(Rect2(0,0,1440,900),Color("170d16c7"))
	draw_rect(Rect2(38,97,1364,680),Color("30131a"))
	draw_rect(Rect2(43,102,1354,670),Color("713136"))
	draw_rect(Rect2(50,109,1340,656),GOLD,false,1.5)
	if spread==0:
		draw_rect(Rect2(63,126,1314,620),Color("c4a375"))
		draw_rect(Rect2(68,119,1304,619),Color("fbefd4"))
		for y in [151,701]: draw_line(Vector2(116,y),Vector2(1324,y),LINE,1)
		return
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
	queue_redraw()
	var r = ui.chapter.ROUNDS[ui.page]
	var title = "John 6:35–45" if ui.modern else r.verse
	ui.caption("READING ROOM     /     "+ui.ROMAN[ui.page],68,39,290,19,GOLD,true)
	ui.caption(r.topic if spread else title,370,26,700,34,ui.CREAM,false,true)
	ui.caption("DEBATE" if spread else "SCRIPTURE",1100,39,260,18,GOLD,true,true)
	if spread==0:
		passage = ui.chapter.PASSAGE if ui.modern else r.scripture
		ui.caption((ui.chapter.BIBLE if ui.ancient else Text.BIBLE).to_upper(),120,169,660,17,RUSSET,true)
		ui.caption("Scroll or use ↑ ↓ to read",780,169,512,17,TEAL,true,true)
		scroll = ScrollContainer.new()
		scroll.position = Vector2(135,216)
		scroll.size = Vector2(1170,463)
		scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
		ui.paper.add_child(scroll)
		var body = ui.caption(passage,0,0,1130,25,INK)
		body.add_theme_constant_override("line_spacing",9)
		body.custom_minimum_size.x = 1120
		body.reparent(scroll,false)
		if ui.stage=="case" and ui.investigation.mode=="inspect":
			var target = ui.investigation.data.phrases[ui.investigation.clue]
			var index = passage.find(target)
			if index>=0: focus_line.call_deferred(body,index)
		else:
			scroll.set_deferred("scroll_vertical",scroll_top)
	else:
		for side in 2:
			var x = 113+side*652
			var color = RUSSET if side==0 else TEAL
			var author = "Erasmus of Rotterdam" if side==0 else "Martin Luther"
			var work = Text.ERASMUS if side==0 else Text.LUTHER
			var label = "TRANSLATED EXCERPT    /    "+("1524" if side==0 else "1525")
			var source
			var credit
			if ui.ancient:
				author = "Augustine" if side==0 else "Caelestius" if ui.page==2 else "Pelagius"
				label = "TRANSLATED EXCERPT" if side==0 else "TESTIMONY   /   TRANSLATED" if ui.page==2 else "FRAGMENT   /   TRANSLATED"
				source = r.augustine if side==0 else r.other
				work = source[0]
				credit = "Sermon quoted in NPNF I.5, Introduction" if ui.page==0 else "Augustine   ·   Nicene and Post-Nicene Fathers"
				if side==1:
					credit = ["Quoted by Augustine, On the Grace of Christ I.8","Quoted by Augustine, On the Grace of Christ I.5","Preserved by Augustine, On Original Sin II.3"][ui.page]
			elif ui.modern:
				author = "James White" if side==0 else "Leighton Flowers"
				label = "DEBATE PARAPHRASE    /    2024"
				source = r.white if side==0 else r.flowers
				work = source[0]
				credit = "First Lutheran Houston  ·  March 7, 2024"
			else:
				source = r.erasmus if side==0 else r.luther
				credit = (Text.ERASMUS_EDITION if side==0 else Text.LUTHER_EDITION)%source[0]
			ui.caption(label,x,181,558,16,color,true)
			ui.caption(author,x,217,555,37,INK)
			ui.caption(work,x,271,555,21,color)
			ui.caption(source[1] if ui.modern else "“"+source[1]+"”",x,329,558,24,INK)
			ui.caption("COMMENTARY",x,522,558,15,color,true)
			ui.caption(source[2],x,551,558,20,ui.MUTED)
			ui.caption(credit,x,657,558,15,color,true)
	var forward = "Compare speakers" if ui.modern else "Compare authors"
	if spread:
		forward = "Investigate the case" if ui.page==1 else "Answer the question"
		if ui.notes: forward = "Return to debate"
	var next = ui.button(forward+"   →",Rect2(1035,804,340,60),turn.bind(1),true)
	ui.actions.append(next)
	ui.button("←   Scripture" if spread else "←   Back",Rect2(65,804,212,60),turn.bind(-1))
	if ui.notes and not spread:
		ui.button("Return to debate",Rect2(290,804,208,60),close,false,true)
	ui.button("Music",Rect2(640,804,160,60),ui.music.open,false,true)
	next.grab_focus()

func focus_line(body,index):
	if not is_instance_valid(body) or body.get_parent()!=scroll: return
	var before = body.text.left(index)
	var font = body.get_theme_font("font")
	var height = font.get_multiline_string_size(before,HORIZONTAL_ALIGNMENT_LEFT,body.size.x,25).y
	scroll.scroll_vertical = int(height)-115

func _input(event):
	if not visible or not event is InputEventKey or not event.pressed: return
	match event.keycode:
		KEY_M:
			if not event.echo: ui.music.open()
		KEY_ESCAPE, KEY_N, KEY_LEFT, KEY_RIGHT:
			if not event.echo:
				if event.keycode==KEY_LEFT: turn(-1)
				elif event.keycode==KEY_RIGHT: turn(1)
				else: close()
		KEY_UP, KEY_DOWN, KEY_PAGEUP, KEY_PAGEDOWN:
			if spread: return
			var delta = 395 if event.keycode in [KEY_PAGEUP,KEY_PAGEDOWN] else 64
			scroll.scroll_vertical += -delta if event.keycode in [KEY_UP,KEY_PAGEUP] else delta
		_: return
	get_viewport().set_input_as_handled()

func turn(delta):
	if spread==0: scroll_top = scroll.scroll_vertical
	var target = spread+delta
	if target<0 or (ui.notes and target>1): close()
	elif target>1: ui.start_exchange()
	else:
		spread = target
		ui.refresh()

func close():
	if spread==0: scroll_top = scroll.scroll_vertical
	if ui.notes: ui.toggle_notes()
	else: ui.go("scene")
