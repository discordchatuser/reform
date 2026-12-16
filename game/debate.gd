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
var stage := "intro"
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
	add_child(paper)
	paper.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	paper.mouse_filter = Control.MOUSE_FILTER_IGNORE
	get_parent().ready.connect(refresh, CONNECT_ONE_SHOT)

func _draw():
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

func go(next):
	stage = next
	notes = false
	refresh()

func refresh():
	for child in paper.get_children():
		paper.remove_child(child)
		child.queue_free()
	actions.clear()
	writing = null
	var r = Text.ROUNDS[page]
	caption("Reformation",60,14,336,31,CREAM)
	caption("CHAPTER   I     /     1524 – 1525",378,24,290,16,GOLD,true)
	caption("MARTIN LUTHER    ·    YOU",255,481,246,15,CREAM,true,true)
	caption("ERASMUS",940,481,244,15,CREAM,true,true)
	caption("PROOFS    %d / 3"%printed.size(),803,24,187,16,CREAM,true)
	if notes:
		text_panel("Reading room   /   "+ROMAN[page],r.verse,r.source)
		aside(r.reply_source,"LUTHER’S RESPONSE")
		proceed("Return to the page",toggle_notes)
	else:
		match stage:
			"intro":
				text_panel("A controversy in print","Who takes the first step?",Text.INTRO)
				aside(Text.MISSION,"THE PRINT SHOP")
				proceed("Begin as Luther   →",go.bind("scene"))
			"scene":
				text_panel("Page "+ROMAN[page]+"   /   "+r.topic,r.title,r.scene)
				aside(r.gloss,"IN THE MARGIN")
				proceed("Read the passage   →",go.bind("evidence"))
			"evidence":
				text_panel("Set the type   /   Paraphrase",r.verse,r.reading+"\n"+r.prompt)
				options(r.evidence.map(func(x): return x[0]),choose)
			"reply":
				text_panel("Erasmus   /   "+r.topic,"Your reply, Martin?",r.question)
				options(r.replies.map(func(x): return x[0]),choose)
			"counter":
				text_panel("Represent your opponent",r.title,r.challenge)
				options(r.counter.map(func(x): return x[0]),choose)
			"response":
				text_panel(status[0],status[1],status[2])
				aside(proof,"PROOF   "+ROMAN[page]+"    /    FRESH INK")
				proceed(next_label,go.bind(next_stage))
			"printed":
				text_panel("Proof "+ROMAN[page]+"   /   Printed",r.title,r.argument)
				aside(printed[page],"THE PRINTED LINE")
				proceed("Meet the reader   →" if page==2 else "Turn the page   →",advance)
			"finish":
				text_panel("A copy leaves the press","The reader’s question",Text.FINAL)
				options(["Choose a reply","Write my own sentence"],func(i): go("select" if i==0 else "write"))
			"select":
				text_panel("One last exchange","The reader’s question",Text.FINAL)
				options(Text.ENDINGS.map(func(x): return x[0]),choose)
			"write":
				text_panel("In your own words","The reader’s question",Text.FINAL+"\nCompare your sentence with the model answer. Your text stays here and is never graded.")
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
				writing.text_changed.connect(func(value): draft = value)
				writing.text_submitted.connect(func(_value): compare())
				paper.add_child(writing)
				proceed("Compare my sentence   →",compare)
				actions.append(button("Choose a reply instead",Rect2(736,704,640,58),go.bind("select"),false,true))
			"revise":
				text_panel("A reader objects","Check your explanation",Text.ENDINGS[picked][1])
				aside(Text.ENDINGS[picked][0],"YOUR ANSWER")
				proceed("Try the question again",go.bind("finish"))
			"end":
				text_panel("Chapter I   /   Complete","A reply for the reader",Text.SUMMARY)
				aside(proof,"YOUR SENTENCE" if not draft.is_empty() else "YOUR ANSWER")
				proceed("Read the three proofs   →",go.bind("book"))
			"book":
				text_panel("The bound copy","Who takes the first step?",printed[0]+"\n\n"+printed[1])
				aside(printed[2],"III    /    ELECTION")
				proceed("Replay chapter",replay)
	if stage not in ["intro","end","book"] and not notes:
		button("Source notes",Rect2(1040,11,196,46),toggle_notes,true,true)
	button("How to play",Rect2(1250,11,164,46),toggle_help,true,true)
	if writing: writing.grab_focus()
	else: actions[0].grab_focus()
	queue_redraw()

func choose(i):
	var r = Text.ROUNDS[page]
	picked = i
	if stage=="select":
		draft = ""
		proof = Text.ENDINGS[i][0]
		go("end" if i==1 else "revise")
		return
	var correct = i == {"evidence": r.premise, "reply": r.answer, "counter": r.fair}[stage]
	var line = r.replies[i] if stage=="reply" else r[stage][i]
	proof = line[2] if stage=="reply" else line[0]
	status = ["Erasmus" if stage=="reply" else "The apprentice", "A line worth keeping" if correct else "Revise this line",line[1]]
	next_label = "Try another line"
	next_stage = stage
	if correct:
		match stage:
			"evidence":
				next_label = "Hear Erasmus   →"
				next_stage = "reply"
			"reply":
				next_label = "Consider his objection   →"
				next_stage = "counter"
			"counter":
				next_label = "Read the printed page   →"
				next_stage = "printed"
				printed.append(r.replies[r.answer][2])
	get_parent().print_page(page,{"evidence":2,"reply":6,"counter":10}[stage] if correct else 1)
	go("response")

func advance():
	if page==2: go("finish")
	else:
		page += 1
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

func replay():
	printed.clear()
	draft = ""
	proof = ""
	page = 0
	get_parent().print_page(0,0)
	go("intro")

func toggle_notes():
	notes = not notes
	refresh()

func toggle_help():
	help_open = not help_open
	if not help_open:
		refresh()
		return
	for child in paper.get_children():
		paper.remove_child(child)
		child.queue_free()
	actions.clear()
	caption("Reformation",60,14,336,31,CREAM)
	text_panel("Playing as Luther","How to play","Read the passage, answer Erasmus, then explain his objection fairly. Revise a line as often as you like. Your own beliefs are never scored.")
	aside("Click a reply or press 1, 2 or 3. Tab moves between controls. Enter activates a focused button. Press N for source notes where available. Esc closes notes or help.","KEYBOARD AND MOUSE")
	proceed("Return",toggle_help)
	actions[0].grab_focus()

func _unhandled_key_input(event):
	if not event.is_pressed() or event.is_echo(): return
	if event.keycode == KEY_ESCAPE:
		if help_open: toggle_help()
		elif notes: toggle_notes()
	elif not help_open and not writing:
		if event.keycode==KEY_N and stage not in ["intro","end","book"]: toggle_notes()
		var index = event.keycode-KEY_1
		if index>=0 and index<actions.size(): actions[index].pressed.emit()
