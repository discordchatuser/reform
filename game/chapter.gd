extends RefCounted

const INTRO = "A dramatization of a debate in print. Erasmus published On Free Will in 1524. Luther answered with The Bondage of the Will in 1525. Their meeting here is imagined. All dialogue and readings are paraphrases."
const MISSION = "Play Martin Luther. The printer needs three pages before the ink dries. Read each passage, reply to Erasmus and give his objection a fair hearing. You can revise every line."
const ROUNDS = [
	{
		"title": "The child and the apple",
		"topic": "Grace and cooperation",
		"scene": "A child falls. His father lifts him, points to an apple and supports him all the way to it. The child reaches out. His father places the fruit in his hand.",
		"verse": "Philippians 2:12–13",
		"reading": "Paul urges his readers to work out their salvation with reverence. Then he gives a reason. God is at work in them, shaping both their willing and their doing.",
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
		"challenge": "Erasmus leaves a note in the margin. Which claim would he sign?",
		"counter": [
			["I can give the father all the credit and still let the child refuse his hand.", "Exactly. Erasmus leaves a real, dependent response to the child. Luther challenges the power assigned to that response."],
			["I reserve the first unaided step for the child. Grace rewards it.", "The father raised the child before the first step. Erasmus even gives him credit for showing the fruit."]
		],
		"fair": 0,
		"source": "Erasmus • On Free Will (1524)\nFind the father and the apple near the conclusion. The father lifts, directs, supports and rewards. Erasmus asks what the child could boast about, then considers whether the child could resist.",
		"reply_source": "Luther • The Bondage of the Will (1525)\nIn the reply on necessity and compulsion, look for the will changed by the Spirit. Luther describes a person acting gladly once changed. He disputes the power to make that change oneself.",
		"gloss": "Grace means God’s freely given help. Cooperation here asks what share, if any, a person’s own choice has in turning to God. The apple is Erasmus’s illustration. Paul does not mention it."
	},
	{
		"title": "An impossible command?",
		"topic": "Obligation and ability",
		"scene": "The apprentice sets two words in lead. One reads OUGHT. One reads CAN. He has a single space left in the margin of Moses’ speech. He asks whether either word would do.",
		"verse": "Deuteronomy 30:15–20",
		"reading": "Moses sets life and death before Israel. He calls the people to choose life, love the Lord and hold fast to him. The appeal reaches beyond them to their children.",
		"prompt": "Set the first piece of type. What does the command itself tell the reader directly?",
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
		"challenge": "A reader replies that the miser wanted the money. Which objection can Erasmus still raise?",
		"counter": [
			["A miser who wants the coin must be physically restrained.", "The miser is holding on gladly. Think about blame, even if nobody is holding his hand."],
			["Why hold him guilty if he could never respond otherwise?", "Yes. Identifying a desire as his own leaves Erasmus’s question about accountability open. The distinction alone cannot settle it."]
		],
		"fair": 1,
		"source": "Erasmus • On Free Will (1524)\nIn the discussion of Old Testament commands, follow his appeal to choosing life. He asks how calls, warnings and judgments can make sense if the human response counts for nothing.",
		"reply_source": "Luther • The Bondage of the Will (1525)\nIn the answer on Moses and imperatives, Luther separates what should be done from what can be done. Compare his distinction between compulsion and necessity. The miser is our illustration.",
		"gloss": "Obligation concerns what I owe. Ability concerns what I can do. Compulsion means being made to act against my will. The two writers dispute the move from an obligation to an ability in matters of salvation."
	},
	{
		"title": "Before the twins were born",
		"topic": "Election and merit",
		"scene": "Two empty cradles stand beside a sealed promise. The apprentice has mixed up the strips for Rebecca’s story. A reader asks what God could have seen in Jacob that Esau lacked.",
		"verse": "Genesis 25:23  ·  Romans 9:10–16",
		"reading": "Rebecca hears that the older will serve the younger. Paul stresses that the twins had yet to be born or to do good or evil. He connects God’s purpose in election with the one who calls.",
		"prompt": "Put the three strips in order. Which sequence preserves the timing Paul emphasizes?",
		"evidence": [
			["Birth → promise → deeds", "The promise reaches Rebecca during her pregnancy. Move it before the birth."],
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
		"challenge": "A broadside claims the twins’ birth order proves which brother is saved. What is Erasmus’s strongest correction?",
		"counter": [
			["Serving another person and being excluded from eternal life are different things.", "Yes. Separating what the promise concerns from when it was made lets a reader see where they actually disagree."],
			["God waited for both brothers to grow up before choosing.", "That contradicts the common chronology. Erasmus questions the scope of the promise."]
		],
		"fair": 0,
		"source": "Erasmus • On Free Will (1524)\nSee the discussion of Jacob and Esau after Pharaoh. Erasmus distinguishes a temporal condition such as service or poverty from exclusion from eternal blessedness. Read Genesis 25:23 alongside Romans 9.",
		"reply_source": "Luther • The Bondage of the Will (1525)\nIn the answer on Jacob and Esau after Pharaoh, Luther takes up the temporal reading and presses Paul’s contrast between deeds and the one who calls. Follow Romans 9:11–16 through the reference to mercy.",
		"gloss": "Election means God’s choosing. Merit is a claim to have earned a benefit. Temporal describes something within earthly history. Ask two questions of a promise. When was it made? What was promised?"
	}
]

const FINAL = "A reader buys the first copy. “I believe we need grace. Have I already settled the argument between you and Erasmus?”"
const ENDINGS = [
	["Yes. Only Luther thinks grace matters.", "Return to the apple. Erasmus gives the father credit for every step. Which choice preserves that dependence?"],
	["No. They agree we need grace but differ over what our will can contribute.", "You have found common ground and named the dispute."],
	["Yes. Both think a good choice earns God’s call.", "Remember the promise before the twins’ deeds. Think about the difference between cooperation and earning."]
]
const SUMMARY = "Both writers say we depend on grace. Erasmus allows a response that can cooperate with grace or resist it. Luther says God must change our very willing. For him the comfort is that salvation rests with God, even when our resolve fails."
