extends RefCounted

const BIBLE = "King James Version   ·   English reading"
const INTRO = "Hippo, North Africa, late AD 418. A packet of papers has reached your desk. Someone has accused Pelagius of denying all help from God. Can you sign that accusation?"
const MISSION = "You are the copyist. This archive and its dialogue are fictional. The figures represent writings, not a meeting. Compare the texts, repair a faulty summary and read another witness’s testimony."
const ROUNDS = [
	{
		"topic":"Grace and the vine", "title":"What feeds the branch?", "verse":"John 15:4–5",
		"scene":"A boat passes under sail beyond the courtyard vine. Your assistant has underlined “more easily” in a fragment of Pelagius. Would the branch bear a little fruit by itself?",
		"gloss":"Grace means God’s freely given help. Watch for two questions. Does Pelagius acknowledge help? What work does he think that help does?",
		"scripture":"4  Abide in me, and I in you. As the branch cannot bear fruit of itself, except it abide in the vine; no more can ye, except ye abide in me.\n5  I am the vine, ye are the branches: He that abideth in me, and I in him, the same bringeth forth much fruit: for without me ye can do nothing.",
		"augustine":["Sermon 156   ·   Carthage","With the sail more easily, with the oar with more difficulty: nevertheless even with the oar we can go.","Augustine rejects this picture of grace. A boat can move without a sail. Can a branch bear fruit without the vine?"],
		"other":["Fragment on keeping the commands","men might more easily accomplish through grace what they are required to do by their free will.","Pelagius speaks of divine help in keeping commands. Augustine asks whether “more easily” leaves room to obey unaided."],
		"reading":"Look at the branch in verse 4 and the closing words of verse 5.",
		"prompt":"What can a branch bear apart from the vine?",
		"evidence":[
			["A little fruit, though less than before.","The word “much” describes the attached branch. Check the force of “nothing” at the end."],
			["No fruit of its own.","Jesus makes abiding in him necessary for fruit. The image still gives the branch a real part."],
			["Fruit of its own once it has learned how.","A branch depends on the vine for life even after it has borne fruit."]], "premise":1,
		"question":"Your assistant writes, “Pelagius never speaks of grace.” What correction belongs in the margin?",
		"replies":[
			["He names grace. Ask what it makes possible.","An admission of help leaves open whether it makes a good act possible or easier.","Pelagius names grace. Augustine asks if a branch can bear any fruit alone."],
			["He agrees with Augustine on everything.","Shared language can hide a difference about the source of a good will.","Both writers use the word grace."],
			["He says Christ never helps anyone.","Look back at the words preserved by Augustine. Pelagius explicitly speaks of help.","The accusation needs evidence."]], "answer":0,
		"challenge":"Which objection could Pelagius fairly raise against your assistant’s reading?",
		"counter":[
			["Branch and vine must mean exactly the same thing.","The branch receives life from the vine. The distinction matters."],
			["Saying help makes obedience easier still credits God.","Yes. Augustine must show why the kind of help matters. The next fragment takes up willing itself."]], "fair":1,
		"argument":"You strike out the accusation. The live question is how God helps. Is the gift of ability enough to explain a good choice, or must God also work in our willing?"
	},
	{
		"topic":"Willing and doing", "title":"The Case of the Missing Verb", "verse":"Philippians 2:12–13",
		"scene":"The wax tablet bears a scrape. Your assistant’s summary now says that God helps us do good once we have chosen it. A space remains before “and to do”.",
		"gloss":"Volition means willing something. Pelagius distinguishes the capacity to choose, the decision and the act. Find out where each writer places God’s help.",
		"scripture":"12  Wherefore, my beloved, as ye have always obeyed, not as in my presence only, but now much more in my absence, work out your own salvation with fear and trembling.\n13  For it is God which worketh in you both to will and to do of his good pleasure.",
		"augustine":["On the Grace of Christ I.6","God works within us those two very things, even ‘willing’ and ‘operating’","Augustine reads Paul as saying God works in both our willing and our doing. We really act, and God helps bring about the good will itself."],
		"other":["In Defence of Free Will III","The ‘ability’ we place in our nature, the ‘volition’ in our will, and the ‘actuality’ in the effect.","Pelagius credits God with giving us ability. Willing and acting belong to us. He also describes God stirring our will through promises and teaching (I.11)."],
		"argument":"The tablet reads “to will and to do” again. Pelagius can speak of God persuading us. Augustine asks whether persuasion alone accounts for a will that turns to good."
	},
	{
		"topic":"Adam and Christ", "title":"Whose testimony is this?", "verse":"Romans 5:12–19",
		"scene":"The last sheet records testimony from Caelestius, an associate of Pelagius. At a hearing in Carthage he was asked what a newborn inherits from Adam.",
		"gloss":"Original sin here means a sinful condition and guilt inherited from Adam. Transmission means passing something on by birth. Keep this witness’s answers under his own name.",
		"scripture":"12  Wherefore, as by one man sin entered into the world, and death by sin; and so death passed upon all men, for that all have sinned:\n13  (For until the law sin was in the world: but sin is not imputed when there is no law.\n14  Nevertheless death reigned from Adam to Moses, even over them that had not sinned after the similitude of Adam’s transgression, who is the figure of him that was to come.\n15  But not as the offence, so also is the free gift. For if through the offence of one many be dead, much more the grace of God, and the gift by grace, which is by one man, Jesus Christ, hath abounded unto many.\n16  And not as it was by one that sinned, so is the gift: for the judgment was by one to condemnation, but the free gift is of many offences unto justification.\n17  For if by one man’s offence death reigned by one; much more they which receive abundance of grace and of the gift of righteousness shall reign in life by one, Jesus Christ.)\n18  Therefore as by the offence of one judgment came upon all men to condemnation; even so by the righteousness of one the free gift came upon all men unto justification of life.\n19  For as by one man’s disobedience many were made sinners, so by the obedience of one shall many be made righteous.",
		"augustine":["On Merit and the Forgiveness of Sins I.18","the principle of natural propagation, and not that of imitation","For Augustine we enter Adam’s plight by birth. Copying a bad example cannot explain it. Christ likewise gives a righteousness we cannot get by imitation alone."],
		"other":["Carthage hearing   ·   AD 411","it may be fairly deemed a matter for inquiry, but not a heresy. I have always maintained that infants require baptism","Caelestius is discussing the transmission of sin. He defends infant baptism while treating transmission as disputed in this hearing."],
		"reading":"Follow Paul’s comparison in verses 18 and 19. One man disobeys. Another obeys.",
		"prompt":"Which contrast does Paul actually draw?",
		"evidence":[
			["Adam gives the law and Christ abolishes it.","The law enters the discussion, but verse 19 compares the acts of two people."],
			["Adam alone suffers and Christ alone benefits.","Paul repeatedly turns from one person to the many."],
			["One man’s disobedience and another’s obedience affect many.","That is the parallel. How the many share in those effects is the interpretive question."]], "premise":2,
		"question":"The assistant writes, “Caelestius accepts infant baptism, so he must agree with Augustine on inherited guilt.” What should you file?",
		"replies":[
			["Pelagius himself denied infant baptism at this hearing.","You have changed both the witness and what he affirmed.","Check the name on the testimony."],
			["Agreement on baptism leaves the reason for it open.","At Carthage Caelestius calls transmission a question for inquiry. Augustine considers it central.","Caelestius affirms infant baptism but questions transmission. Augustine reads Romans 5 as inheritance."],
			["Both men say guilt is inherited by birth.","That is Augustine’s conclusion. Which words in the testimony commit Caelestius to it?","A shared practice does not prove a shared explanation."]], "answer":1,
		"challenge":"Why does Augustine resist explaining Adam’s effect as imitation alone?",
		"counter":[
			["Christ actually justifies people. The parallel suggests Adam also changes their condition.","For Augustine, birth joins us to Adam and new birth joins us to Christ. The parallel does real work in his argument."],
			["He thinks no one ever imitates another person.","Augustine allows imitation. He asks whether it can explain justification or condemnation."]], "fair":0,
		"argument":"You file the testimony separately. Caelestius’s answer at Carthage concerns transmission. The earlier fragment from Pelagius concerns God’s help in doing good. Each deserves its own heading."
	}
]
const FINAL = "The courier asks what the Pelagians disputed. How can you answer without making the two witnesses say the same thing?"
const ENDINGS = [
	["Both men denied that God gives us any help.","Pelagius attributes our ability to God. Caelestius is answering a question about inherited sin."],
	["Pelagius distinguishes ability from willing. Caelestius questions inherited sin.","You kept their claims distinct."],
	["Both accepted Augustine’s account because they used the word grace.","Ask what grace does for the will, then check what Caelestius says about transmission."]
]
const SUMMARY = "Pelagius credits God with ability and persuasion. Augustine says grace works in the willing itself. Caelestius treats inherited sin as open to inquiry at Carthage. Augustine sees Adam’s sin reaching us by birth."

const CASE = {
	"title":"The Case of the Missing Verb",
	"source":"Copyist’s summary   /   Fictional",
	"claim":"“God helps us to do good. The choice is ours alone.” Is that a faithful summary of Paul?",
	"press":"“I saw ‘work out’ and assumed the choice was already ours. I rubbed out a verb to make the line fit.”",
	"places":["Augustine’s codex","Wax tablet","Pelagius’s scroll"],
	"clues":["Help in the act","The missing verb","The gift of ability"],
	"refs":["Augustine   ·   I.6","Philippians 2:13","Pelagius   ·   via I.5"],
	"phrases":["God works within us those two very things, even ‘willing’ and ‘operating’","both to will and to do","The ‘ability’ we place in our nature"],
	"details":["Augustine asks what God works in us beyond the ability to act.","Compare the order of Paul’s verbs with the summary. The damage is in the copyist’s note.","Pelagius places ability first. He distinguishes that gift from our use of it."],
	"questions":["Which comment puts divine assistance in the very act, beyond our capacity?","Which words restore what the copyist erased?","Which fragment grounds the power to choose in the nature God gives us?"],
	"answers":["Augustine argues from both verbs. God helps bring about the good choice and the act, even while Paul commands us to work.","Restore “to will”. Paul names willing as well as doing. His command to work still stands.","Pelagius makes ability a gift. His distinction helps explain why he stresses our responsibility for the choice."],
	"routes":[
		["Challenge the omission","Recover the words first. Then test Augustine’s reading against the other fragment.",[1,0,2]],
		["Concede human agency","Grant that we act. Trace the gift of ability before deciding what Paul adds.",[2,1,0]]],
	"owners":["Both writers","Augustine","Pelagius"],
	"lines":["God gives us the ability to act.","Grace works in the very willing of good.","Ability belongs to nature. We supply the decision."],
	"next":["You caught a missing verb. Now watch Paul’s passive “were made sinners”. What happens to the many through one man?","You distinguished a gift from its use. What might we receive from Adam before we make any choice of our own?"],
	"misses":["That is Augustine’s interpretation. Look for Paul’s wording or the other writer’s distinction.","Paul supplies the missing verb. This question asks for a writer’s interpretation.","This fragment identifies a capacity. Look for the action or the words that were erased."],
	"hints":["Both credit the Creator with ability.","Who reads Paul as teaching help in our willing itself?","Who distinguishes a natural capacity from its use?"],
	"short":"Paul says “to will and to do”. Augustine stresses grace in willing. Pelagius distinguishes ability from choice.",
	"press_hint":"A command tells the hearer to act. Read the reason Paul gives in the very next verse.",
	"extras":["Cover verse 13 and read verse 12. Now uncover “For”. Does the second verse cancel the command or explain why it can be obeyed?","A teacher can show you a good path. Is showing it the same as giving you the desire to walk it? Which kind of help is at issue?","Give Pelagius his strongest reply. A promise can stir a person to act. What more does Augustine think a heart needs in order to love the good?"],
	"record":"Restore the wax tablet"
}
