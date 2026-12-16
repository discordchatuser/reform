extends RefCounted

const INTRO = "A dramatization of a debate in print. Erasmus published On Free Will in 1524. Luther answered with The Bondage of the Will in 1525. The dialogue is imagined. The reading room separates Scripture and translated excerpts from commentary."
const MISSION = "Play Martin Luther. Prepare three pages for the printer at your own pace. Read each passage, reply to Erasmus and give his objection a fair hearing. You can revise every line."
const BIBLE = "World English Bible"
const ERASMUS = "On the Freedom of the Will"
const LUTHER = "The Bondage of the Will"
const ERASMUS_EDITION = "New translation from Latin  ·  Basel, 1524  ·  e-rara PDF p. %d"
const LUTHER_EDITION = "English translation  ·  CCEL edition  ·  § %s"
const ROUNDS = [
	{
		"title": "The child and the apple",
		"topic": "Grace and cooperation",
		"scene": "A child falls. His father lifts him, points to an apple and supports him all the way to it. The child reaches out. His father places the fruit in his hand.",
		"verse": "Philippians 2:12–13",
		"reading": "Read Paul’s appeal in verse 12 alongside his reason in verse 13. Who is acting in each verse?",
		"prompt": "The apprentice has room for one sentence beside the picture. Which preserves both parts of Paul’s thought?",
		"evidence": [
			["God starts helping once people decide to act.", "Look at what God shapes in the second sentence. It includes the desire to act."],
			["People act, and God works in their very willing.", "Keep both verbs. Each writer can affirm them. Now ask what kind of freedom that leaves."],
			["Since God acts, Paul asks his readers to do nothing.", "Read the first sentence again. Paul gives his readers something to do."]
		],
		"premise": 1,
		"question": "You saw the father help at every step. Yet the child walked and might have resisted. Can I grant everything to grace and still say that the child cooperated?",
		"replies": [
			["You think the child earned the apple without help.", "Then why did I put a father in the story? Remove his hand and the child falls. Can you challenge me without taking away the help I grant?", "Revise the claim about earning. Erasmus insists on grace throughout."],
			["The child never really walked. Only the father moved.", "I see two sets of footprints. If a person comes to love God, who does the loving? Surely you have an account of human action.", "Revise the claim about action. Luther allows a renewed person to act willingly."],
			["The child walks. But what gives him the very will to come?", "You press the point where my picture is weakest. I allow a small part to the child, even the power to resist. Must the father also give the desire to take his hand?", "The step is the child’s. Luther asks where the willing heart comes from."]
		],
		"answer": 2,
		"argument": "For Luther, the Spirit changes what a person wants. The person then comes willingly. For Erasmus, grace enables a response in which the person can cooperate or resist. Both deny that the child earned the gift alone.",
		"challenge": "Both writers affirm the child’s dependence. Where do their arguments divide?",
		"counter": [
			["Erasmus allows a response that can resist. Luther asks who changes the will itself.", "Erasmus gives the child a dependent part. Luther traces the change of desire to the Spirit."],
			["Erasmus gives the child the first unaided step. Luther alone thinks the father helps.", "Erasmus says the child owes everything to the father. Look again at what the child does with that help."]
		],
		"fair": 0,
		"gloss": "Grace means God’s freely given help. Cooperation here asks what share, if any, a person’s own choice has in turning to God. The apple is Erasmus’s illustration. Paul does not mention it.",
		"scripture": [
			[["Philippians 2:12", "12  So then, my beloved, even as you have always obeyed, not only in my presence, but now much more in my absence, work out your own salvation with fear and trembling."], ["Philippians 2:13", "13  For it is God who works in you both to will and to work for his good pleasure."]]
		],
		"erasmus": [88, "And yet the child did something. Still, the child has no grounds for boasting of its own strength, since it owes everything to the father.", "In the story of the apple, the father lifts the child and supports every step. What kind of action can the child still claim?"],
		"luther": ["XXV", "… the will, being changed and sweetly breathed on by the Spirit of God, desires and acts, not from compulsion, but responsively, from pure willingness …", "Luther grants that a person acts willingly. He locates the change in what a person wants in the work of the Spirit."]
	},
	{
		"title": "An impossible command?",
		"topic": "Obligation and ability",
		"scene": "The apprentice sets two words in lead. One reads OUGHT. One reads CAN. He has a single space left in the margin of Moses’ speech. He asks whether either word would do.",
		"verse": "Deuteronomy 30:15–20",
		"reading": "Return to Moses’ appeal in verse 19. Which word belongs in the margin beside the command to choose life?",
		"prompt": "What does the command itself tell the reader directly?",
		"evidence": [
			["OUGHT. Moses calls the people to choose life.", "You have set the command. Whether it also proves ability is precisely the next dispute."],
			["CAN. Moses explains the source of their power to obey.", "Find the words that tell you where the power comes from. The passage as printed gives an appeal."],
			["NEITHER. Moses only predicts what Israel will do.", "A prediction describes the future. Here Moses appeals to his hearers to act."]
		],
		"premise": 0,
		"question": "Why urge Israel to choose life if the people cannot respond? What would become of a warning, a promise, or the justice of blaming someone for refusing?",
		"replies": [
			["A command can reveal our duty and expose our need for help.", "A physician might ask a patient to stand to show how weak he is. I see the point. Yet would the physician blame him for falling? You still owe me an account of responsibility.", "A command can reveal a duty without establishing the power to fulfill it."],
			["Binding the will means forcing people to act against their desires.", "Then imagine a miser clinging to a coin he loves. Who forces his fingers shut? Perhaps we should ask what he wants.", "Revise the claim about force. A person may cling willingly to a ruling desire."],
			["Nobody can choose anything, even which words to print.", "A moment ago you picked a piece of type. Our dispute concerns turning to God. Why extend it to the printer’s trade?", "Revise the scope. Ordinary decisions and turning to God are different questions."]
		],
		"answer": 0,
		"argument": "Luther distinguishes bondage from being dragged against your will. A miser may love his money and freely cling to it, yet be unable to change that love by deciding to. This helps explain willing action. Erasmus still asks whether blame is just.",
		"challenge": "What divides Erasmus’s two roads from Luther’s reading of the command?",
		"counter": [
			["Erasmus says Moses issued a command. Luther denies Moses commanded anything.", "Both call it a command. Compare what they think it tells us about the hearer."],
			["Erasmus infers a real choice. Luther says the command alone cannot establish ability.", "Yes. Both hear an obligation. They dispute the inference from what we ought to do to what we can do."]
		],
		"fair": 1,
		"gloss": "Obligation concerns what I owe. Ability concerns what I can do. Compulsion means being made to act against my will. The two writers dispute the move from an obligation to an ability in matters of salvation.",
		"scripture": [
			[["Deuteronomy 30:15–16", "15  Behold, I have set before you today life and prosperity, and death and evil.\n16  For I command you today to love the LORD your God, to walk in his ways and to keep his commandments, his statutes, and his ordinances, that you may live and multiply, and that the LORD your God may bless you in the land where you go in to possess it."], ["Deuteronomy 30:17–18", "17  But if your heart turns away, and you will not hear, but are drawn away and worship other gods, and serve them,\n18  I declare to you today that you will surely perish. You will not prolong your days in the land where you pass over the Jordan to go in to possess it."]],
			[["Deuteronomy 30:19", "19  I call heaven and earth to witness against you today that I have set before you life and death, the blessing and the curse. Therefore choose life, that you may live, you and your descendants,"], ["Deuteronomy 30:20", "20  to love the LORD your God, to obey his voice, and to cling to him; for he is your life, and the length of your days, that you may dwell in the land which the LORD swore to your fathers, to Abraham, to Isaac, and to Jacob, to give them."]]
		],
		"erasmus": [33, "It would be absurd to say ‘Choose’ to someone who had no power to turn either way. It would be like telling someone at a fork in the road, ‘You see two roads. Take whichever you wish,’ when only one was open.", "For Erasmus, a genuine invitation implies a meaningful choice. He still regards grace as necessary."],
		"luther": ["LVIII", "… the passages of Scripture adduced by you are imperative, and neither prove any thing, nor determine any thing concerning the ability of man …", "An imperative is a command. Luther asks whether the command alone proves that its hearer can carry it out."]
	},
	{
		"title": "Before the twins were born",
		"topic": "Election and merit",
		"scene": "Two empty cradles stand beside a sealed promise. The apprentice has mixed up the strips for Rebekah’s story. A reader asks what God could have seen in Jacob that Esau lacked.",
		"verse": "Genesis 25:23  ·  Romans 9:10–16",
		"reading": "Read the promise in Genesis beside Paul’s account of when it was made in Romans 9.",
		"prompt": "Put the three strips in order. Which sequence preserves the timing Paul emphasizes?",
		"evidence": [
			["Birth → promise → deeds", "The promise reaches Rebekah during her pregnancy. Move it before the birth."],
			["Birth → deeds → promise", "Paul deliberately takes both deeds and birth out of the picture before the promise."],
			["Promise → birth → deeds", "The promise comes first. Now consider what the promise is about. That is a separate question."]
		],
		"premise": 2,
		"question": "I grant the promise preceded their deeds. But the older serving the younger concerns earthly fortunes. Could a servant not receive eternal life? How far may you take this story?",
		"replies": [
			["You have the dates wrong. You put their deeds before the promise.", "Read my first sentence again. We agree on when. I asked what it was that God chose.", "Revise the objection. The two writers agree on the timing."],
			["Paul stresses the caller. What deed could have earned Jacob the choice?", "You have shown why the choice cannot be wages for a deed. I still ask how the brothers’ earthly roles decide the question of eternal salvation.", "Luther grounds election in God’s call. Erasmus questions what this choice concerns."],
			["Anyone who serves another person must be excluded from salvation.", "Then a faithful servant could have no hope. Where did Paul make social rank a measure of eternal life?", "Revise the inference. Service by itself establishes no verdict about salvation."]
		],
		"answer": 1,
		"argument": "Luther sees Paul using the twins to rule out human merit as the ground of election. Even if the service were earthly, he argues, neither brother earned the decree. Erasmus asks whether an earthly role settles a person’s eternal destiny.",
		"challenge": "Both agree that the promise came first. What different questions do the writers press?",
		"counter": [
			["Erasmus asks what was promised. Luther asks whether either brother earned it.", "Yes. Erasmus distinguishes service from salvation. Luther presses the absence of merit before birth."],
			["Erasmus asks which brother was born first. Luther asks which one worked harder.", "The birth order is given. Look for Erasmus’s point about service and Luther’s question about merit."]
		],
		"fair": 0,
		"gloss": "Election means God’s choosing. Merit is a claim to have earned a benefit. Temporal describes something within earthly history. Ask two questions of a promise. When was it made? What was promised?",
		"scripture": [
			[["Genesis 25:23", "23  The LORD said to her, “Two nations are in your womb. Two peoples will be separated from your body. The one people will be stronger than the other people. The elder will serve the younger.”"], ["Romans 9:10–12", "10  Not only so, but Rebekah also conceived by one, by our father Isaac.\n11  For being not yet born, neither having done anything good or bad, that the purpose of God according to election might stand, not of works, but of him who calls,\n12  it was said to her, “The elder will serve the younger.”"]],
			[["Romans 9:13–14", "13  Even as it is written, “Jacob I loved, but Esau I hated.”\n14  What shall we say then? Is there unrighteousness with God? May it never be!"], ["Romans 9:15–16", "15  For he said to Moses, “I will have mercy on whom I have mercy, and I will have compassion on whom I have compassion.”\n16  So then it is not of him who wills, nor of him who runs, but of God who has mercy."]]
		],
		"erasmus": [55, "But this saying does not properly concern a person’s salvation. For God can will that someone be a servant or poor, willingly or unwillingly, without that person being excluded from eternal salvation.", "Erasmus asks what the promise to Rebekah concerns. Can an earthly role tell us a person’s eternal destiny?"],
		"luther": ["XCIX", "The question here, is not, whether that servitude pertained unto salvation, but from what merit it was imposed on him who had not deserved it.", "Luther accepts the earthly reading for the sake of argument. Could either brother have earned his place before birth?"]
	}
]

const FINAL = "A reader buys the first copy. “I believe we need grace. Have I already settled the argument between you and Erasmus?”"
const ENDINGS = [
	["Yes. Only Luther thinks grace matters.", "Return to the apple. Erasmus gives the father credit for every step. Which choice preserves that dependence?"],
	["No. They agree we need grace but differ over what our will can contribute.", "You have found common ground and named the dispute."],
	["Yes. Both think a good choice earns God’s call.", "Remember the promise before the twins’ deeds. Think about the difference between cooperation and earning."]
]
const SUMMARY = "Both writers say we depend on grace. Erasmus allows a response that can cooperate with grace or resist it. Luther says God must change our very willing. For him the comfort is that salvation rests with God, even when our resolve fails."
