extends Control

const Text = preload("chapter.gd")
const INK = Color("322023")
const RED = Color("832f30")
const CREAM = Color("ffefcf")
const GOLD = Color("dfb477")
const TINT = Color("f6e8cc")
const MUTED = Color("704d3e")
const ROMAN = ["I","II","III"]
var serif := SystemFont.new()
var sans := SystemFont.new()
var actions := []
var page := 0
const John = preload("john.gd")
var modern := false
var chapter = Text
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
	add_child(reader)
	add_child(paper)
	paper.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	paper.mouse_filter = Control.MOUSE_FILTER_IGNORE
	get_parent().ready.connect(refresh, CONNECT_ONE_SHOT)

func _draw():
	if reader.visible: return
	draw_rect(Rect2(0,0,1440,69),INK)
	draw_rect(Rect2(0,67,1440,2),GOLD)
	draw_rect(Rect2(0,523,1440,377),TINT)
	draw_rect(Rect2(0,518,1440,5),INK)
	draw_rect(Rect2(0,519,1440,2),GOLD)
	draw_rect(Rect2(17,537,1406,346),Color("b79765"),false,1.3)
	draw_line(Vector2(691,564),Vector2(691,851),Color("bb9867"),1.5)
	for p in [Vector2(691,563),Vector2(691,852),Vector2(37,34)]:
		diamond(p,8,GOLD if p.y<100 else RED)
	for x in [17,1423]:
		for y in [537,883]: diamond(Vector2(x,y),6,RED)
	if stage=="case" and not help_open:
		investigation.draw()
	elif not help_open:
		for x in [378,1062]:
			draw_rect(Rect2(x-121,474,242,35),Color("26151df4"))
			draw_rect(Rect2(x-121,474,242,35),GOLD,false,1.2)
	for i in 3:
		diamond(Vector2(674+i*46,35),9,GOLD if i<printed.size() else Color("856155"))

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
	box.set_corner_radius_all(4)
	return box

func button(text, rect, callback, primary=false, compact=false):
	var b = Button.new()
	b.text = text
	b.position = rect.position
	b.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	b.add_theme_font_override("font",sans)
	b.add_theme_font_size_override("font_size",16 if compact else 21)
	b.add_theme_stylebox_override("normal",style(RED if primary else CREAM,GOLD if primary else Color("bb9662"),1))
	b.add_theme_stylebox_override("hover",style(Color("583237"),GOLD,2))
	b.add_theme_stylebox_override("pressed",style(INK,GOLD,2))
	b.add_theme_stylebox_override("focus",style(Color.TRANSPARENT,Color("c77c29"),4))
	for key in ["font_color","font_focus_color"]:
		b.add_theme_color_override(key,CREAM if primary else INK)
	for key in ["font_hover_color","font_pressed_color"]: b.add_theme_color_override(key,CREAM)
	b.pressed.connect(callback)
	paper.add_child(b)
	b.size = rect.size
	return b

func text_panel(kicker, heading, body):
	caption(kicker.to_upper(),55,563,612,17,RED,true)
	caption(heading,54,595,612,34 if heading.length()<31 else 30)
	caption(body,56,649,606,21,MUTED)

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
	caption(heading,737,575,635,17,RED,true)
	caption(text,736,608,644,19 if text.length()>215 else 21,INK)

func select_chapter(index):
	modern = index==1
	chapter = John if modern else Text
	get_parent().select_hall(modern)
	go("intro")

func start_exchange():
	if page==1: investigation.begin()
	else: go("evidence")

func go(next):
	if stage=="case" and next!="case": get_parent().frame_clue(-1)
	reader.spread = 1 if modern and page>0 and next=="reading" else 0
	stage = next
	notes = false
	refresh()

func clear_paper():
	if writing: draft = writing.text
	for child in paper.get_children():
		paper.remove_child(child)
		child.queue_free()
	actions.clear()
	writing = null

func refresh():
	clear_paper()
	queue_redraw()
	if notes or stage=="reading":
		reader.show_spread()
		return
	reader.hide()
	var r = chapter.ROUNDS[page]
	caption("Reformation",60,14,336,31,CREAM)
	caption("CHAPTER SELECTION" if stage=="menu" else "CHAPTER   II     /     2024" if modern else "CHAPTER   I     /     1524 – 1525",378,24,290,16,GOLD,true)
	if stage!="case":
		caption("JAMES WHITE" if modern else ("MARTIN LUTHER" if stage=="menu" else "MARTIN LUTHER    ·    YOU"),255,481,246,15,CREAM,true,true)
		caption("LEIGHTON FLOWERS" if modern else "ERASMUS",940,481,244,15,CREAM,true,true)
	if stage!="menu":
		button("Chapters",Rect2(792,11,114,46),confirm_menu,false,true)
	button("Music",Rect2(917,11,107,46),music.open,true,true)
	match stage:
		"case": investigation.render()
		"menu":
			text_panel("Select a chapter","Debates in theology","Investigate a printer’s mistake or a disputed claim in John 6. Inspect objects, pin evidence and reconstruct both sides before making your case.")
			options(["Luther and Erasmus   ·   The will","White and Flowers   ·   John 6"],select_chapter)
		"intro" when modern:
			text_panel("Chapter II   /   Houston","Does John 6:44 teach election?",chapter.INTRO)
			aside(chapter.MISSION,"THE MODERATOR")
			proceed("Begin as moderator   →",go.bind("scene"))
		"intro":
			text_panel("A controversy in print","Who takes the first step?",chapter.INTRO)
			aside(chapter.MISSION,"THE PRINT SHOP")
			proceed("Begin as Luther   →",go.bind("scene"))
		"scene":
			text_panel(("Exchange " if modern else "Page ")+ROMAN[page]+"   /   "+r.topic,r.title,r.scene)
			if page==2 and investigation.filed==3:
				aside(investigation.data.next[investigation.route],"FROM YOUR NOTEBOOK   /   "+investigation.data.routes[investigation.route][0].to_upper())
			else: aside(r.gloss,"IN THE MARGIN")
			proceed("Compare the speakers   →" if modern and page>0 else "Read the passage   →",go.bind("reading"))
		"evidence":
			text_panel("Study question    /    "+r.topic,r.verse,r.reading+"\n"+r.prompt)
			options(r.evidence.map(func(x): return x[0]),choose)
		"reply":
			text_panel(("Moderator   /   " if modern else "Erasmus   /   ")+r.topic,"Your follow-up?" if modern else "Your reply, Martin?",r.question)
			options(r.replies.map(func(x): return x[0]),choose)
		"counter":
			text_panel("Compare the readings",r.title,r.challenge)
			options(r.counter.map(func(x): return x[0]),choose)
		"response":
			text_panel(status[0],status[1],status[2])
			aside(proof,"YOUR NOTES" if modern else "PROOF   "+ROMAN[page]+"    /    FRESH INK")
			proceed(next_label,go.bind(next_stage))
		"printed":
			text_panel("Exchange "+ROMAN[page]+"   /   Recap" if modern else "Proof "+ROMAN[page]+"   /   Printed",r.title,r.argument)
			var heading = "MODERATOR’S NOTES" if modern else "THE PRINTED LINE"
			if page==1: heading = "CORRECTED RECORD" if modern else "CORRECTED MARGIN    /    OUGHT   ·   CAN?"
			aside(printed[page],heading)
			var label = "Meet the reader" if page==2 else "Turn the page"
			if modern: label = "Audience question" if page==2 else "Next exchange"
			proceed(label+"   →",advance)
		"finish":
			text_panel("Closing discussion" if modern else "A copy leaves the press","An audience question" if modern else "The reader’s question",chapter.FINAL)
			options(["Choose a reply","Write my own sentence"],func(i): go("select" if i==0 else "write"))
		"select":
			text_panel("One last exchange","An audience question" if modern else "The reader’s question",chapter.FINAL)
			options(chapter.ENDINGS.map(func(x): return x[0]),choose)
		"write":
			text_panel("In your own words","An audience question" if modern else "The reader’s question",chapter.FINAL+"\nCompare your sentence with the model answer. Your text stays here and is never graded.")
			caption("YOUR SENTENCE",736,577,618,17,RED,true)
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
			text_panel("Check your summary" if modern else "A reader objects","Check your explanation",chapter.ENDINGS[picked][1])
			aside(chapter.ENDINGS[picked][0],"YOUR ANSWER")
			proceed("Try the question again",go.bind("finish"))
		"end":
			text_panel("Chapter II   /   Complete" if modern else "Chapter I   /   Complete","Your closing remarks" if modern else "A reply for the reader",chapter.SUMMARY)
			aside(proof,"YOUR SENTENCE" if not draft.is_empty() else "YOUR ANSWER")
			proceed("Review your notes   →" if modern else "Read the three proofs   →",go.bind("book"))
		"book":
			text_panel("Moderator’s notes" if modern else "The bound copy","Does John 6:44 settle it?" if modern else "Who takes the first step?",printed[0]+"\n\n"+printed[1])
			aside(printed[2],"III    /    LEARNING" if modern else "III    /    ELECTION")
			proceed("Replay chapter",replay)
	if stage not in ["menu","intro","end","book"]:
		button("Reading room",Rect2(1040,11,196,46),toggle_notes,true,true)
	button("How to play",Rect2(1250,11,164,46),toggle_help,true,true)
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
	status = ["Moderator’s notes" if modern else speaker, "A line worth keeping" if correct else "Revise this line",line[1]]
	next_label = "Try another line"
	next_stage = stage
	if correct:
		match stage:
			"evidence":
				next_label = "Ask a follow-up   →" if modern else "Hear Erasmus   →"
				next_stage = "reply"
			"reply":
				next_label = "Test the argument   →" if modern else "Consider his objection   →"
				next_stage = "counter"
			"counter":
				next_label = "Review the exchange   →" if modern else "Read the printed page   →"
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
		modern = false
		chapter = Text
		get_parent().select_hall(false)
	else: get_parent().print_page(0,0)
	go("menu" if menu else "intro")
	draft = ""

func toggle_notes():
	reader.spread = 0
	notes = not notes
	refresh()

func toggle_help():
	help_open = not help_open
	queue_redraw()
	if not help_open:
		refresh()
		return
	clear_paper()
	caption("Reformation",60,14,336,31,CREAM)
	text_panel("Debates in theology","How to play","Inspect markers and pin evidence in each chapter’s second exchange. Press the claim for a hint. Challenge or concede, then present your pins and reconstruct both arguments.")
	aside("Use number keys for choices and clues. M opens music. Tab moves between controls. Enter activates a focused button. N opens the readings. Scroll with ↑ and ↓. Use ← and → to switch readings. Esc returns to your place.","KEYBOARD AND MOUSE")
	proceed("Return",toggle_help)
	actions[0].grab_focus()

func _unhandled_key_input(event):
	if reader.visible or not event.is_pressed() or event.is_echo(): return
	if event.keycode == KEY_ESCAPE:
		if help_open: toggle_help()
		elif stage=="case" and investigation.mode in ["inspect","press","notes","retry"]: investigation.change("explore")
	elif not help_open and not writing:
		if event.keycode==KEY_M: music.open()
		if event.keycode==KEY_N and stage not in ["menu","intro","end","book"]: toggle_notes()
		var index = event.keycode-KEY_1
		if index>=0 and index<actions.size(): actions[index].pressed.emit()
