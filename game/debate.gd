extends Control

const Text = preload("chapter.gd")
const INK = Color("10192b")
const RED = Color("aa263d")
const CREAM = Color("fff4dc")
const GOLD = Color("ffcc75")
const TINT = Color("203552")
const MUTED = Color("704d3e")
const NAMES = [["Martin Luther","Erasmus"],["James White","Leighton Flowers"],["Augustine of Hippo","Pelagius"]]
const ROMAN = ["I","II","III"]
var drama = preload("drama.gd").new()
var serif := SystemFont.new()
var sans := SystemFont.new()
var actions := []
var page := 0
const John = preload("john.gd")
const Hippo = preload("hippo.gd")
var chapter_index := 0
var chapter:
	get: return [Text,John,Hippo][chapter_index]
var modern: bool:
	get: return chapter_index==1
var ancient: bool:
	get: return chapter_index==2
var stage := "menu"
@onready var music = get_node("../Music")
var investigation = preload("investigation.gd").new(self)
var reader = preload("reader.gd").new()
var notes := false
var help_open := false
var next_label: String
var next_stage: String
var picked := 0
var draft := ""
var proof := ""
var printed := []
var paper := Control.new()
var writing: LineEdit
var status := ["","",""]

func _ready():
	serif.font_names = PackedStringArray(["Georgia","Palatino","Times New Roman","DejaVu Serif"])
	sans.font_names = PackedStringArray(["Avenir Next","Helvetica Neue","Segoe UI","DejaVu Sans"])
	sans.font_weight = 650
	add_child(drama)
	add_child(reader)
	add_child(paper)
	paper.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	paper.mouse_filter = Control.MOUSE_FILTER_IGNORE
	get_parent().ready.connect(refresh, CONNECT_ONE_SHOT)

func _draw():
	if reader.visible: return
	if stage=="menu" and not help_open:
		draw_colored_polygon(PackedVector2Array([Vector2(719,0),Vector2(1440,0),Vector2(1440,900),Vector2(565,900)]),INK)
		draw_line(Vector2(707,0),Vector2(553,900),GOLD,4,true)
		draw_line(Vector2(718,0),Vector2(564,900),RED,14,true)
		draw_colored_polygon(PackedVector2Array([Vector2(0,691),Vector2(591,691),Vector2(555,900),Vector2(0,900)]),Color("0b1528fa"))
		draw_rect(Rect2(0,691,590,4),GOLD)
		for i in 3:
			var y=269+i*148
			draw_rect(Rect2(713,y,84,118),RED)
			draw_rect(Rect2(713,y,84,118),GOLD,false,1)
			diamond(Vector2(755,y+23),5,GOLD)
			diamond(Vector2(755,y+95),5,GOLD)
		for y in [229,740]:
			draw_line(Vector2(714,y),Vector2(1364,y),Color("887352"),1.5)
			diamond(Vector2(1039,y),6,GOLD)
		return
	draw_rect(Rect2(0,0,1440,69),INK)
	draw_rect(Rect2(0,67,1440,2),GOLD)
	draw_rect(Rect2(0,519,1440,381),INK)
	draw_rect(Rect2(0,519,1440,4),GOLD)
	draw_rect(Rect2(20,539,1400,342),Color("92774f"),false,1.5)
	draw_rect(Rect2(22,541,667,337),Color("15233a"))
	draw_line(Vector2(691,540),Vector2(691,881),Color("92774f"),1.5)
	for x in [20,691,1420]:
		for y in [539,881]: diamond(Vector2(x,y),6,GOLD)
	draw_colored_polygon(PackedVector2Array([Vector2(21,551),Vector2(665,551),Vector2(642,591),Vector2(21,591)]),RED)
	if stage=="case" and not help_open:
		investigation.draw()
	for i in 3:
		diamond(Vector2(645+i*37,35),9,GOLD if i<=page else Color("524355"))
		if i==page: diamond(Vector2(645+i*37,35),5,INK)

func diamond(p,r,color):
	draw_colored_polygon(PackedVector2Array([p+Vector2.UP*r,p+Vector2.RIGHT*r,p+Vector2.DOWN*r,p+Vector2.LEFT*r]),color)

func caption(text, x, y, width, size_px, color=INK, small=false, centered=false):
	var label = Label.new()
	label.position = Vector2(x,y)
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.add_theme_font_override("font",sans if small else serif)
	label.add_theme_font_size_override("font_size",size_px)
	label.add_theme_color_override("font_color",color)
	label.add_theme_constant_override("line_spacing",4)
	if centered: label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.size = Vector2(width,0)
	label.text = text
	paper.add_child(label)
	return label

func style(bg, edge, thickness):
	var box = StyleBoxFlat.new()
	box.bg_color = bg
	box.border_color = edge
	box.set_border_width_all(thickness)
	box.set_content_margin_all(12)
	box.set_corner_radius_all(2)
	return box

func button(text, rect, callback, primary=false, compact=false):
	var b = Button.new()
	b.text = text
	b.position = rect.position
	b.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	b.add_theme_font_override("font",sans)
	b.add_theme_font_size_override("font_size",16 if compact else 21)
	var flat = style(RED if primary else TINT, GOLD if primary else Color("76849a"), 2 if primary else 1)
	if not compact:
		flat.border_width_left = 7
		flat.content_margin_left = 21
		flat.content_margin_right = 19
	b.add_theme_stylebox_override("normal",flat)
	b.add_theme_stylebox_override("hover",style(Color("375576"),GOLD,2))
	b.add_theme_stylebox_override("pressed",style(RED,GOLD,2))
	b.add_theme_stylebox_override("focus",style(Color.TRANSPARENT,GOLD,3))
	for key in ["font_color","font_focus_color","font_hover_color","font_pressed_color"]: b.add_theme_color_override(key,CREAM)
	b.pressed.connect(callback)
	paper.add_child(b)
	b.size = rect.size
	return b

func text_panel(kicker, heading, body):
	caption(kicker.to_upper(),49,559,584,16,CREAM,true)
	caption(heading,49,597,622,34 if heading.length()<31 else 29,CREAM)
	var line=caption(body,51,650,617,22 if body.length()<180 else 20,Color("e6eafa"))
	if stage in ["scene","reply","counter","response","case","end"] and not help_open:
		drama.dialogue = line

func options(lines, callback):
	var gap = 12
	var height = 87 if lines.size()==3 else 108
	var top = 710-(lines.size()*(height+gap)-gap)*.5
	for i in lines.size():
		var b = button(str(i+1)+"   ·   "+lines[i],Rect2(734,top+i*(height+gap),646,height),callback.bind(i))
		actions.append(b)

func proceed(text, callback):
	actions.append(button(text,Rect2(736,777,640,70),callback,true))

func aside(text, heading="PRINTER’S NOTE"):
	caption(heading,737,564,642,16,GOLD,true)
	caption(text,736,602,644,19 if text.length()>215 else 21,CREAM)

func menu():
	caption("Reformation",55,706,516,68,CREAM)
	caption("D E B A T E S    I N    T H E O L O G Y",61,812,505,17,GOLD,true)
	caption("THE   DISPUTATIONS",736,78,630,18,GOLD,true)
	caption("Choose a case",732,118,659,62,CREAM)
	var cases = [investigation.SHOP.title,investigation.HALL.title,Hippo.CASE.title]
	for i in 3:
		caption(ROMAN[i],713,304+i*148,84,33,CREAM,false,true)
		var names = ["Luther and Erasmus","White and Flowers","Augustine and the Pelagians"][i]
		var b = button(cases[i]+"\n"+names,Rect2(797,269+i*148,570,118),select_chapter.bind(i))
		b.add_theme_font_override("font",serif)
		b.add_theme_font_size_override("font_size",25)
		b.mouse_entered.connect(b.grab_focus)
		b.focus_entered.connect(preview.bind(i))
		actions.append(b)
	button("Music",Rect2(714,785,152,56),music.open,false,true)
	button("How to play",Rect2(879,785,204,56),toggle_help,false,true)
	motion_button(Rect2(1097,785,270,56))

func preview(index):
	get_parent().select_room(index)
	get_parent().portrait(-1,true)
	for i in actions.size():
		actions[i].add_theme_stylebox_override("normal",style(RED if i==index else TINT,GOLD if i==index else Color("52607a"),1))

func motion_button(rect):
	button("Motion   ·   "+("Reduced" if music.reduced else "Full"),rect,toggle_motion,false,true)

func toggle_motion():
	music.reduced = not music.reduced
	if music.reduced: get_parent().finish_motion()
	music.update_music()
	refresh()

func select_chapter(index):
	chapter_index = index
	get_parent().select_room(index)
	go("intro")

func start_exchange():
	if page==1: investigation.begin()
	else: go("evidence")

func go(next):
	if stage=="case" and next!="case": get_parent().frame_clue(-1)
	reader.spread = 1 if modern and page>0 and next=="reading" else 0
	stage = next
	notes = false
	refresh(true)

func clear_paper():
	if writing: draft = writing.text
	for child in paper.get_children():
		paper.remove_child(child)
		child.queue_free()
	actions.clear()
	writing = null

func refresh(animate=false):
	drama.stop()
	clear_paper()
	queue_redraw()
	if notes or stage=="reading":
		music.restore()
		reader.show_spread()
		return
	reader.hide()
	if stage=="menu":
		music.restore()
		menu()
		actions[0].grab_focus()
		return
	get_parent().frame_clue(-1)
	var r = chapter.ROUNDS[page]
	var closing_question = ["The reader’s question","An audience question","The courier’s question"][chapter_index]
	caption("Reformation",33,13,251,33,CREAM)
	caption(["I     /     1524 – 1525","II     /     2024","III     /     AD 418"][chapter_index],265,24,170,16,GOLD,true)
	button("Chapters",Rect2(792,11,114,46),confirm_menu,false,true)
	motion_button(Rect2(442,11,166,46))
	button("Music",Rect2(917,11,107,46),music.open,true,true)
	match stage:
		"case": investigation.render()
		"intro" when ancient:
			text_panel("Chapter III   /   Hippo","Augustine and the Pelagians",chapter.INTRO)
			aside(chapter.MISSION,"THE ARCHIVE")
			proceed("Begin as copyist   →",go.bind("scene"))
		"intro" when modern:
			text_panel("Chapter II   /   Houston","Does John 6:44 teach election?",chapter.INTRO)
			aside(chapter.MISSION,"THE MODERATOR")
			proceed("Begin as moderator   →",go.bind("scene"))
		"intro":
			text_panel("A controversy in print","Who takes the first step?",chapter.INTRO)
			aside(chapter.MISSION,"THE PRINT SHOP")
			proceed("Begin as Luther   →",go.bind("scene"))
		"scene":
			text_panel(("Page " if chapter==Text else "Exchange ")+ROMAN[page]+"   /   "+r.topic,r.title,r.scene)
			if page==2 and investigation.filed==3:
				aside(investigation.data.next[investigation.route],"FROM YOUR NOTEBOOK   /   "+investigation.data.routes[investigation.route][0].to_upper())
			else: aside(r.gloss,"IN THE MARGIN")
			proceed("Compare the speakers   →" if modern and page>0 else "Read the passage   →",go.bind("reading"))
		"evidence":
			text_panel("Study question    /    "+r.topic,r.verse,r.reading+"\n"+r.prompt)
			options(r.evidence.map(func(x): return x[0]),choose)
		"reply":
			text_panel(["Erasmus","Moderator","Copyist"][chapter_index]+"   /   "+r.topic,["Your reply, Martin?","Your follow-up?","What will you record?"][chapter_index],r.question)
			options(r.replies.map(func(x): return x[0]),choose)
		"counter":
			text_panel("Compare the readings",r.title,r.challenge)
			options(r.counter.map(func(x): return x[0]),choose)
		"response":
			text_panel(status[0],status[1],status[2])
			aside(proof,"YOUR NOTES" if chapter!=Text else "PROOF   "+ROMAN[page]+"    /    FRESH INK")
			proceed(next_label,go.bind(next_stage))
		"printed":
			text_panel("Exchange "+ROMAN[page]+"   /   Recap" if chapter!=Text else "Proof "+ROMAN[page]+"   /   Printed",r.title,r.argument)
			var heading = ["THE PRINTED LINE","MODERATOR’S NOTES","ARCHIVE ENTRY"][chapter_index]
			if page==1: heading = ["CORRECTED MARGIN    /    OUGHT   ·   CAN?","CORRECTED RECORD","RESTORED   /   TO WILL AND TO DO"][chapter_index]
			aside(printed[page],heading)
			var label = "Meet the reader" if page==2 else "Turn the page"
			if ancient: label = "Meet the courier" if page==2 else "Open the next file"
			if modern: label = "Audience question" if page==2 else "Next exchange"
			proceed(label+"   →",advance)
		"finish":
			text_panel(["A copy leaves the press","Closing discussion","The last dispatch"][chapter_index],closing_question,chapter.FINAL)
			options(["Choose a reply","Write my own sentence"],func(i): go("select" if i==0 else "write"))
		"select":
			text_panel("One last exchange",closing_question,chapter.FINAL)
			options(chapter.ENDINGS.map(func(x): return x[0]),choose)
		"write":
			text_panel("In your own words",closing_question,chapter.FINAL+"\nCompare your sentence with the model answer. Your text stays here and is never graded.")
			caption("YOUR SENTENCE",736,577,618,17,GOLD,true)
			writing = LineEdit.new()
			writing.position = Vector2(736,625)
			writing.size = Vector2(640,68)
			writing.add_theme_font_size_override("font_size",23)
			writing.placeholder_text = "Both agree that…"
			writing.text = draft
			writing.max_length = 180
			writing.add_theme_stylebox_override("normal",style(INK,GOLD,2))
			writing.add_theme_color_override("font_color",CREAM)
			writing.text_submitted.connect(func(_value): compare())
			paper.add_child(writing)
			proceed("Compare my sentence   →",compare)
			actions.append(button("Choose a reply instead",Rect2(736,704,640,58),go.bind("select"),false,true))
		"revise":
			text_panel("Check your summary" if chapter!=Text else "A reader objects","Check your explanation",chapter.ENDINGS[picked][1])
			aside(chapter.ENDINGS[picked][0],"YOUR ANSWER")
			proceed("Try the question again",go.bind("finish"))
		"end":
			text_panel("Chapter "+ROMAN[chapter_index]+"   /   Complete",["A reply for the reader","Your closing remarks","Your dispatch"][chapter_index],chapter.SUMMARY)
			aside(proof,"YOUR SENTENCE" if not draft.is_empty() else "YOUR ANSWER")
			proceed("Review your notes   →" if chapter!=Text else "Read the three proofs   →",go.bind("book"))
		"book":
			text_panel(["The bound copy","Moderator’s notes","The archive at Hippo"][chapter_index],["Who takes the first step?","Does John 6:44 settle it?","What does grace do?"][chapter_index],printed[0]+"\n\n"+printed[1])
			aside(printed[2],"III    /    "+["ELECTION","LEARNING","ADAM AND CHRIST"][chapter_index])
			proceed("Replay chapter",replay)
	if stage not in ["menu","intro","end","book"]:
		button("Reading room",Rect2(1040,11,196,46),toggle_notes,true,true)
	button("How to play",Rect2(1250,11,164,46),toggle_help,true,true)
	drama.stage_view(animate)
	if animate and drama.event=="turn":
		music.cue(music.DISCOVERY)
	elif animate and drama.event=="resolve":
		music.cue(music.RESOLUTION)
	elif stage=="case" and investigation.in_session():
		music.cue(music.INQUIRY)
	else:
		music.restore()
	if writing: writing.grab_focus()
	else: actions[0].grab_focus()

func choose(i):
	var r = chapter.ROUNDS[page]
	picked = i
	if stage=="select":
		draft = ""
		proof = chapter.ENDINGS[i][0]
		go("end" if i==1 else "revise")
		return
	var correct = i == {"evidence": r.premise, "reply": r.answer, "counter": r.fair}[stage]
	var line = r.replies[i] if stage=="reply" else r[stage][i]
	proof = line[2] if stage=="reply" else line[0]
	var speaker = "Erasmus" if stage=="reply" else "The apprentice"
	status = [[speaker,"Moderator’s notes","Copyist’s notes"][chapter_index], "A line worth keeping" if correct else "Revise this line",line[1]]
	next_label = "Try another line"
	next_stage = stage
	if correct:
		match stage:
			"evidence":
				next_label = "Ask a follow-up   →" if chapter!=Text else "Hear Erasmus   →"
				next_stage = "reply"
			"reply":
				next_label = "Test the argument   →" if chapter!=Text else "Consider his objection   →"
				next_stage = "counter"
			"counter":
				next_label = "Review the exchange   →" if chapter!=Text else "Read the printed page   →"
				next_stage = "printed"
				printed.append(r.replies[r.answer][2])
	get_parent().print_page(page,{"evidence":2,"reply":6,"counter":10}[stage] if correct else 1)
	go("response")

func advance():
	if page==2: go("finish")
	else:
		page += 1
		if not modern: reader.scroll_top = 0
		get_parent().print_page(page,0)
		go("scene")

func compare():
	draft = writing.text
	if draft.strip_edges().is_empty():
		writing.placeholder_text = "Enter a sentence or choose a reply below"
		writing.clear()
		writing.grab_focus()
		return
	proof = draft.strip_edges()
	go("end")

func confirm_menu():
	if stage in ["intro","book","end"]:
		replay(true)
		return
	var prompt = ConfirmationDialog.new()
	prompt.dialog_text = "Return to chapters? This will clear your current answers."
	prompt.confirmed.connect(replay.bind(true))
	prompt.close_requested.connect(prompt.queue_free)
	prompt.visibility_changed.connect(func():
		if not prompt.visible: prompt.queue_free())
	add_child(prompt)
	prompt.popup_centered()

func replay(menu=false):
	investigation.reset()
	printed.clear()
	proof = ""
	page = 0
	reader.scroll_top = 0
	if menu:
		chapter_index = 0
		get_parent().select_room(0)
	else: get_parent().print_page(0,0)
	go("menu" if menu else "intro")
	draft = ""

func toggle_notes():
	reader.spread = 0
	notes = not notes
	refresh()

func toggle_help():
	music.restore()
	drama.stop()
	help_open = not help_open
	queue_redraw()
	if not help_open:
		refresh()
		return
	clear_paper()
	caption("Reformation",60,14,336,31,CREAM)
	text_panel("Debates in theology","How to play","In the second exchange, examine each line and press for details. Inspect the room and pin clues. Challenge the inference or concede the premise, then present the evidence.")
	aside("Choose with numbers or Tab and Enter. Space or a click on the text skips effects. Motion toggles reduced effects. M opens music. N opens readings. Scroll with ↑ ↓ and turn with ← →. Esc returns.","KEYBOARD AND MOUSE")
	proceed("Return",toggle_help)
	actions[0].grab_focus()

func skip_action():
	if music.score.stream!=music.INQUIRY: music.restore()
	drama.finish()
	get_parent().finish_motion()

func _input(event):
	if reader.visible or writing or help_open: return
	if event is InputEventKey and event.pressed and not event.echo and stage=="case" and investigation.mode=="testimony" and event.keycode in [KEY_LEFT,KEY_RIGHT]:
		investigation.turn()
		get_viewport().set_input_as_handled()
	if event is InputEventKey and event.pressed and event.keycode==KEY_SPACE and (drama.playing or music.score.stream in [music.DISCOVERY,music.RESOLUTION]):
		skip_action()
		get_viewport().set_input_as_handled()
	if event is InputEventMouseButton and event.pressed and event.button_index==MOUSE_BUTTON_LEFT:
		if Rect2(20,537,670,262).has_point(event.position): skip_action()

func _unhandled_key_input(event):
	if reader.visible or not event.is_pressed() or event.is_echo(): return
	if event.keycode == KEY_ESCAPE:
		if help_open: toggle_help()
		elif stage=="case" and investigation.mode=="press": investigation.change("testimony")
		elif stage=="case" and investigation.mode in ["inspect","notes","retry"]: investigation.change("explore")
	elif not help_open and not writing:
		if event.keycode==KEY_M: music.open()
		if event.keycode==KEY_N and stage not in ["menu","intro","end","book"]: toggle_notes()
		var index = event.keycode-KEY_1
		if index>=0 and index<actions.size(): actions[index].pressed.emit()
