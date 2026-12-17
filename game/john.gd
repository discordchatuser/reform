extends RefCounted

const INTRO = "Houston, March 7, 2024. James White argues that John 6:44 teaches unconditional election. Leighton Flowers disputes that conclusion. You moderate this adaptation of their recorded debate."
const MISSION = "Read John 6:35–45, compare the arguments and choose a fair follow-up. The speakers’ positions are paraphrased. The questions and feedback are original. Your own beliefs are never scored."
const PASSAGE = "35  Jesus said to them, “I am the bread of life. Whoever comes to me will not be hungry, and whoever believes in me will never be thirsty.\n36  But I told you that you have seen me, and yet you don’t believe.\n37  All those whom the Father gives me will come to me. He who comes to me I will in no way throw out.\n38  For I have come down from heaven, not to do my own will, but the will of him who sent me.\n39  This is the will of my Father who sent me, that of all he has given to me I should lose nothing, but should raise him up at the last day.\n40  This is the will of the one who sent me, that everyone who sees the Son and believes in him should have eternal life; and I will raise him up at the last day.”\n41  The Jews therefore murmured concerning him, because he said, “I am the bread which came down out of heaven.”\n42  They said, “Isn’t this Jesus, the son of Joseph, whose father and mother we know? How then does he say, ‘I have come down out of heaven’?”\n43  Therefore Jesus answered them, “Don’t murmur among yourselves.\n44  No one can come to me unless the Father who sent me draws him; and I will raise him up in the last day.\n45  It is written in the prophets, ‘They will all be taught by God.’ Therefore everyone who hears from the Father and has learned, comes to me."
const ROUNDS = [
	{
		"topic":"Giving and coming", "title":"Who comes to the Son?", "verse":"John 6:35–40",
		"scene":"Some listeners have seen Jesus and still do not believe. Why does he turn from their unbelief to what the Father gives him?",
		"gloss":"Unconditional election means God’s choice of whom to save does not depend on a response he foresees in them. Both speakers agree that the Father takes the initiative.",
		"white":["Opening · 06:24   /   Rebuttal · 50:45","Jesus explains the crowd’s unbelief by turning to the Father’s gift. Everyone the Father gives will come. The giving explains the coming.","For White, reading a prior human response into the giving reverses the explanation."],
		"flowers":["Opening · 29:48–30:14","The Father entrusts people who already belong to him to the Son. They have listened to the Father and believed what he taught.","For Flowers, verse 45 helps identify those the Father gives. He agrees they will come."],
		"reading":"Compare the unbelief in verse 36 with the promise in verse 37.",
		"prompt":"Which point can both speakers grant before debating election?",
		"evidence":[
			["All the people given to the Son will come to him.","Both can affirm the promise while disputing how the group is identified."],
			["Everyone who sees Jesus believes immediately.","Verse 36 describes people who have seen him and still do not believe."],
			["Verse 37 explicitly names a condition for being given.","Look for the words that state a condition. The verse promises an outcome for those given."]], "premise":0,
		"question":"White treats giving as the explanation for coming. Which follow-up lets Flowers challenge the inference without denying the promise?",
		"replies":[
			["Why do you deny the Father acts first?","Flowers says God initiates by teaching. Ask what the learner does.","God’s initiative is common ground."],
			["Did Jesus really promise to keep anyone?","Both speakers accept the promise of keeping those given. Return to how that group is identified.","The Son keeps those entrusted to him."],
			["How does verse 45 identify the people given in verse 37?","That asks Flowers for his reason to connect the two verses and gives White a specific inference to test.","Both affirm that those given will come. They differ over why the Father gives them."]], "answer":2,
		"challenge":"Flowers appeals to people who learned from the Father. What would White ask him to establish?",
		"counter":[["That learning is a prior condition for being given, rather than the result of God’s work.","Exactly. The order of explanation is the issue."],["That someone can come to the Son without the Father.","Flowers also regards the Father’s initiative as necessary."]], "fair":0,
		"argument":"A promise about everyone in a group does not by itself tell us how they entered the group. White appeals to the flow from unbelief to giving. Flowers reads verse 37 in light of verse 45."
	},
	{
		"topic":"Drawing and raising", "title":"Who is raised?", "verse":"John 6:41–44",
		"scene":"People in the crowd know Jesus’ family. They question his claim to have come from heaven. He answers by speaking of the Father drawing someone and of raising that person on the last day.",
		"gloss":"A necessary condition must be present for something to happen. A sufficient condition guarantees the outcome. Which claim does each part of verse 44 support?",
		"white":["Rebuttal · 50:06–50:25","Follow the person through both parts of verse 44. The one the Father draws is the one the Son promises to raise on the last day.","White argues that changing the group halfway through the verse breaks the connection."],
		"flowers":["Opening · 41:13–42:27   /   44:25","Read the promise alongside verse 40, where the believer is raised. Drawing is necessary, but a person can resist divine instruction.","Flowers appeals to an example of resisted instruction in Nehemiah. White disputes its use here."],
		"reading":"Consider the first clause of verse 44 on its own, before the promise of resurrection.",
		"prompt":"What does the word “unless” establish?",
		"evidence":[
			["Whoever is drawn certainly comes, based on that word alone.","The word sets a requirement. White makes a further argument from the promise of resurrection."],
			["Nobody comes without the Father drawing them.","Both agree on this requirement. The second clause now matters."],
			["Coming makes the Father start drawing someone.","That reverses the requirement. Drawing is needed for someone to come."]], "premise":1,
		"question":"White points to the repeated pronoun. Which question tests his argument most directly?",
		"replies":[
			["Why must the second “him” include everyone drawn, given the believer in verse 40?","That connects White’s grammatical argument to the promise Flowers highlights.","White connects the two uses of “him”. Flowers brings verse 40’s believer into the discussion."],
			["Why do you think believing is irrelevant?","White also affirms verse 40. He asks why someone believes.","Both recognize the promise to believers."],
			["Does either side believe in a last day?","Both do. The issue is who receives that promise.","The time of resurrection is shared ground."]], "answer":0,
		"challenge":"What further argument does White make after both sides agree drawing is necessary?",
		"counter":[["The word “unless” alone proves unconditional election.","White also appeals to the identity of the person raised."],["The same person is drawn and raised, so drawing achieves its end.","That is the link Flowers needs to address."]], "fair":1,
		"argument":"White connects drawing and resurrection through the same referent. Flowers reads the promise alongside verse 40 and challenges the move from necessary drawing to guaranteed faith."
	},
	{
		"topic":"Teaching and learning", "title":"What does a learner do?", "verse":"John 6:45",
		"scene":"Jesus quotes the prophets, then speaks of everyone who hears and learns. Does the second sentence describe the effect of the Father’s teaching or distinguish those who respond to it?",
		"gloss":"Keep two ideas in view. A teacher can offer instruction. A student can learn it. The question is whether this divine teaching always brings about learning.",
		"white":["Rebuttal · 52:21   /   56:44","The promise of divine teaching describes how the Father draws people to the Son. Those whom he teaches in this way hear, learn and come.","White connects this promise with the certainty of coming in verse 37."],
		"flowers":["Opening · 42:27   /   Rebuttal · 58:24","God teaches. People are responsible for listening and learning. Someone can receive instruction and still refuse to learn from it.","Flowers distinguishes receiving instruction from learning. He connects the latter with coming."],
		"reading":"Look at the group named in the last sentence of verse 45.",
		"prompt":"Which group does Jesus explicitly say comes to him?",
		"evidence":[
			["Everyone who has seen a sign.","Verse 36 gives a counterexample."],
			["Everyone who merely heard the crowd murmur.","The verse identifies the Father as the source and mentions learning too."],
			["Everyone who hears from the Father and has learned.","That wording lets you ask what brings about learning."]], "premise":2,
		"question":"Flowers draws an analogy with a teacher and a student. Which follow-up gives White’s objection its full force?",
		"replies":[
			["Did you mean that God never teaches?","Flowers’ argument depends on God teaching people.","Both affirm divine teaching."],
			["Why assume the promised teaching can fail to produce learning, as classroom instruction can?","That tests whether the analogy fits the prophetic promise in this passage.","White sees effective teaching. Flowers distinguishes being taught from responding."],
			["Why should anyone study grammar?","This avoids testing the analogy against the verse.","The analogy must be tested against the text."]], "answer":1,
		"challenge":"A listener claims Flowers believes people can come without any help from God. How would you correct that summary?",
		"counter":[["He requires God’s drawing but argues people can resist instruction.","That preserves both God’s initiative and the disputed response."],["He thinks being taught automatically guarantees learning.","That removes the distinction he uses in rebuttal."]], "fair":0,
		"argument":"Both connect the Father’s teaching with coming to Christ. White sees the teaching as effective in those drawn. Flowers stresses the responsibility of the listener to learn."
	}
]
const FINAL = "An audience member asks, “If both speakers say the Father must draw us, why do they disagree about unconditional election?”"
const ENDINGS = [
	["Only White says God must act first.","Flowers also says that God teaches and draws. Identify the disputed effect of that drawing."],
	["White sees drawing as effective. Flowers argues God’s teaching can be resisted.","That preserves the shared requirement and the disputed inference."],
	["They disagree over whether believers will be raised.","Both affirm the promise to believers. Consider how they read the two clauses of verse 44."]]
const SUMMARY = "Both require the Father’s drawing. White links those given, drawn and raised, and argues for unconditional election. Flowers says the Father entrusts those who listen and learn to the Son and disputes that verse 44 proves an unconditional choice."
