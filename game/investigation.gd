extends RefCounted

const HALL = {
	"title": "The Case of the Two Hims",
	"source": "Audience card   /   Fictional",
	"claim": "“Everyone here agrees the Father must draw a person. Surely that means everyone drawn will come?”",
	"press": "“I took ‘unless’ to mean everyone drawn will come. Then someone pointed to the second half of the verse. Does that make my argument stronger?”",
	"places": ["White’s lectern","Hall board","Flowers’ lectern"],
	"clues": ["The two uses of “him”","The word “unless”","The believer"],
	"refs": ["John 6:44","John 6:44","John 6:40"],
	"phrases": ["draws him; and I will raise him up","No one can come to me unless the Father who sent me draws him","everyone who sees the Son and believes in him"],
	"details": [
		"White links the object of drawing to the person Jesus promises to raise. Check the pronouns in the sentence.",
		"Trace the condition backwards. If a person comes, what must have happened? Does the condition alone work in reverse?",
		"Flowers reads the promise alongside this description. Compare the recipient of eternal life here with the person raised in verse 44."],
	"questions": [
		"What additional grammatical evidence does White use to connect drawing and resurrection?",
		"Which words express the requirement for coming, before Jesus makes the promise of resurrection?",
		"Which earlier description of a person raised on the last day gives Flowers his follow-up question?"],
	"answers": [
		"White argues that the person drawn is the very person raised. His case depends on both clauses. That is a stronger argument than the one on the card.",
		"The first clause makes drawing necessary. Reversing it takes a further argument. The audience card skipped that step.",
		"Verse 40 identifies the believer. Flowers asks why the promise must extend to everyone drawn. This verse alone does not settle that question."],
	"routes": [
		["Challenge the inference","Test the word that sets a condition. Then recover the stronger argument the audience missed.",[1,0,2]],
		["Concede the shared premise","Grant that no one comes unaided. Start with White’s strongest evidence, then question the reach of the promise.",[0,2,1]]],
	"owners": ["Both speakers","James White","Leighton Flowers"],
	"lines": [
		"The Father’s drawing is necessary for anyone to come.",
		"The same person is drawn and raised. Drawing achieves its end.",
		"The promise to believers in verse 40 leaves room for resisted instruction."],
	"next": [
		"If a requirement alone cannot guarantee the outcome, does the teaching in verse 45 supply the missing link?",
		"If the person drawn is raised, how does White connect drawing with learning? What would Flowers ask about the student?"],
	"misses": [
		"The repeated pronoun links the two clauses. Look for a different part of the argument.",
		"“Unless” states a requirement. The question here asks who receives the promise.",
		"Verse 40 describes the believer. Look in verse 44 for the grammatical step."],
	"hints": ["Both require the Father’s initiative.","Who links the two pronouns?","Who appeals to the believer in verse 40?"],
	"short": "White links the two pronouns. Flowers asks how verse 40 limits the promise.",
	"press_hint": "Separate the condition for coming from the promise about the last day. Which part is the audience relying on?",
	"extras": [
		"Read verse 44 backwards. If someone comes, must they have been drawn? If someone is drawn, must they come? Only the first follows from “unless” alone.",
		"Try replacing the second “him” with “some of them”. White would ask what permits that change. Flowers would point to the person who believes in verse 40.",
		"Imagine presenting this to someone on the other side. Flowers can grant the need for drawing. White can grant the promise to believers. Which connection still divides them?"],
	"board": "DRAWN   /   RAISED",
	"record": "Correct the audience card"
}

const PROOF = ["Therefore choose life, that you may live","Therefore we have the power to do so."]

const SHOP = {
	"title": "The Printer’s Mistake",
	"source": "Apprentice’s margin note   /   Fictional",
	"claim": "“"+PROOF[0]+". "+PROOF[1]+"” The apprentice has set both lines as Scripture.",
	"press": "“I added the second sentence. Why offer two roads if a traveller can only take one? I thought that was what Moses meant.”",
	"places": ["Luther’s books","Open Bible","Erasmus’s quill"],
	"clues": ["The imperative","The command","The fork in the road"],
	"refs": ["Luther   ·   § LVIII","Deuteronomy 30:19","Erasmus   ·   p. 33"],
	"phrases": ["nor determine any thing concerning the ability of man",PROOF[0],"It would be absurd to say ‘Choose’ to someone who had no power to turn either way."],
	"details": [
		"An imperative tells someone what to do. Luther questions whether it establishes the hearer’s ability.",
		"Check where the word “therefore” occurs in Moses’ appeal. Who supplied the conclusion about power?",
		"Erasmus asks whether a genuine invitation can offer someone a choice if only one road is open."],
	"questions": [
		"Which author argues that the form of a command cannot by itself settle what the hearer can do?",
		"Which words belong to the appeal as it stands in Deuteronomy, before the apprentice adds his own conclusion?",
		"Which writer gives the strongest reason for printing the apprentice’s inference as an interpretation?"],
	"answers": [
		"Luther distinguishes a command from a statement of ability. His objection gives us a reason to separate the added line from the biblical text.",
		"Moses says “therefore” before “choose life”. The second “therefore” belongs to the apprentice. Print the command and mark the rest as interpretation.",
		"Erasmus argues that an invitation implies a genuine choice. That is an argument for the apprentice’s reading, even though the added sentence is his own."],
	"routes": [
		["Challenge the added words","Recover Moses’ wording. Then test what the command establishes before giving the apprentice a fair hearing.",[1,0,2]],
		["Concede the objection","Grant the force of the two roads. Look for the author behind the analogy, then find the limits of his inference.",[2,1,0]]],
	"owners": ["Both writers","Martin Luther","Erasmus"],
	"lines": [
		"Moses calls Israel to choose life.",
		"A command alone cannot prove the ability to obey.",
		"A genuine invitation implies a real choice."],
	"next": [
		"You separated a command from an inference. With the twins, can you separate when the promise was made from what it promised?",
		"You gave Erasmus’s objection room in the margin. Now ask him whether the promise about service decides the brothers’ eternal destiny."],
	"misses": [
		"Luther tests an inference. Look for the appeal itself or the reason someone would defend the added words.",
		"Moses supplies the command. Look for the writer who interprets it.",
		"The road is Erasmus’s illustration. It is neither the text of Moses’ appeal nor Luther’s objection."],
	"hints": ["Who denies that Moses gave a command?","Who distinguishes duty from ability?","Who sends a traveller to a fork in the road?"],
	"short": "Luther sees a duty. Erasmus infers a real choice. The command alone leaves ability disputed.",
	"press_hint": "Two uses of “therefore” are in play. One introduces the command in Scripture. The other introduces a conclusion in the margin.",
	"extras": [
		"Try reading both sides of verse 19. What are the two alternatives? Which words make the appeal, and which describe what follows from it?",
		"A physician might ask a patient to stand to reveal a weakness. Would that prove the patient can stand? What changes if the physician blames the patient for falling?",
		"Defend the best reason for keeping the note. Erasmus can insist on grace while asking how a warning makes sense without a possible response."],
	"record": "Correct the printer’s proof"
}

# Fictional testimony is kept apart from the quotations in the reading room.
const TESTIMONY = [
	[PROOF[0],PROOF[1],"The command is there on the page. I can point to the words “choose life”."],
	["Nobody can come unless the Father draws them.","So everyone the Father draws must come. Surely “unless” proves it?","I’m talking about what must happen before a person can come. Both speakers granted that much."],
	["Paul tells us to work out our salvation.","So the choice is ours alone. I kept God’s help with doing and left out willing.","Verse 12 addresses the people doing the work. I was afraid that crediting God would erase their part."]
]

const PIVOTS = [
	{"clue":1, "title":"Stop the press", "question":"The type is already set. Which line must move out of the biblical quotation and into the margin?",
	"choices":PROOF, "answer":1,
	"hint":"That first “therefore” belongs to Moses. Keep the appeal in the text and find the added conclusion."},
	{"clue":0, "title":"Follow the pronouns", "question":"You’ve found the two uses of “him”. Which link does White make that the audience card left out?",
	"choices":["The person drawn is the person raised.","The word “unless” alone guarantees the outcome."], "answer":0,
	"hint":"That repeats the card’s inference. Compare the object of “draws” with the object of “raise”."},
	{"clue":1, "title":"Repair the tablet", "question":"The copyist kept “to do”. Which words belong in the gap just before “and to do”?",
	"choices":["To be able","To will"], "answer":1,
	"hint":"Ability is the distinction in the fragment. Find Paul’s own verb in verse 13."}
]
const SKILLS = ["Exegesis","Logic","Charity"]
const GREEN = Color("25554e")
const BRASS = Color("e4b879")
var ui
var data
var mode := "explore"
var pinned := []
var route := -1
var clue := 0
var matched := 0
var filed := 0
var message := ""
var line := 0
var pivot: Dictionary
var earned := []

func _init(parent):
	ui = parent

func reset():
	data = null
	pinned.clear()
	earned.clear()
	route = -1
	matched = 0
	filed = 0
	line = 0
	message = ""
	mode = "explore"

func begin():
	reset()
	data = ui.chapter.CASE if ui.ancient else HALL if ui.modern else SHOP
	pivot = PIVOTS[ui.chapter_index]
	mode = "testimony"
	ui.go("case")

func change(next, note=""):
	var returning = mode=="bonus" and next in ["found","closed"]
	mode = next
	message = note
	ui.refresh(not returning)

func inspect(i):
	clue = i
	change("inspect")

func pin():
	if clue not in pinned:
		pinned.append(clue)
		ui.music.accent()
	change("explore","Pinned   ·   "+data.clues[clue])

func context():
	if ui.modern or clue==1: ui.toggle_notes()
	else: compare_sources()

func turn():
	line = 1-line
	change("testimony")

func in_session():
	return mode in ["testimony","press","pivot","retry","file"] or (mode=="notes" and route>=0)

func choose_route(i):
	route = i
	change("notes")

func present(i):
	if i not in pinned or route<0:
		inspect(i)
		return
	var target = data.routes[route][2][matched]
	if i!=target:
		change("retry",data.misses[i])
		return
	if i==pivot.clue:
		change("pivot")
	else:
		accept_clue(i)

func resolve(i):
	if i==pivot.answer: accept_clue(pivot.clue)
	else: change("pivot",pivot.hint)

func accept_clue(i):
	matched += 1
	if i==1: earned.append(0)
	if i==0: earned.append(1)
	ui.music.accent()
	change("found",data.answers[i])

func owner():
	return [1,2,0][filed] if ui.modern else [2,0,1][filed]

func attribute(i):
	var target = owner()
	if i!=target:
		change("file","Check the source again. "+data.hints[target])
		return
	filed += 1
	ui.music.accent()
	if filed<3:
		change("file")
		return
	earned.append(2)
	var summary = data.lines[0]+" "+data.short
	ui.printed.append(summary)
	ui.get_parent().print_page(1,10)
	if ui.modern: ui.get_parent().topic.text = data.board
	elif not ui.ancient: ui.get_parent().proof_type.text = "CAN?"
	change("closed")

func draw():
	if mode=="notes":
		ui.draw_rect(Rect2(0,69,1440,387),Color("0a142af2"))
		for i in 3:
			var x = 51+i*451
			ui.draw_rect(Rect2(x+7,151,434,264),Color("050912"))
			ui.draw_rect(Rect2(x,105,185,44),ui.RED if i in pinned else ui.TINT)
			ui.draw_string(ui.sans,Vector2(x+23,133),"EXHIBIT   "+ui.ROMAN[i],HORIZONTAL_ALIGNMENT_LEFT,160,17,ui.CREAM)
	ui.draw_rect(Rect2(0,456,1440,65),ui.INK)
	ui.draw_rect(Rect2(0,455,1440,2),BRASS)
	for i in 3:
		var x = 727+i*217
		ui.diamond(Vector2(x,488),10,BRASS if i in earned else Color("88676a"))
		if i in earned: ui.diamond(Vector2(x,488),4,ui.RED)

func action(label,callback,rect,primary=false):
	var n = ui.actions.size()+1
	var b = ui.button(str(n)+"    "+label,rect,callback,primary,true)
	ui.actions.append(b)
	return b

func row(label,callback,slot,primary=false):
	action(label,callback,Rect2(732,560+slot*76,650,65),primary)

func notebook():
	for i in 3:
		var text = "Inspect   ·   "+data.places[i]+"\n\nNo evidence pinned"
		if i in pinned:
			var verb = "Present" if route>=0 else "Review"
			text = verb+"    /    "+data.refs[i]+"\n\n“"+data.phrases[i]+"”"
		var b = action(text,present.bind(i),Rect2(51+i*451,145,434,260),i not in pinned)
		b.add_theme_font_size_override("font_size",21)
		b.add_theme_font_override("font",ui.serif)
		b.add_theme_stylebox_override("normal",ui.style(ui.CREAM if i in pinned else ui.INK,BRASS,2))
		if i in pinned:
			b.add_theme_color_override("font_color",ui.INK)
			b.add_theme_color_override("font_focus_color",ui.INK)
			b.add_theme_stylebox_override("focus",ui.style(Color.TRANSPARENT,ui.RED,5))
	if route<0:
		ui.text_panel("Notebook   /   %d of 3 pinned"%pinned.size(),"Gather evidence","Open a card to inspect the object or revisit a source. Choose how to respond to the claim in the room.")
		ui.aside(data.claim,data.source)
	else:
		var path = data.routes[route]
		ui.text_panel("Present evidence   /   %d of 3"%(matched+1),path[0],data.questions[path[2][matched]])
		ui.aside(path[1] if matched==0 else "Choose a card to support your answer. Your earlier findings are safe if you need another look.","YOUR APPROACH")
	action("Back to room",change.bind("explore"),Rect2(736,777,640,70))

func bonus(skill):
	change("bonus",data.extras[skill])

func render():
	var shop = ui.get_parent()
	if mode=="inspect": shop.frame_clue(clue)
	ui.caption(data.title,52,470,624,27,ui.CREAM)
	for i in 3:
		ui.caption(SKILLS[i].to_upper(),750+i*217,477,182,16,BRASS if i in earned else Color("c7b3b0"),true)
	match mode:
		"testimony":
			var words = TESTIMONY[ui.chapter_index]
			ui.text_panel(data.source,"Testimony   ·   %d / 2"%(line+1),"“"+words[line]+"”")
			ui.caption("←  →    Switch lines to test a different point.",51,808,615,17,ui.GOLD,true)
			row("Next statement   →" if line==0 else "←   Previous statement",turn,0)
			row("Press this statement",change.bind("press"),1,true)
			row(data.routes[1-line][0],choose_route.bind(1-line),2)
			row("Inspect the room",change.bind("explore"),3)
		"explore":
			ui.text_panel(data.source,"Investigate the claim",data.claim)
			ui.caption(message if message else "Select a marker in the room to inspect the evidence.",56,808,615,17,ui.GOLD,true)
			for i in 3:
				var pos = shop.clue_positions()[i]
				var tag = ("✓  " if i in pinned else "")+data.places[i]
				var b = action(tag,inspect.bind(i),Rect2(pos.x-125,pos.y-24,250,48),i not in pinned)
				b.add_theme_stylebox_override("normal",ui.style(GREEN if i in pinned else ui.INK,BRASS,2))
				b.add_theme_color_override("font_color",ui.CREAM)
				b.add_theme_color_override("font_focus_color",ui.CREAM)
			row("Notebook    ·    %d / 3 pinned"%pinned.size(),change.bind("notes"),0,true)
			if matched==0: row("Cross-examine the claim",change.bind("testimony"),1)
			if route>=0: row("Resume presenting evidence",change.bind("notes"),2)
		"inspect":
			ui.text_panel(data.refs[clue]+"   /   "+data.places[clue],data.clues[clue],"“"+data.phrases[clue]+"”\n"+data.details[clue])
			row("Pin to notebook" if clue not in pinned else "Return to room",pin,0,true)
			row("Read in context",context,1)
			row("Open notebook",change.bind("notes"),2)
			if clue not in pinned: row("Back to room",change.bind("explore"),3)
		"press":
			var reply = data.press if line==1 else "“"+TESTIMONY[ui.chapter_index][2]+"”"
			ui.text_panel(data.source,"What did you mean?",reply)
			ui.aside(data.press_hint if line else data.routes[1][1],"YOUR MARGIN NOTE")
			ui.proceed("Back to this statement   →",change.bind("testimony"))
		"notes":
			notebook()
		"bonus":
			ui.text_panel("Unlocked reflection","Try the other reading",message)
			ui.aside(data.claim,data.source)
			ui.proceed("Return to the case   →",change.bind("closed" if filed==3 else "found",data.answers[data.routes[route][2][matched-1]]))
		"retry":
			ui.text_panel("Cross-examination","A different question",message)
			ui.aside(data.questions[data.routes[route][2][matched]],"STILL OPEN")
			ui.proceed("Reconsider the evidence   →",change.bind("notes"))
		"pivot":
			ui.text_panel("Decisive evidence   /   "+data.refs[pivot.clue],pivot.title,message if message else pivot.question)
			for i in 2: row(pivot.choices[i],resolve.bind(i),i)
			row("Read the passage",ui.toggle_notes,2)
			row("Review exhibits",change.bind("notes"),3)
		"found":
			var i = data.routes[route][2][matched-1]
			var reward = ["Logic earned","Exegesis earned","Evidence accepted"][i]
			ui.text_panel(reward+"    /    "+data.refs[i],data.clues[i],message)
			if matched<3:
				ui.aside(data.questions[data.routes[route][2][matched]],"FOLLOW-UP UNLOCKED")
				ui.proceed("Ask the follow-up   →",change.bind("notes"))
			else:
				ui.aside("Return each line to its owner. One belongs to both sides. The other two state the point of disagreement.","RECONSTRUCT THE ARGUMENT")
				ui.proceed("Set the record straight   →",change.bind("file"))
			if i!=2: action("Use "+SKILLS[1-i]+"   ·   Test the reading",bonus.bind(1-i),Rect2(54,808,606,52))
		"file":
			ui.text_panel("Reconstruction   /   %d of 3"%(filed+1),data.record,data.lines[owner()]+"\n"+(message if message else "Whose position does this line represent?"))
			for i in 3: row(data.owners[i],attribute.bind(i),i)
			row("Compare the sources",compare_sources,3)
		"closed":
			ui.text_panel("Charity earned   /   Record corrected",data.record,data.lines[0]+"\n"+data.owners[1]+"   ·   "+data.lines[1])
			ui.aside(data.lines[2],data.owners[2].to_upper())
			ui.proceed("Carry the question forward   →",ui.go.bind("printed"))
			action("Use Charity   ·   Change sides",bonus.bind(2),Rect2(736,698,640,57))

func compare_sources():
	ui.notes = true
	ui.reader.spread = 1
	ui.refresh()
