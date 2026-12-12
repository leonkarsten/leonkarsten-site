---
title: "I-TRACE+: when to trust a gut feeling, and how to test it"
summary: "A method I put together for the moment someone in a decision meeting says \"this doesn't feel right\". Six short steps turn the feeling into quick tests, so it can stop a bad call but never push one through on its own. With a worked example, the decision rules, and where it falls short."
updated: 2026-12-12
tags: ["decision-making", "method", "framework", "gut-check"]
draft: false
---

Every decision meeting has the moment. The numbers are in, the slides look fine, and someone experienced says: "I can't put my finger on it, but this doesn't feel right."

There are two usual responses, and both waste something. The first is to overrule the feeling because it isn't data. That can throw away years of experience that never made it into a spreadsheet. The second is to go along with it, usually because of who said it. Then a feeling that may really be tiredness, nerves or office politics ends up making the decision.

I-TRACE+ is the method I put together in 2025 for the ground between those two. It doesn't replace the tools you already use to decide, such as a risk matrix, a cost–benefit case or a stage-gate review. It sits on top of them and handles the one thing they leave out: where a gut feeling comes from, and whether it deserves weight this time. The parts come from research on expertise, decision-making and forecasting. The combination and the name are mine.

If you want to try it on a real decision, [Gut Check](/tools/gut-check/) is a run sheet for it that works in your browser and applies the rules as you go.

## The one idea

**Intuition gets airtime; evidence gets conviction.** A gut feeling is a signal worth testing, not a verdict. The whole method hangs on one rule that follows from this: a gut feeling may pause or stop a decision, but it can never approve one on its own. A "yes" always needs support from outside the feeling.

## What a gut feeling is

Intuition isn't a sixth sense, and it isn't the opposite of thinking. For an expert it is mostly fast pattern recognition: the situation looks like others they have seen, and they know how those went before they can say why. Burke and Miller (1999) interviewed managers about the intuitive calls they made, and most of them traced those calls back to experience.

Klein (1998) found the same thing among fireground commanders. They seldom compared options side by side. They recognised the situation as a familiar type, pictured one course of action playing out, and adjusted it, or dropped it if the picture went wrong. He called this recognition-primed decision making.

Often the pattern shows up in the body before it shows up as a thought. Damasio's (1996) somatic marker hypothesis proposes that bodily states, learned from past outcomes, flag some options as bad before we have reasoned our way there. That is a good reason to take the feeling seriously. It is an equally good reason not to take it at face value, because the same knot in the stomach can come from a bad night's sleep, a senior person in the room, or a project someone would hate to lose.

So the feeling is data. The work is finding out what it is data about.

## When a gut feeling deserves weight

Kahneman and Klein (2009) came at intuition from opposite ends: Kahneman from the study of biases, Klein from studying experts at work. They expected to disagree and mostly didn't. Their shared conclusion is the core of this method: an intuition is only as good as the setting in which it was learned. Two things decide that:

- **The setting is regular enough to learn.** Real cues exist that predict what happens next.
- **The person has had the chance to learn those cues**, through long practice and feedback that came back quickly enough to correct them.

They add a warning that matters more than anything else here: how sure someone feels tells you nothing about whether they are right. Seniority doesn't either. A twenty-year veteran in a field that changed last year can have a strong, sincere and wrong gut feeling.

## The picture

<figure>
<svg viewBox="0 0 760 450" role="img" aria-label="The I-TRACE+ framework. Six steps in order: Identify, Test, Retrieve, Anchor, Check, Evidence. An intuition-capability rating feeds into Test. After Evidence, a plus loop: log the decision, score it against the outcome, codify what held.">
  <defs>
    <marker id="itrace-arrow" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse">
      <path d="M0,0 L10,5 L0,10 z" fill="#1b3a5c"/>
    </marker>
  </defs>
  <rect x="180" y="4" width="400" height="50" rx="12" fill="#fbf5e8" stroke="#1b3a5c" stroke-width="2"/>
  <g font-family="Inter, system-ui, sans-serif">
    <text x="200" y="26" font-weight="700" font-size="15" fill="#1b3a5c">IC · Intuition capability</text>
    <text x="200" y="45" font-size="12" fill="#4a413a">experience · knowledge · literacy · reflection · regulation</text>
  </g>
  <line x1="380" y1="54" x2="380" y2="78" stroke="#1b3a5c" stroke-width="2" marker-end="url(#itrace-arrow)"/>

  <rect x="0" y="80" width="236" height="120" rx="18" fill="#1b3a5c"/>
  <text x="18" y="128" font-family="Righteous, 'Trebuchet MS', sans-serif" font-size="40" fill="#f6ecd8">I</text>
  <g font-family="Inter, system-ui, sans-serif" fill="#f6ecd8">
    <text x="64" y="120" font-weight="700" font-size="17">Identify</text>
    <text x="18" y="158" font-size="13.5">Write the feeling down</text>
    <text x="18" y="178" font-size="13.5">with direction and strength</text>
  </g>

  <rect x="262" y="80" width="236" height="120" rx="18" fill="#7db9c1"/>
  <text x="280" y="128" font-family="Righteous, 'Trebuchet MS', sans-serif" font-size="40" fill="#1b3a5c">T</text>
  <g font-family="Inter, system-ui, sans-serif">
    <text x="326" y="120" font-weight="700" font-size="17" fill="#1b3a5c">Test</text>
    <text x="280" y="158" font-size="13.5" fill="#2a241f">Valid cues? Expertise?</text>
    <text x="280" y="178" font-size="13.5" fill="#2a241f">Fast feedback? Pass or fail</text>
  </g>

  <rect x="524" y="80" width="236" height="120" rx="18" fill="#f2c35b"/>
  <text x="542" y="128" font-family="Righteous, 'Trebuchet MS', sans-serif" font-size="40" fill="#1b3a5c">R</text>
  <g font-family="Inter, system-ui, sans-serif">
    <text x="588" y="120" font-weight="700" font-size="17" fill="#1b3a5c">Retrieve</text>
    <text x="542" y="158" font-size="13.5" fill="#2a241f">Up to 5 cues, 2 past cases,</text>
    <text x="542" y="178" font-size="13.5" fill="#2a241f">each turned into a test</text>
  </g>

  <line x1="236" y1="140" x2="260" y2="140" stroke="#1b3a5c" stroke-width="2" marker-end="url(#itrace-arrow)"/>
  <line x1="498" y1="140" x2="522" y2="140" stroke="#1b3a5c" stroke-width="2" marker-end="url(#itrace-arrow)"/>
  <path d="M642 200 V220 H118 V238" fill="none" stroke="#1b3a5c" stroke-width="2" marker-end="url(#itrace-arrow)"/>

  <rect x="0" y="240" width="236" height="120" rx="18" fill="#f7c78e"/>
  <text x="18" y="288" font-family="Righteous, 'Trebuchet MS', sans-serif" font-size="40" fill="#1b3a5c">A</text>
  <g font-family="Inter, system-ui, sans-serif">
    <text x="64" y="280" font-weight="700" font-size="17" fill="#1b3a5c">Anchor</text>
    <text x="18" y="318" font-size="13.5" fill="#2a241f">Reference class, base rate,</text>
    <text x="18" y="338" font-size="13.5" fill="#2a241f">3 similarities, 3 deltas</text>
  </g>

  <rect x="262" y="240" width="236" height="120" rx="18" fill="#f2994a"/>
  <text x="280" y="288" font-family="Righteous, 'Trebuchet MS', sans-serif" font-size="40" fill="#1b3a5c">C</text>
  <g font-family="Inter, system-ui, sans-serif">
    <text x="326" y="280" font-weight="700" font-size="17" fill="#1b3a5c">Check</text>
    <text x="280" y="318" font-size="13.5" fill="#2a241f">Biases, confounds, and</text>
    <text x="280" y="338" font-size="13.5" fill="#2a241f">where the feeling comes from</text>
  </g>

  <rect x="524" y="240" width="236" height="120" rx="18" fill="#e8542f"/>
  <text x="542" y="288" font-family="Righteous, 'Trebuchet MS', sans-serif" font-size="40" fill="#2a241f">E</text>
  <g font-family="Inter, system-ui, sans-serif" fill="#2a241f">
    <text x="588" y="280" font-weight="700" font-size="17">Evidence</text>
    <text x="542" y="318" font-size="13.5">48-hour tests, then kill,</text>
    <text x="542" y="338" font-size="13.5">continue or escalate</text>
  </g>

  <line x1="236" y1="300" x2="260" y2="300" stroke="#1b3a5c" stroke-width="2" marker-end="url(#itrace-arrow)"/>
  <line x1="498" y1="300" x2="522" y2="300" stroke="#1b3a5c" stroke-width="2" marker-end="url(#itrace-arrow)"/>
  <line x1="642" y1="360" x2="642" y2="388" stroke="#1b3a5c" stroke-width="2" marker-end="url(#itrace-arrow)"/>

  <rect x="1" y="390" width="758" height="50" rx="14" fill="none" stroke="#1b3a5c" stroke-width="2" stroke-dasharray="6 5"/>
  <text x="22" y="426" font-family="Righteous, 'Trebuchet MS', sans-serif" font-size="30" fill="#1b3a5c">+</text>
  <text x="56" y="421" font-family="Inter, system-ui, sans-serif" font-size="15" fill="#2a241f"><tspan font-weight="700" fill="#1b3a5c">After the decision:</tspan> log it, score it against the outcome, codify what held</text>
</svg>
<figcaption>The I-TRACE+ framework. Own work, © 2025 Leon Karsten. Redrawn here in this site's colours.</figcaption>
</figure>

## The six steps

| | What you do | What you keep |
|---|---|---|
| **I**dentify | Give the person ninety seconds, uninterrupted, to say what they feel. Write it down word for word. Record whether it argues for or against, and how strong it is from 1 to 10. | One line, with the time. |
| **T**est | Check the three conditions: real cues, proven expertise, quick feedback. All three pass: the feeling counts as evidence. Any one fails: it becomes a hypothesis and nothing more. | A pass or fail, with the evidence behind each tick. |
| **R**etrieve | Ask what the feeling is made of: up to five cues and up to two past cases it brings to mind. Turn each cue into a test that can run within 48 hours. At least one test must be able to prove the feeling wrong. | A cue list and a test list, each test with an owner. |
| **A**nchor | Find a group of similar past decisions and write down how they turned out (the base rate). List three ways this case is like them and three ways it differs. Someone else checks the choice of group. | A half-page reference-class card, initialled by the reviewer. |
| **C**heck | Name the biases likely in play, anything that could be distorting the feeling (sleep, stress, time pressure, a senior person's view), and where the feeling might really come from. | One line each, and whether the bar for evidence goes up. |
| **E**vidence | Run the tests. For each one, record the probability before and after on fixed bands, and the action: kill, continue or escalate. | An evidence log: before → evidence → after → action. |

The **+** is what happens after the decision. The one-page record is filed with links to the evidence, the outcome is later scored against what was predicted, and whatever the feeling turned out to be right about is written into a checklist or procedure, so the next person doesn't need the feeling to catch it.

### Test: a gate with a clear pass or fail

The three questions come straight from Kahneman and Klein (2009):

1. **Are there valid cues?** Has this kind of situation shown learnable patterns before?
2. **Is the expertise real and shown?** A track record in this exact domain, not just years of service.
3. **Is there quick feedback?** Do mistakes of this kind normally show up within eight to ten weeks, so the person has been corrected often enough?

Ask one more question alongside them: has anything changed recently, such as the technology, a supplier, the process or the rules? If so, yesterday's patterns may no longer hold, and the feeling should count for less.

The gate is pass or fail on purpose. Half-passes drift into "well, she's very experienced", which is the exact thing the gate exists to stop.

Next to the gate sits a quick rating of the person's intuition capability, each out of five: depth of experience in this domain, technical knowledge, how familiar they are with decision methods, and how much they reflect on their own calls. A fifth item flags emotional regulation. People differ in how well they can tell a pattern from anxiety, and a low score here is no judgement of character. It means the session needs a neutral facilitator and a higher bar for evidence.

If the gate fails, the feeling isn't thrown out. It goes into **hypothesis-only mode**: it shapes which tests get run but can't support a "yes". Before anything is escalated in this mode, you need at least one technical test and at least one check with the people affected.

### Retrieve: what the feeling is made of

This step borrows the critical decision method (Klein et al., 1989), a structured interview for drawing out what experts notice. The full version reconstructs a real incident over hours. Here it is cut to ten or twenty minutes and a few fixed, non-leading questions:

- What exactly did you notice?
- What do you expect to happen, and why?
- What past case does this remind you of?
- What would you need to see to feel less uneasy?

Capture the answers straight away. Memory rewrites itself quickly, so the older the incident, the more you need emails, logs or reports to back up what people remember.

Then turn each cue into a small test with an owner, a method and a deadline. Make at least one of them a test that could show the feeling is wrong. Without it, the tests only go looking for support.

### Anchor: the outside view

People planning something tend to look at it from the inside: the plan, the team, the reasons it will work. Kahneman and Lovallo (1993) called this the inside view, and it reliably produces over-optimistic forecasts, which is part of what is known as the planning fallacy (Buehler et al., 2010). The fix is the outside view: ask how similar decisions have actually turned out. Flyvbjerg (2008) turned this into reference class forecasting and showed it working on large infrastructure projects.

For the reference class, pick cases with the same mechanism, a similar context and the same regime (no major change in technology or rules since). Record the base rate, then three similarities and three differences. A second person initials the choice. If no decent class exists, say so, label it weak, and raise the bar for evidence. Don't force a fit.

### Check: where the feeling comes from

Three short lines:

- **Biases.** Is a vivid past failure making this one feel likelier than it is (availability)? Are we only noticing what fits (confirmation)? Are we weighing the possible loss more heavily than an equal gain (loss aversion)?
- **Confounds.** Has the person had little sleep, or are they stressed or rushed? Is there a senior person in the room whose view is known?
- **Affect.** Name the feeling in one word, rate its strength, and mark where it most likely comes from: pattern memory, status or ego, a relationship, politics, or something else.

The rule: if the feeling is 7 or stronger and doesn't come from pattern memory, raise the bar for evidence and add a test done by someone independent. Raise the bar for any confound too. If hierarchy could be shaping what people say, make at least one test anonymous or run by an outsider.

### Evidence: from tests to a decision

Probabilities go on five fixed bands. That keeps the numbers honest without pretending to more precision than you have:

| Band | Probability |
|---|---|
| Very unlikely | 0.1 |
| Unlikely | 0.3 |
| Even | 0.5 |
| Likely | 0.7 |
| Very likely | 0.9 |

The idea of tying words to numbers goes back to Sherman Kent (1964). He found that colleagues who had all signed off on the phrase "a serious possibility" meant odds anywhere from about one in five to four in five. Use the same bands for every decision so the results can be compared later.

Each test gets one line: the band before, the evidence, the band after, and the action. Move one band per solid result unless there is a strong, written reason to move further. The band before comes from a named source: the base rate, an earlier result, or a recorded expert estimate.

Decide in advance which mistake you would rather make. Signal detection theory sorts every call into four outcomes: a real warning heeded (a hit), a real warning ignored (a miss), a false warning heeded (a false alarm), and a false warning dismissed. Where you set the threshold depends on what each mistake costs (Lynn & Barrett, 2014). For a launch that could hurt your reputation, you might accept more false alarms, meaning more delays, to avoid misses. Agree this as policy before the meeting, not during it.

## The decision rules

**Pause or stop** when a feeling against the decision has passed the Test gate and at least one test confirms the risk.

**Proceed** only with support from outside the feeling, and the bar rises with what's at stake:

| At stake | Needed to proceed |
|---|---|
| Low, and easy to reverse | The base rate supports it, or one strong confirming test |
| Medium, partly reversible | The base rate supports it, or two strong confirming tests |
| High, hard to reverse, or a reputation at risk | The base rate supports it **and** two strong confirming tests, **plus** an independent check |

**In hypothesis-only mode**, nothing is approved on the strength of the feeling. Go ahead through a pilot with stop-or-continue criteria set in advance.

**Raise the bar one row** when the Check step found a confound, a strong feeling from a source other than pattern memory, a weak reference class, or a recent change in the domain.

To size what's at stake, I use a rough money figure: the volume exposed, times the hit to margin if it goes wrong, plus penalties and rework, plus a note for the reputational tail (for example, the chance of losing future orders, times their value). In rand, my starting bands are under R250 000 and easy to reverse for low, R250 000 to R2 million for medium, and over R2 million for high. Set your own. I call this the value at risk, but it isn't the statistical measure banks use under that name. It's a quick estimate of the money in play.

## A worked example

Copperpot Roasters is an invented coffee roaster (the same one that runs through [Statement Studio](/tools/statement-studio/)). It plans to move all fourteen of its retail coffees from foil bags to a new home-compostable bag in one go, across the three grocery chains that stock it.

**What's at stake.** Three months of retail sales, about R3.6 million, are exposed. If the bags fail, roughly 35% of the margin on that is lost (R1.26 million). Add R0.5 million for returns, chain penalties and repacking. Add a reputational note: a one-in-four chance that a chain delists the range for a quarter, worth about R2.4 million in gross profit (R0.6 million). That totals about R2.36 million: high.

**I: Identify.** At the launch meeting the production lead says: "If we switch all fourteen at once, we'll be pulling stock off shelves by March. Start with two." The feeling argues against the plan, at 7 out of 10. It is partly reversible: the old bags can come back, but a chain that has seen puffed or stale bags on its shelf remembers.

**T: Test.** Valid cues? Yes: Copperpot has changed packaging three times in nine years, and every problem traced back to the same few causes: the seal layer, the valve, and the packing shift's skills. Proven expertise? Yes: eleven years running the packing line, and the lead ran the last two changeovers. Quick feedback? Yes: seal failures and stale-coffee complaints show up within four to eight weeks. Nothing has changed in the domain except the bag itself. Capability ratings are 5, 4, 3 and 4, with no regulation flag. **Gate passed: the feeling counts as evidence.**

**R: Retrieve.** The cues:

1. The bag's supplier changed the sealing layer last month, and it hasn't been tested at coastal humidity.
2. The degassing valve is a new make, and dark roasts give off a lot of gas in their first days.
3. Two of the four night-shift packers haven't worked with the new heat-sealer settings.
4. One chain's distribution centre is in a humid coastal city.

The past cases: in 2019 a valve change went across every coffee at once, bags puffed on the shelf, and one chain delisted two coffees for a quarter. In 2022 a new film was tried on two coffees for six weeks, the settings were fixed, and the full change went smoothly.

**A: Anchor.** The reference class is the packaging-material changes at Copperpot and two other roasters that share notes, from 2016 to 2025: eleven changeovers. Done all at once, four out of seven went cleanly in the first eight weeks (57%). Piloted first, three out of four did (75%). Similarities: a new material from an outside supplier, mixed experience on the packing line, and products sold through grocery chains. Differences: a coastal distribution centre, a dark-roast range that degasses harder, and a chain range review in ten weeks. The class is small, which the reviewer noted when initialling it.

**C: Check.** Availability: yes, the 2019 delisting is the story everyone tells. Loss aversion: possibly. Confound: the production lead has been on night shift all week. The feeling is labelled "uneasy", strength 7, from pattern memory. The affect rule doesn't fire, but the confound raises the bar, so the quality lead, who wasn't in the meeting, is asked separately. She raises the seal and the valve on her own. One pressure runs the other way: the owner is keen on a big green launch.

**E: Evidence.** Four tests, all done within 48 hours. The second test was chosen because it could prove the feeling wrong.

| Test | Before | Evidence | After | Action |
|---|---|---|---|---|
| H1: the new seal weakens at 85% humidity | Even | Twenty bags soaked for 48 hours: seal strength fell about 30%, against about 5% for the foil bags. The supplier's data sheet only covers 75% humidity. | Likely | Escalate: ask the supplier for a sealant rated for coastal humidity, then retest |
| H2: the valve can't handle dark-roast gas | Even | Ten dark-roast bags packed: none puffed after 48 hours, and the valves vented normally. | Unlikely | Kill: this part of the feeling was wrong |
| H3: the night shift can't hold the new settings | Likely | Two of four night packers not signed off. A supervised run of 200 bags gave six weak seals. | Very likely | Continue: train and sign off before any switch |
| H4: the chains will accept a staged launch | Even | Two of three buyers agree. The third wants every coffee at its next range review. | Likely | Continue |

Overall, the chance of a clean all-at-once switch fell from Even, where the base rate put it, to Unlikely. A two-coffee pilot stayed at Likely.

**Decision.** The feeling passed the gate, and two tests confirmed the risk to the full switch, so the full switch is **paused**.

The pilot is two coffees at two chains for six weeks. That puts about R0.3 million at stake, which is medium, but the confound found in Check raises the bar one row, to high. The pilot still clears it. The pilot-first base rate (75%) supports it. Two strong tests back it: the valve held, and the buyers will accept a staged launch. The quality lead's separate view is the independent check. So the pilot **goes ahead**, on two conditions that came out of the tests: a sealant rated for coastal humidity, and a signed-off night shift. The third chain moves at its following range review if the pilot is clean.

**+ Afterwards.** The pilot's targets: no seal failures in six weeks, no puffed bags, and complaints no higher than with foil. There is a 30-day review. The outcome gets scored against the probabilities above, the case joins the reference class, and two lines go into the changeover checklist: humidity-soak any new seal layer, and sign off every shift on new settings before the switch.

Note what happened to the gut feeling. It was right about the seal and the shift, wrong about the valve, and right overall to slow things down. Without the tests, Copperpot would either have ignored all of it or believed all of it.

## Running it

**When to use it:** whenever someone voices a gut feeling about a decision, or the decision crosses your thresholds (high value at risk, real reputational risk, or hard to reverse). Below those, don't bother.

**Who does what:** the decision owner runs it and signs it off. A facilitator keeps time and asks the questions; for high-stakes calls, this should be someone neutral. A colleague from the same field supplies past cases and checks the reference class. Finance updates the business case with the new probabilities. One person keeps the log.

| When | What |
|---|---|
| Gate session, 30–45 minutes | Identify 3 minutes, Test 3, Retrieve 10–15, Anchor 7, Check 3, plan the tests 7–12 |
| Within 48 hours | Run the tests and update the sheet |
| Decision huddle, 15–20 minutes | Apply the rules: pause, pilot or proceed |
| 30 days after a pilot | Review against the pilot's targets |
| Every quarter, 60 minutes | Calibration: score closed decisions, update base rates and checklists |

Calibration is where the method pays off over time. Score each closed call with a Brier score: the squared gap between the probability you gave and what happened, counting 1 if it happened and 0 if it didn't (Brier, 1950). Zero is perfect. Always saying "even" scores 0.25. Averaged over a quarter, it shows which people and teams are overconfident, which are too timid, and in which areas their feelings can be trusted. Tetlock and Gardner (2015) found that the best forecasters work exactly like this: they start from base rates, move in small steps, and keep score.

To get a team started, one ninety-minute session is enough: why the method exists, how it runs, and one practice decision. After that, the one-page sheet carries it. Keep everything to one page and keep to the time boxes. When sessions overrun or the paperwork grows, people quietly stop using it.

## What goes wrong

- **Number games.** People back-fill probabilities to justify the answer they wanted. Name the source of every starting probability, move one band at a time unless a written reason says otherwise, and have a second person check any number used to approve something.
- **A bad reference class.** A class picked for convenience misleads more than having no class. Apply the selection rules, and label weak classes as weak.
- **Tests that can't run in 48 hours.** Some risks, like long-term reliability, can't be checked quickly. Then you lean on similar cases and expert estimates, and accept more uncertainty.
- **Hierarchy.** Strong status dynamics shape what gets said in Retrieve and what gets tested in Evidence. The Check step helps, but a team that punishes bad news will still bend the signals.
- **Bloat.** Every extra form makes it likelier the method gets skipped.

## Where it doesn't fit

- **New fields with no track record.** Without real cues, expertise or feedback, the method only runs in hypothesis-only mode. It still helps, but progress depends on pilots and is slower.
- **Small, reversible decisions.** Just decide.
- **Structural problems.** It improves how a decision is made. It won't fix a shortage of people, bad incentives or a broken supplier contract.

## What I take from it

Organisations tend to treat gut feelings as either sacred or worthless. Both skip the useful question, which is what the feeling knows. Treated as a hypothesis, a gut feeling is cheap to test and often worth testing: the person who has it has usually seen something the spreadsheet hasn't.

The part I like most is the plus. Over time you learn whose feelings to trust, and about what. And every time a feeling proves right, it turns into a checklist line, so the knowledge stops living in one person's stomach.

The aim isn't to trust your gut, or to ignore it. It's to find out, quickly and cheaply, what your gut knows.

## References

Brier, G. W. (1950). Verification of forecasts expressed in terms of probability. *Monthly Weather Review, 78*(1), 1–3. https://doi.org/10.1175/1520-0493(1950)078%3C0001:VOFEIT%3E2.0.CO;2

Buehler, R., Griffin, D., & Peetz, J. (2010). The planning fallacy: Cognitive, motivational, and social origins. *Advances in Experimental Social Psychology, 43*, 1–62. https://doi.org/10.1016/S0065-2601(10)43001-4

Burke, L. A., & Miller, M. K. (1999). Taking the mystery out of intuitive decision making. *Academy of Management Executive, 13*(4), 91–99. https://doi.org/10.5465/ame.1999.2570557

Damasio, A. R. (1996). The somatic marker hypothesis and the possible functions of the prefrontal cortex. *Philosophical Transactions of the Royal Society of London. Series B: Biological Sciences, 351*(1346), 1413–1420. https://doi.org/10.1098/rstb.1996.0125

Flyvbjerg, B. (2008). Curbing optimism bias and strategic misrepresentation in planning: Reference class forecasting in practice. *European Planning Studies, 16*(1), 3–21. https://doi.org/10.1080/09654310701747936

Kahneman, D., & Klein, G. (2009). Conditions for intuitive expertise: A failure to disagree. *American Psychologist, 64*(6), 515–526. https://doi.org/10.1037/a0016755

Kahneman, D., & Lovallo, D. (1993). Timid choices and bold forecasts: A cognitive perspective on risk taking. *Management Science, 39*(1), 17–31. https://doi.org/10.1287/mnsc.39.1.17

Kent, S. (1964). Words of estimative probability. *Studies in Intelligence, 8*(4), 49–65. https://www.cia.gov/resources/csi/studies-in-intelligence/archives/vol-8-no-4/words-of-estimative-probability

Klein, G. (1998). *Sources of power: How people make decisions*. MIT Press.

Klein, G. A., Calderwood, R., & MacGregor, D. (1989). Critical decision method for eliciting knowledge. *IEEE Transactions on Systems, Man, and Cybernetics, 19*(3), 462–472. https://doi.org/10.1109/21.31053

Lynn, S. K., & Barrett, L. F. (2014). "Utilizing" signal detection theory. *Psychological Science, 25*(9), 1663–1673. https://doi.org/10.1177/0956797614541991

Tetlock, P. E., & Gardner, D. (2015). *Superforecasting: The art and science of prediction*. Crown.
