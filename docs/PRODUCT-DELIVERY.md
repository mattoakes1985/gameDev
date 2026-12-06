# Product and delivery discipline

The harness is not a project-management suite. It supplies the smallest product and delivery records that let a human and an AI agent make a good next decision, prove it, and change course without reconstructing the project from chat history.

## Product ownership

A human is accountable for product intent, priorities and acceptance. The AI may research, propose, implement, measure and report, but it must not silently change the target player, commercial scope, safety/accessibility position, release promise or a recorded priority.

Start with `.ai-game/PRODUCT_BRIEF.md`. Capture what the player comes for and why the creator wants to make this game. Sometimes choosing a particular technique or learning a craft is part of the purpose. Record a production method as a constraint only when the creator requires it. Keep proposed methods open to revision.

Use what the creator has already told you. If an unresolved choice would change the first build, describe two playable versions in ordinary language and ask which they would want to try first. For a puzzle game, that might be “Would you learn more from watching someone discover the rule in one hand-built room, or from playing a fresh puzzle each time they restart?” The first answer favours testing how the rule is taught. The second favours testing whether generated puzzles stay interesting. Either answer gives the team a useful first milestone.

Write down the chosen moment, what can be provisional, and what the creator or a playtester could observe to judge it. Use that moment for the first **Now** entry on the roadmap. Select or adapt a genre scenario that can show it.

## Outcome roadmaps

Use `.ai-game/ROADMAP.md` as a small **Now / Next / Later** view:

* **Now** is one current milestone. It names the player or delivery outcome, its priority, evidence, dependencies and review trigger.
* **Next** records only outcomes that are likely to follow, plus the uncertainty that must be resolved first.
* **Later** is an opportunity list, not a commitment.

Roadmap entries describe outcomes rather than implementation activities. “A new player can complete the first loop without help” is useful; “implement onboarding manager” is an implementation candidate. When the outcome is clear, the active task chooses the smallest slice that can produce evidence.

## MoSCoW at milestone scope

Apply MoSCoW to the current milestone, rather than treating every individual task as urgent.

| Class | Meaning in this harness | Required discipline |
| --- | --- | --- |
| **Must** | The milestone cannot honestly meet its declared player, platform, safety or release outcome without it. | Give it a testable acceptance condition and evidence. If every item is Must, split the milestone. |
| **Should** | High value, but the milestone can still be accepted without it. | State the effect of deferring it. |
| **Could** | Desirable only after Must/Should proof fits the current budget. | Make it cheap to omit; never let it delay a Must. |
| **Won't this time** | Explicitly outside this milestone. | Record why and what would make it worth reconsidering. |

MoSCoW is a decision aid, not an excuse to label an unbounded wish list. Priority can change at a review, but the human records that decision in the roadmap or decisions log before the AI implements the changed scope.

## AI-adapted iterative delivery

Use the existing turn types as a short delivery cycle:

1. **Frame:** the human approves the product brief, current milestone and MoSCoW boundaries.
2. **Plan one slice:** select one `R0`, `R1`, `I1`, `V1` or `D1` task. Put the roadmap item in `STATE.md`, and state outcome, allowed scope, exclusions, proof, budget and stop condition.
3. **Execute and prove:** the AI performs only that bounded task, captures the cheapest sufficient evidence and records the result in `ITERATION_LOG.csv`.
4. **Review:** the human accepts, rejects or reprioritises based on player-facing and delivery evidence—not a progress percentage.
5. **Adapt:** after every milestone or five `I1` turns, run the delivery review template. Continue, reduce scope, investigate, change priority or stop the milestone explicitly.

This borrows Scrum's inspect-and-adapt discipline without claiming formal Scrum compliance. It deliberately avoids recurring status ceremonies, velocity targets and an endlessly groomed backlog: `STATE.md` is a live task contract, not a stand-up transcript.

## DevOps-style delivery for games

Treat a game increment as releasable only to the level it can be reproduced and observed. The core requires:

* version-controlled commands, constraints and truth scenarios;
* a repeatable local build, test and launch path from `config.yaml`;
* evidence artifacts linked to task and build/environment metadata;
* target/platform smoke evidence before making a release claim; and
* a bounded diagnosis/recovery path when a check fails.

Adapters own the technology-specific implementation: CI configuration, packaging, deployment, crash reporting, editor automation, device labs and storefront submission. The core defines the question and proof level, so it stays usable with a browser game, native engine or custom runtime.

For a small game, inspect simple signals rather than chasing industry benchmarks: completed proof-bearing tasks, broken-build frequency, rework causes, elapsed effort and recovery time. Use the first ten logged tasks to tune local budgets.

## Review levels

Use the lightest review that fits the current decision:

| Review | Decision it supports |
| --- | --- |
| First playable | Did the player experience what the brief prioritised? What did they do or say that supports that judgement? |
| Internal milestone | Did the Musts meet their stated evidence? |
| External playtest | Can representative players understand, operate and enjoy the intended loop? |
| Release candidate | Is the supported target build, accessible path, error/save behaviour and performance evidence acceptable for the stated release scope? |

## Sources and adaptation

This framework adapts, rather than copies, established ideas: the [Scrum Guide](https://scrumguides.org/scrum-guide.html)'s empirical inspection and adaptation, the Agile Business Consortium's [MoSCoW explanation](https://www.youtube.com/watch?v=aTWS_ANTCFs), [DORA research](https://dora.dev/research/) on measuring delivery outcomes, and the UK Government Digital Standard's emphasis on user needs and measurable outcomes. The harness intentionally replaces organisation-scale roles and ceremonies with explicit human approvals, bounded agent tasks and auditable evidence.
