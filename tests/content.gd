extends SceneTree

const Text = preload("../game/chapter.gd")

func _init() -> void:
	var valid = Text.INTRO.contains("dramatization") and Text.ROUNDS.size() == 3
	for page in Text.ROUNDS:
		for key in ["scene", "verse", "reading", "prompt", "question", "argument", "challenge", "source", "reply_source", "gloss"]:
			valid = valid and not page[key].is_empty()
		valid = valid and page.source.begins_with("Erasmus") and page.reply_source.begins_with("Luther")
		valid = valid and complete(page.evidence, 3, 2, page.premise)
		valid = valid and complete(page.replies, 3, 3, page.answer)
		valid = valid and complete(page.counter, 2, 2, page.fair)
		valid = valid and not page.replies[page.answer][2].begins_with("Revise")
		for i in 3:
			if i != page.answer:
				valid = valid and page.replies[i][2].begins_with("Revise")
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
