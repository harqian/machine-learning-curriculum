we should not be using really any acronyms, or if we are, we should expand all of the acronyms and things like that. If there's jargon that we can just not use, we should not use it so everything is crystal clear.
- (so "length" not "norm", "elementwise" not "Hadamard", "data matrix" not "design matrix", "dot product" only, dropping "inner product"),
- however at some point it also might be important to introduce some of the more common jargon such as norm/hadamard/inner product depending on your goal (i think for now it is very real to not call these things by their formal names)
- however dont overdo this, like "ordinary numbers" is no more comprehendible than "real numbers" and like real numbers is very common name; not incomprehensible or anything + students probably have haerd of it at some point, so using that name is not a bad thing i think
- can have the appendix teaching doc be like "more misc useful notation and jargon (useful for interacting with other people in ml space)"
and then fill in stuff like number -> scalar; multiplying by number -> scaling; etc etc

"Try it 10. Turn [6 8]^T into a unit vector (divide it by its length)."
- YES i love this; esp when "unit vector" is still pretty new jargon
- generally if you are going to use new jargon repeatedly tie it to what is already known / very basic

abstractions can be specified e.g. instead of a grid with m rows and n columns is called an “m by n” matrix, use specific numbers
- label label label figures; never let people fill thigns in bc they have no intuition in this space so they cant. like the f(x) = x^2 one does not have more ticks than just 1 on x and 1 on y; this is very bad

How to do the really good teaching
A lot of simple, very very easy examples -> make students do worked examples that are also simple; illustrate interesting points (instead of saying those interesting points)
- each exercise should ask exactly one thing; never bundle two asks into one question (e.g. "which vector is the only one with length 0? then find the length of [1 2 2]" is two questions, bad)

we also should be very clear about what exactly the goal is. we want operational understanding of the operations and tiny algorithms needed to do ml. not the theorems and analysis proofs. not the deep intuitive understanding. thus we should prune heavily from what we are actually taeching, choose a small contained subset of lin alg; small containt subset of calc & vector calc, etc

headers should be informative and have the information that that section is covering, e.g. the "length of a vector" covered both length and distance, this is bad; also "reading the notation" is such a bad name

bold important tersm

visualizations are very very good

figures must stay where they are placed in the source: use `\begin{figure}[H]` (the float package's exact-placement specifier), never `[h]`, so a figure never drifts to the bottom of the page away from the text that introduces it

wait like absolutely no filler "Here is the key move." is not acceptable

when things are harder (and intuitively you can tell) do things to make it easier
- explain things in different ways, maybe for more weird stuff like matrix multiplication do it in two different ways
  - "To multiply a matrix by a vector, take the dot product of each row of
the matrix with the vector. Each row gives you one number, so a matrix with two rows gives a
vector with two entries." is pretty amazing, maybe also do that row by column mnemetic thing which is very similar but explained in a different way?
  - when you do this clearly notate that you are explaining it in two different ways
- color code (for matrix mult there should be color coding)
- diagrams / flow charts or anything
- mooooore examples, simple examples, easy examples, tiny expamples, self contained no new info examples!!

## distilled rules (from working sessions)

**who is the student.** ground every call in the concrete end-user: "if you were a math 2 student (no precalc), what would you be unfamiliar with?" the weak-math student is the constant tie-breaker, not abstract completeness.

**default to no.** demand justification for each inclusion. "why determinant?" "why random forest?" make every addition defend itself, then often cut it anyway. prefer filling gaps (used-but-not-taught, needed-but-skipped) over adding new comprehensive topics.

**teach the picture, not the abstraction.** don't teach abstractions that are hard to feel; teach the concrete picture a beginner can hold. dropped "linear"/"linearity" entirely: a matrix is a map that moves points, and moves a whole set of points at once; matrix times matrix = applying that map to each column; tensors = keep stacking into new dimensions. pick the framing a beginner can picture, not the formally-correct term.

**test each jargon word.** drop the jargon you don't need; keep the jargon that's already natural. "shear" out (just "matrix"); "rotation"/"quarter turn" kept. ask of each term: does the student need this word, or am i importing it out of habit?

**never assert unverified; read the primary source.** reviewing from memory while sounding grounded is the cardinal sin ("you didn't actually read the sources themselves bro"). verify every figure and number by building and actually reading the rendered PDF; a clean compile is not a correct output.

**show every intermediate step, even in linear algebra.** matrix add / subtract / multiply / inverse display the entry-by-entry arithmetic; never jump to the answer. transparency is not only for algebra-heavy work.

**expand abstract rules into concrete numbers.** distributive / associative / scaling stated symbolically are opaque to new students; show both sides computed down to the same matrix.

**the "harder" problem has to actually be harder.** with 2 warm-ups + 1 stretch, the stretch must escalate (2D -> 4D, integers -> fractions, scalar -> matrix, one point -> a whole set), not just be a third rep.

**the worksheet must stand alone.** cut all filler: no encouragement, no "these pull together several ideas, take your time," no intro line explaining the format. a teacher supplies live context; the page should be as self-sufficient as possible. strip header cruft: title only, no course line, no subtitle. motivation gets quarantined in the intuition box, never scattered into the prose.

**draw the operation, don't just compute it.** operations need graphics, not just worked numbers: show what a map does (doubling: square -> bigger square; rotation: a square spinning with a marked corner, drawn so an arrow turns into its transformed version, with the turn direction unmistakable). label figure corners with their vectors so the picture ties to the matrix columns. draw the mechanic itself: the row-meets-column "overlap" entry diagram, built as an intermediary (the row and the column shown on the result, with the overlap cell in a new color). beginners can't infer the picture; draw it whenever possible.

**color, done right.** colors must be clearly distinguishable (blue vs teal was too close: use blue vs orange). color-code row by row in every matrix computation while students are new to it. and color must encode ONE operand: color only the entries of the colored thing (the rows); the shared operand (the vector, or the second matrix) stays black, so you can see it repeat and get dotted with each colored row. the black then reads as its own meaningful color. don't let a color bleed onto whatever number happens to sit next to it.

**intuition box, not applications box.** after an operation's definition, give ONE line: the cool, accessible fact that shows why we care, written for someone who's never seen the operation (dot product = alignment: big when the vectors point the same way, zero at a right angle, negative when opposed). never ML-applications jargon (weights/layers are opaque to a beginner), never bullets, never "this is everywhere in ML." a vague tell is worse than nothing.

use the things that are applicable from here:

Aa

home
writing
poetry
vibes
projects
other
back
my learning stack
I LOVE LEARNING
5/16/2026
contents
others' ideas (more here)
11 principles from the math academy way (also just the entire book is great too)
advice on upskilling
a good interview of andy matuschak about active reading
ultralearning (the book)
tools for thought: https://guzey.com/education/is-anything-inherently-difficult/
Secret to Learning Electronics - Fail and Fail Often!!
my experiences
contextualized learning!! (more here)
heavily contextualized learning -> deep mechanistic understanding
effort!! (more here)
<-> explaining things in my own words, derive in my own way, etc etc
using really good resources (more here)
getting a mentor is highly important and will crazily elevate learning (more here)
the social aspect certainly matters—mentor is only half the equation
finding connections to previous content
be more conscious of incentives/goals and how they line up against learning
engineering motivation
optimizing learning is really really hard
previous
current
school
comparisons

I've seen a lot of tech stack blogs recently (which, to be clear, are really great!).

jason.ml tech stack
harsh dadhich
I might want to post something like that soon as well (there is a lot to go through). But before that, here is something more important to me: my learning stack.

first, a bit of theory#
For me, the purpose of theory is to ground a learning framework in actual experiences that created positive learning experiences in the past (in a way, "ensuring" the system will work). I'll split it into reading from sources and my own experiences (which are in many cases connected)

others' ideas (more here)#
11 principles from the math academy way (also just the entire book is great too)#
• Active Learning - students learn more when they are actively performing learning exercises as opposed to passively consuming educational content. • Deliberate Practice - effective learning feels like a workout with a personal trainer and should center around individualized training activities that are chosen to improve specific aspects of one's performance through repetition and successive refinement. • Mastery Learning - each individual student needs to demonstrate proficiency on prerequisite topics before moving on to more advanced topics. • Minimizing Cognitive Load - because our brains can only process small amounts of new information at once, it's critical to break down skills and concepts into tiny steps. • Developing Automaticity - to free up mental processing power, it's also critical to practice low-level skills enough that they can be carried out without requiring conscious effort. • Layering - learning is about making connections. The more connections there are to a piece of knowledge, the more ingrained, organized, and deeply understood it is, and the easier it is to recall. The most efficient way to increase the number of connections to existing knowledge is to continue layering on top of it - that is, continually acquiring new knowledge that exercises prerequisite or component knowledge. • Non-Interference - conceptually related pieces of knowledge should be spaced out over time so that they are less likely to interfere with each other's recall. New concepts should be taught alongside dissimilar material. • Spaced Repetition (Distributed Practice) - reviews should be spaced out or distributed over multiple sessions (as opposed to being crammed or massed into a single session) so that memory is not only restored, but also further consolidated into long-term storage, which slows its decay. • Interleaving (Mixed Practice) - the effectiveness of practice is diminished when a single skill is practiced many times consecutively beyond a minimum effective dose. Review problems should be spread out or interleaved over multiple review assignments that each cover a broad mix of previously-learned topics. In addition to being more efficient, this also helps students match problems with the appropriate solution techniques. • The Testing Effect (Retrieval Practice) - to maximize the amount by which your memory is extended when solving review problems, it's necessary to avoid looking back at reference material unless you are totally stuck and cannot remember how to proceed. For this reason, it's necessary to test frequently as a part of the learning process itself. • Gamification - when game-like elements (such as points and leaderboards) are properly integrated into student learning environments, students typically not only learn more and engage more with the content, but also enjoy it more. However, these gamified elements must be aligned with the goals of the course, the motivations of the students, and the context of the educational setting. Further, they need to be resistant to "hacking" behaviors that attempt to bypass learning by exploiting loopholes in the rules of the game.

advice on upskilling#
this is sooooooooo resonant: "Just do the damn work. Work smart (efficiency) and hard (volume), and reap the reward."

a good interview of andy matuschak about active reading#
constantly asking himself questions
making his own flashcards on the fly for retention
ultralearning (the book)#
my review is that the principles are decent (less comprehensive than the math academy way but still valid) not that mechanistic

tools for thought: https://guzey.com/education/is-anything-inherently-difficult/#
this is really good! has many good examples

Secret to Learning Electronics - Fail and Fail Often!!#
my experiences#
contextualized learning!! (more here)#
I have found that math formulas by themselves are highly isolated and unuseful; only after the context is deeply embedded within brain does the formula itself become highly useful by itself
the most useful context is often grounded to patterns i know and/or knowledge we know
specifically for the formula, i want to know
when to apply it
how to apply it
when it breaks down
how exactly it works / why it works
things that are similar to it
versions of it
etc etc
by trying to apply a formula it and sometimes doing stuff wrong, we show examples of these boxes filled with content to our brain
and for some reason when i am the one applying it i learn it better but theoretically being shown a buncha applications of the thing is enough
one of the things here is for sure the testing effect, but also making ourselves do it ensures there is no misunderstanding of what exactly we know (because often there are misunderstandings, esp if we are new to it)
whenever i encountered a formula or theorem in class or outside, i would AT LEAST 1) try it out on some examples 2) either see or derive a proof
(see what i did there? i gave an abstraction and then some of its implementations and relating ideas to contextualize it!) <- this itself is an example of the abstraction as an abstraction! abstraction all the way
heavily contextualized learning -> deep mechanistic understanding#
makes everything else later so much easier; also makes the learning so much useful in the future (wont forget it, create connections across disciplines, etc) i hypothesize that just like the michael nielsen anki experiments, doing those rote computations and examples etc in a disciplined way was what made me so good at math

math academy also makes you do this, supporting this hypothesis constantly having to retrieve definitions of things and notation → friction and also takes away attention from the more important bigger things at hand -> frustration <-> https://supermemo.guru/wiki/Do_not_memorize_before_you_understand
generalization is math academy "prerequisites", learn previous knowledge well before moving on (one of the reasons group edu is really hard)
effort!! (more here)#
in conjunction with the math academy way, the state of optimal learning is highly uncomfortable
also connects to andy matuschak active reading; constantly asking myself questions and checking for understanding while reading is very cognitively tasking (kinda like skimming)
many times i am motivated by either 1) the prospect of learning really quickly or 2) the skills / knowledge i get by learning (and obv quickly is preferred)
<-> explaining things in my own words, derive in my own way, etc etc#
often takes a lot of effort to constantly be doing this is also what andy andy matuschak was doing when reading the quantum mechanics textbook

using really good resources (more here)#
there are a couple of sources of info that are great

i havent seen S+ exist yet
i dont know a nice way to get S tier content in arbitrary topics. usually S is a curated resource stack with 1) correct content 2) spaced repetition & memory gimicks built in and 3) hella qol stuff
an example of one is math academy i think
ive found that A is roughly a language model
especially for something like an ap class, it can 1) act as a tutor with a lot of experience 2) provide me with infinite time 3) understand and keep a close to flawless understanding of the entire knowledge base at once 4) explain things well 5) code super quickly to make visualizations if needed 6) make cards to put into memory gimick machines like anki or mochi
the only issues: it takes some setup (also inference is also sometimes just slow) and it costs some money (like $20/m for anthropic or openai subscription but a lot of people already have them)
textbooks are usually B tier (works but so much missing, hard to connect to, no cards or anything)
C: reading a buncha sources online and trying to organize info
highly difficult, takes time, not guarenteed to have materials be correct, can have pitfalls of unorganized information, etc
its highly important that content is correct.

getting a mentor is highly important and will crazily elevate learning (more here)#
cold email ppl, ask around circiles
without mentors, you need to just do random stuff instead of having guidance
revise what you need to do over time when you learn
this is the whole point of PIs or like managers in labs and companies, mentorship makes stuff soooooo easy
even just the initial "you should look at xyz field and abc problem" could potentially save hours and hours of running in circles by yourself
extending, can look to online forums and stuff to get crowd sourced directionality (although much worse than mentor)
also generally mentorship is just good (not only for learning)
the social aspect certainly matters—mentor is only half the equation#
also classmates + teacher (which is a plus on school learning) find people to talk about the learning with online or in person Mismatched collaborators drain projects. Cost of fit-mismatch on a project > logistical friction of working alone. highly aligned collaborators / advisor type people are insanely instrumental ("advisory type" is very broad, could be a good friend that cares about you and is curious about your proj) a really good way to hit so many positive things (learn, grow, meet ppl, achieve / brand)

good for community and social
good for getting more ideas on what to do
good for practicing explaining in your own words, practicing articulation
→ a generalization of typical research where you check in with pi often and startup land where talk to advisors, investors, and customers; nueva project where you talk to friends and teacher abt it
this could just be like "i made a thing, what do you think" to a friend or mentor, another reason why doing stuff in mentors' spaces is good (←→ research mentorship)
"Ideal state: grind → chat w/ ppl (or reflect or something) → grind. Every flow state in the reflections (break-those-blocks, databox, mug warmer, eeg, pause, wikihub sprint) had fast feedback + external checkpoints. Pick projects with short feedback loops or engineer loops in."
"Famous open-door point: Shannon's closed-office peers were productive short-term; Shannon worked with the door open and stayed relevant longer because he paid the "price of admission" to hear what problems mattered." https://harrisonqian.com/writing/learning_understanding_connections
perspectives & complimentary skills from the people are so good Also mentors in the field can guide you to cool problems
https://www.benkuhn.net/11/
finding connections to previous content#
this is pretty clear, highly corroborated

MIT Challenge - Scott H Young — https://www.scotthyoung.com/blog/myprojects/mit-challenge-2/ in terms of note taking, connections are hella good
wikipedia / llm wiki style; im sure org-mode / jack has some good stuff for this
ideaflow is nice but like i too often want to refer to specific lines or sentences
creates connections in brain & understanding
will think of stuff, its good to remember it / note it down
need low friction for this kinda thing
knowledge compounds n² "everything is connected; the more you know it scales n^2." → quantitative justification for your "find connections to previous content" item. one liner you wrote, not in the excerpt, but it's the math behind why connection-finding matters.
be more conscious of incentives/goals and how they line up against learning#
learning for the sake of doing projects is fun and often is the best motivator for learning however purely doing things for the actual product itself or the joy of working on the project can lead to less absolute functional or academic learning gains that are useful in the future

especially this can lead to completely abandoning learning for the outcome
examples:
spent hella time (like 6m or something) implementing snake rl -> got pressured to do better -> forking someone else's env implementation and training implementation and env ui—making a buncha changes sure but still like not really mine
submitting someone else's avl tree implementation as my own after trying hella to implement from scratch (lots of bugs)
spending hella time trying to implement from scratch & understanding GMM RNN VAE but in the end hella bugs -> walk through the papers with code article on it -> discard hella of my own code and replace it with theirs
pretending to know something in a convo
tks microsoft datacenter cooling project—doing some research initially + reading (which is really good) but then doing hella manus, claude deep research, not engaging with it -> spent like 30+h on something at the end of the summer that was utterly meaningless but got a decent result??
did a bit of this ↑ for interiority becuase deadline but understood soooo much more than doing stuff before
however, there is much to learn from projects than just academic learning (namely, self understanding, soft skills, etc)

engineering motivation#
"why does this matter?" - someone whose goals are ultralearning

for a couple of reasons:

one:
if you arent motivated to do it
two:
even if you theoretically are motivated, you are probably less disciplined than you think
this is because humans are many times limited by their brain functions
with full motivation you will also spend much more time on it / think aobut it much more -> good
three:
research suggests that while having fun or experiencing pain / pleasure, you learn better (not completely validated)
curiosity is a good one!

I think it is a very good way to motivate learning; I like the paradigm of showing young people a lot of different options and cool fields such that they will like at least one of them and feel excited about it.
For certain things such as high skill training, I do feel that it is mostly only useful for the beginning parts though—motivation in later stages can come from other sources (especially since curiosity is a bit spurious sometimes :P). Advice on upskilling by Justin Skycak employs a similar idea:
Stage I: Fun and exciting playtime. Students are just starting to develop awareness and interest in the talent domain. The teacher provides copious positive feedback and approval and encourages students to explore whatever aspects of the talent domain they find most exciting. Students are rewarded for effort rather than for achievement and criticism is rare.

Stage II: Intense and strenuous skill development. Students are fully committed to increasing their performance. The teacher becomes or is replaced by a coach, who focuses on training exercises where the sole purpose is to improve performance. These exercises are demanding, and the coach provides constructive criticism to help the student perform the exercises properly. Positive feedback is provided in response to achievement; effort is assumed.

Stage III: Developing one's individual style while pushing the boundaries of the field. Students are proficient in all the foundational skills in the talent domain. They are so committed that they center their entire lives around the talent domain, no matter the sacrifice, and typically work with a world-class expert in the talent domain. The expert helps the student identify and lean into their individual strengths so that they can excel beyond perceived human capabilities.

also, talking people who also like the thing is really good for this; community great motivator

one of the things we can do is the savor in understanding and insight into the thing; dont just rush past it and be like "ok next thing"

optimizing learning is really really hard#
The fundamental issues making personalized education difficult include teacher-to-student ratios that are too high for meaningful individualization. Even schools like Nueva achieve only 'somewhat meaningful' personalization, far from the mathematically tailored approach that would produce exceptional results. Beyond ratios, there's the challenge of understanding how individual students think and learn

humans are weird asf and memory and understanding is many times unpredictable w.r.t. outside influences like trauma, distraction, social interaction & dependence also sometimes ill just be explained something and immediately understand it (for no particular reason) and vice versa <-> every human is different

this is why i think "list of comprehensive independent highest magnitude principles" and not "get all of the principles" is so important; in many ways if we really want to optimize then some n of 1 testing should be going on and everyhting should be catered to a single person
second, a bit of systems#
ok we have now established a decently clear view of the things we wish to implement. i will describe my previous and current setups and compare it to school

previous#
ill give you an example of a particular learning project i did around two and a half years ago, partly because i both didnt really have a "system" back then and dont really remember my mindset going into things. i was really curious about reinforcement learning bc of a code bullet video on training snake so i

got my computer and started coding a really basic version of reinforcement learning: q-learning
literally for each step, what are the actions that we previously did and what outcomes did they lead to
worked pretty poorly
started using gymnasium to run some deep q network and a2c and ppo using stable baselines 3
in the middle i was like "hey lets learn more about the algorithms themselves"
hopped onto a hugging face "course" (i put it in quotes because i really didnt learn much from it) and read along, maybe ran some collab notebooks
tried to read some of the papers/math but it wasnt that great because at the time i was not big into math & didnt put thaat much effort into actually understanding stuff
then at some point i just forked some other person's repo becuase my stuff wasnt working as well as i wanted it to
current#
a current project im doing: learning about optimizing & structuring embedding spaces how it started was i had this vague idea of like "hey wouldnt it be cool if i could use smells to make me feel/remember certain things? also: what about a voice model that can take speech and both transcribe but attach emotion / feeling labels onto it? also: the smell of fresh air is oh so good, that would literally be like a safe drug lmao" then i did some reading on some of the topics at the suggestion of claude

contrastive predictive coding -> drilled down on the math with mochi cards
wav2vec 2.0 -> didnt need to do math as much because it was mostly a build on of CPC
BLIP-2 -> did more understanding of math & q-formers then i talked to some people about it and organized it into a more structured proposal for research (to send to people and apply to grant type things like this) currently i have been running experiments and reading more papers
school#
my school is a bit different and quirky. ill describe two kinds of classes the first one is a more traditional math class:

two days a week i will be in the class for 75 min and then usually do some problems on our own but sometimes get direct instruction for a topic
outside of school we are expected to spend 30m between classes to work on stuff / think about the content
sometimes do tests to show understanding
comparisons#
school is pretty effective in many ways

the social aspect is pretty important as per previous theory about social
social with more rigid structure comes with people get left behind and or want to go ahead (more generally, lack of autonomy)
it is also the case that school isnt just for learning optimization
the teacher being there and being available to chat is really really useful (mentor)
i also would say that school is very gameable so if you arent really trying to learn, it cant force you to learn that much (a bit of spaced repetition on the core ideas / things you need to memorize will get you that knowledge on the test, especially doing a successful repetition the day before the test or some amount of hours before the test ensures that you will know it on the test)

personal stuff is also great in its own way (complimentary)

third, a couple of next steps (for myself)#
create list of comprehensive independent highest magnitude principles (prune some of the not important ones)
create system that implements all of them with high fidelity
iterate
