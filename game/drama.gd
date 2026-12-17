extends Control

# Staging never owns the debate state. Every choice is available during a cut.
@onready var ui = get_parent()
var dialogue: Label
var playing := false
var elapsed := 0.0
var side := 0
var title := ""
var kicker := ""
var event := ""
var impact := ""
var strong = SystemFont.new()

func _ready():
	mouse_filter = MOUSE_FILTER_IGNORE
	strong.font_names = PackedStringArray(["Avenir Next","Arial Black","Helvetica Neue","DejaVu Sans"])
	strong.font_weight = 900
	set_process(false)

func finish():
	if is_instance_valid(dialogue): dialogue.visible_characters = -1
	dialogue = null
	playing = false
	set_process(false)
	queue_redraw()

func stop():
	finish()
	event = ""
	side = 0
	title = ""
	impact = ""

func stage_view(animate):
	var c = ui.investigation
	var mode = c.mode if ui.stage=="case" else ui.stage
	match mode:
		"intro":
			event = "opening"
			impact = "CASE  "+ui.ROMAN[ui.chapter_index]
		"reply":
			if ui.ancient and ui.page==2:
				title = "Carthage testimony"
			else:
				side = -1 if ui.modern and ui.page==2 else 1
				kicker = "OBJECTION" if side<0 else "ARGUMENT"
		"counter":
			if ui.modern: side = -1 if ui.page==0 else 1
			if ui.ancient: side = 1 if ui.page==0 else -1
			kicker = "ARGUMENT"
		"response":
			title = "Point established" if ui.status[1]=="A line worth keeping" else "Under challenge"
		"revise":
			title = "Review your answer"
		"testimony","press":
			side = -1 if c.line==0 else 1
			kicker = "STATEMENT   /   0%d"%[c.line+1]
			title = ["Apprentice","Audience card","Copyist"][ui.chapter_index]
			if mode=="press":
				event = "press"
				impact = "EXPLAIN!"
		"pivot":
			side = -1
			kicker = "DECISIVE EVIDENCE"
			title = c.data.refs[c.pivot.clue]
			if c.message:
				event = "retry"
				impact = "LOOK AGAIN!"
		"retry":
			event = "retry"
			impact = "NOT YET!"
		"found":
			var clue = c.data.routes[c.route][2][c.matched-1]
			side = -1 if clue==0 else 1
			kicker = "EVIDENCE    /    "+c.data.refs[clue].to_upper()
			title = c.data.clues[clue]
			if clue==c.pivot.clue:
				event = "turn"
				impact = ["ADDED WORDS!","TWO HIMS!","TO WILL!"][ui.chapter_index]
			else:
				event = "proof"
				impact = "ON RECORD!"
		"closed","end":
			event = "resolve"
			impact = "CASE CLOSED" if mode=="closed" else "FINIS"
	if side:
		if title.is_empty(): title = ui.NAMES[ui.chapter_index][0 if side<0 else 1]
		ui.get_parent().portrait(side)
	if not dialogue and event.is_empty() and not side: return
	if ui.music.reduced or not animate:
		dialogue = null
		queue_redraw()
		return
	elapsed = 0
	playing = true
	if dialogue: dialogue.visible_characters = 0
	set_process(true)
	queue_redraw()

func _process(delta):
	elapsed += delta
	if dialogue: dialogue.visible_characters = int(elapsed*83)
	if elapsed>=maxf(1.25,dialogue.text.length()/83.0 if dialogue else 0.0):
		if dialogue: dialogue.visible_characters = -1
		playing = false
		set_process(false)
	queue_redraw()

func bar(x,y,w,h,lean,color):
	draw_colored_polygon(PackedVector2Array([Vector2(x+lean,y),Vector2(x+w+lean,y),Vector2(x+w,y+h),Vector2(x,y+h)]),color)

func center_text(font,text,x,y,size_px,color):
	var width = font.get_string_size(text,HORIZONTAL_ALIGNMENT_LEFT,-1,size_px).x
	draw_string(font,Vector2(x-width*.5,y),text,HORIZONTAL_ALIGNMENT_LEFT,-1,size_px,color)

func _draw():
	if ui.reader.visible or ui.help_open or ui.stage=="menu": return
	var c = ui.investigation
	if side:
		var x = 720-side*350
		var accent = ui.RED if side<0 else Color("17646c")
		var shift = 80*side*pow(1.0-clampf(elapsed/.23,0,1),3) if playing else 0.0
		draw_set_transform(Vector2(x+shift,0))
		var height=387 if ui.stage=="case" else 450
		var edge = 337*side
		bar(-337 if side<0 else -600,69,937,height,side*80,Color("0a162bf5"))
		for i in 8:
			bar(edge-side*(12+9*i),69,4,height,side*80,Color(1,.72,.4,.45-i*.053))
		bar(edge,69,6,height,side*80,ui.GOLD)
		bar(edge+side*6,69,14,height,side*80,accent)
		bar(-241,161,462,39,16,accent)
		center_text(strong,kicker,0,191,17,ui.CREAM)
		center_text(ui.serif,title,0,278,44 if title.length()<23 else 36,ui.CREAM)
		draw_line(Vector2(-198,309),Vector2(198,309),ui.GOLD,2)
		if ui.stage=="case" and c.mode in ["press","testimony"]:
			center_text(ui.sans,"FICTIONAL STATEMENT",0,353,16,ui.GOLD)
		elif ui.stage=="case" and c.mode=="found":
			center_text(ui.sans,"EXHIBIT    "+ui.ROMAN[c.data.routes[c.route][2][c.matched-1]],0,353,16,ui.GOLD)
		elif ui.stage=="case" and c.mode=="pivot":
			center_text(ui.sans,"RECONSTRUCT THE ARGUMENT",0,353,16,ui.GOLD)
		elif ui.stage!="case":
			center_text(ui.sans,["PRINT SHOP    /    1525","HOUSTON    /    2024","HIPPO    /    AD 418"][ui.chapter_index],0,353,16,ui.GOLD)
		draw_set_transform(Vector2.ZERO)
		if ui.stage=="case" and c.mode in ["testimony","press","found","pivot"]:
			var label_x=720+side*346
			bar(label_x-146,405,280,41,14,ui.INK)
			center_text(strong,ui.NAMES[ui.chapter_index][0 if side<0 else 1].to_upper(),label_x,433,16,ui.CREAM)
	elif title:
		bar(422,447,570,62,25,ui.GOLD)
		bar(425,450,564,56,25,ui.INK)
		center_text(strong,title.to_upper(),720,486,23,ui.CREAM)
	elif ui.stage!="case":
		for i in 2:
			var x=378+i*684
			bar(x-149,463,283,45,14,ui.GOLD)
			bar(x-146,465,277,41,14,ui.INK)
			center_text(strong,ui.NAMES[ui.chapter_index][i].to_upper(),x,493,17,ui.CREAM)
	if playing and not event.is_empty() and elapsed<1.16:
		interrupt()


func interrupt():
	var p = clampf(elapsed/.2,0,1)
	var exit = clampf((elapsed-.94)/.22,0,1)
	var x = 720-1590*pow(1-p,3)+1600*exit*exit
	var accent = Color("9b2137") if event not in ["resolve","proof"] else Color("106368")
	draw_rect(Rect2(0,69,1440,387),Color(0.035,.06,.12,.55*p*(1-exit)))
	for s in [-1,1]:
		for i in 19:
			var y = 83+i*19
			var reach = (220+120*sin(i*39+elapsed*12))*p*(1-exit)
			var edge = 720+s*720
			draw_colored_polygon(PackedVector2Array([Vector2(edge,y),Vector2(edge,y+7),Vector2(edge-s*reach,260+(y-260)*.78)]),Color(1,.8,.45,.52))
	draw_set_transform(Vector2(x,263),-.059)
	bar(-797,-91,1594,181,84,ui.GOLD)
	bar(-797,-86,1594,171,84,accent)
	for i in 13:
		bar(-815+i*19,-86,8,171,84,Color(1,.84,.62,.28-i*.02))
		bar(485+i*19,-86,8,171,84,Color(1,.84,.62,.04+i*.02))
	var scale_factor = 1+.19*pow(1-clampf((elapsed-.12)/.17,0,1),2)
	draw_set_transform(Vector2(x,263),-.059,Vector2.ONE*scale_factor)
	var offset=202 if event in ["proof","turn"] else 0
	var size_px = 79 if impact.length()>10 else 89
	center_text(strong,impact,offset+5,38,size_px,ui.INK)
	center_text(strong,impact,offset,31,size_px,ui.CREAM)
	if offset:
		var c = ui.investigation
		var i = c.data.routes[c.route][2][c.matched-1]
		var slide = clampf((elapsed-.05)/.26,0,1)
		var pos = Vector2(268+i*451,260).lerp(Vector2(343,268),slide)
		draw_set_transform(pos+Vector2(0,exit*500),-.1*slide,Vector2.ONE*(.55+.45*slide))
		bar(-194,-116,400,245,0,ui.INK)
		bar(-200,-122,400,245,0,ui.CREAM)
		draw_rect(Rect2(-187,-109,374,219),accent,false,2)
		center_text(strong,c.data.refs[i],0,-51,19,accent)
		draw_multiline_string(ui.serif,Vector2(-168,-2),"“"+c.data.phrases[i]+"”",HORIZONTAL_ALIGNMENT_CENTER,336,21,4,ui.INK)
	draw_set_transform(Vector2.ZERO)
