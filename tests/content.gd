extends SceneTree

const Text = preload("../game/chapter.gd")

func _init() -> void:
	var valid = Text.INTRO.contains("dramatization") and Text.ROUNDS.size() == 3
	var references = []
	for page in Text.ROUNDS:
		for key in ["scene", "verse", "reading", "prompt", "question", "argument", "challenge", "gloss"]:
			valid = valid and not page[key].is_empty()
		for spread in page.scripture:
			valid = valid and spread.size()==2
			for leaf in spread:
				var book = leaf[0].split(":")[0]
				for verse in leaf[1].split("\n"):
					var pair = verse.split("  ",true,1)
					valid = valid and pair.size()==2 and pair[1].length()>10
					references.append(book+":"+pair[0])
		for author in [page.erasmus,page.luther]:
			valid = valid and author.size()==3 and str(author[0])!="" and author[1].length()>60 and author[2]!=""
		valid = valid and complete(page.evidence, 3, 2, page.premise)
		valid = valid and complete(page.replies, 3, 3, page.answer)
		valid = valid and complete(page.counter, 2, 2, page.fair)
		valid = valid and not page.replies[page.answer][2].begins_with("Revise")
		for i in 3:
			if i != page.answer:
				valid = valid and page.replies[i][2].begins_with("Revise")
	var expected = ["Philippians 2:12","Philippians 2:13"]
	for n in range(15,21): expected.append("Deuteronomy 30:"+str(n))
	expected.append("Genesis 25:23")
	for n in range(10,17): expected.append("Romans 9:"+str(n))
	valid = valid and references == expected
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
