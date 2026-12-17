extends SceneTree

const Text = preload("../game/chapter.gd")

func _init() -> void:
	var valid = Text.INTRO.contains("dramatization") and Text.ROUNDS.size() == 3
	var verses = []
	for page in Text.ROUNDS:
		verses.append(numbers(page.scripture))
		for author in [page.erasmus,page.luther]:
			valid = valid and author.size()==3 and str(author[0])!="" and author[1].length()>60 and author[2]!=""
	valid = valid and verses==[[12,13],[15,16,17,18,19,20],[23,10,11,12,13,14,15,16]]
	var john = preload("../game/john.gd")
	valid = valid and numbers(john.PASSAGE)==range(35,46) and john.ROUNDS.size()==3
	for page in john.ROUNDS:
		for speaker in [page.white,page.flowers]:
			valid = valid and speaker[0].contains(":") and speaker[1].length()>60 and speaker[2]!=""
	var hippo = preload("../game/hippo.gd")
	valid = valid and hippo.ROUNDS.size()==3 and hippo.BIBLE.contains("King James")
	for i in 3:
		var entry = hippo.ROUNDS[i]
		valid = valid and numbers(entry.scripture)==[[4,5],[12,13],range(12,20)][i]
		for excerpt in [entry.augustine,entry.other]:
			valid = valid and excerpt.size()==3 and excerpt.all(func(part):return not part.is_empty())
	valid = valid and complete(hippo.ENDINGS,3,2,1)
	for page in Text.ROUNDS+john.ROUNDS+hippo.ROUNDS:
		for key in ["scene", "verse", "argument", "gloss"]:
			valid = valid and not page[key].is_empty()
		if page==Text.ROUNDS[1] or page==john.ROUNDS[1] or page==hippo.ROUNDS[1]: continue
		for key in ["reading", "prompt", "question", "challenge"]:
			valid = valid and not page[key].is_empty()
		valid = valid and complete(page.evidence, 3, 2, page.premise)
		valid = valid and complete(page.replies, 3, 3, page.answer)
		valid = valid and complete(page.counter, 2, 2, page.fair)
		if not page.has("luther"): continue
		valid = valid and not page.replies[page.answer][2].begins_with("Revise")
		for i in 3:
			if i != page.answer:
				valid = valid and page.replies[i][2].begins_with("Revise")
	var cases = preload("../game/investigation.gd")
	var proof = Text.ROUNDS[1]
	for i in 3:
		valid = valid and john.PASSAGE.contains(cases.HALL.phrases[i])
		valid = valid and [proof.luther[1],proof.scripture,proof.erasmus[1]][i].contains(cases.SHOP.phrases[i])
		var file = hippo.ROUNDS[1]
		valid = valid and [file.augustine[1],file.scripture,file.other[1]][i].contains(hippo.CASE.phrases[i])
	for data in [cases.SHOP,cases.HALL,hippo.CASE]:
		valid = valid and data.routes.size()==2 and data.routes[0][2]!=data.routes[1][2]
		for path in data.routes:
			var order = path[2].duplicate()
			order.sort()
			valid = valid and order==[0,1,2]
	valid = valid and complete(john.ENDINGS,3,2,1)
	valid = valid and complete(Text.ENDINGS, 3, 2, 1)
	valid = valid and Text.SUMMARY.contains("Erasmus") and Text.SUMMARY.contains("Luther")
	print("Chapter content check: ", valid)
	quit(0 if valid else 1)

func complete(lines, count, fields, correct):
	if lines.size() != count or correct < 0 or correct >= count:
		return false
	for field in fields:
		var seen = []
		for line in lines:
			if line.size() != fields or line[field].is_empty() or seen.has(line[field]):
				return false
			seen.append(line[field])
	return true

func numbers(text):
	var result = []
	for line in text.split("\n"):
		if line.contains("  "): result.append(int(line.get_slice("  ",0)))
	return result
