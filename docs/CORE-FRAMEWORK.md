# Core Framework — All Game Genres

The core harness owns the production loop, not the game’s genre. It should remain stable whether the project is a platformer, tactics game, narrative game, puzzle, shooter, survival game, management simulation, racing game, or flight sim.

## Universal loop

```text
Desired player experience → testable hypothesis → smallest prototype/change
→ evidence/playtest → decision → next bounded task
```

The genre changes *what* must be tested. It does not remove the need to state a player outcome, preserve project memory, use a repeatable scenario, verify the result, and stop after a bounded task.

## Core owns these concerns

| Concern | Core question |
| --- | --- |
| Product intent | What should a player be able to feel, understand or accomplish? |
| Primary loop | What repeatable action → feedback → choice → consequence loop is being tested? |
| Task economics | What is the smallest run that can reduce the important uncertainty? |
| State ownership | What is authoritative game state, and what merely displays it? |
| Evidence | What observation would prove or disprove this task’s claim? |
| Content boundary | What belongs in data/content versus one-off code? |
| Performance | What repeatable scenario represents realistic worst-case cost? |
| Accessibility | Can players perceive feedback, operate controls and adjust difficulty/support? |
| Handoff | What facts must a new agent know without rereading the entire repository? |

## Minimum durable artifacts

Keep these intentionally small:

* `config.yaml`: platform, constraints, commands, proof methods, performance budgets and truth scenarios.
* `STATE.md`: one active task, latest proof, invariants and next candidates.
* `DECISIONS.md`: choices with a measurable revisit trigger.
* `ITERATION_LOG.csv`: cost, outcome, evidence and rework cause.
* `evidence/`: only the files cited in the log.

The harness does not own a giant game-design document. A project may have one, but agents should read only the relevant section for the active task.

## Game-agnostic phase gates

1. **Intent gate:** a one-sentence player promise, target platform and a first testable loop exist.
2. **Core-interaction gate:** the primary verb/decision is playable with temporary assets.
3. **Legibility gate:** a new player can understand the immediate objective, feedback and consequence.
4. **Representative-scenario gate:** one end-to-end scenario exercises the core loop, art/UX direction and performance path.
5. **Content-system gate:** content can be added/tuned without duplicating game-rule code.
6. **Production gate:** quality, accessibility, save/error behaviour and performance are measured rather than assumed.

A genre module may refine a gate; it must not silently skip one.

## Prototypes have a question

Every prototype must name one question and one kill/keep criterion. Examples:

| Question | Cheap proof |
| --- | --- |
| Does jumping feel controllable? | Timed obstacle sequence plus human playtest. |
| Can players read a tactical board state? | Repeatable mid-game screenshot plus novice explanation test. |
| Does an economy avoid runaway failure? | Deterministic multi-turn simulation with tracked resource curves. |
| Is a stealth space understandable? | Recorded route showing detection causes and player recovery options. |
| Does a narrative choice feel consequential? | Two branch playthroughs and player recall/interview. |

Do not build production architecture around a prototype that has not answered its question.

## Truth scenarios

A truth scenario is the smallest repeatable situation that represents a quality claim. It can be a level route, an encounter, a puzzle, a turn, a match, a save/load cycle, a cutscene, or a simulation time span.

Every scenario records: launch method, deterministic inputs/seeds where possible, camera/UI conditions, expected observation, evidence level, and relevant budget. This makes regression checks cheap and lets agents compare a change with reality rather than a description.

## Core stop-loss rules

* Use reconnaissance when the uncertainty is factual; do not pay for code to answer a question the repository can answer.
* Use a spike when the uncertainty is a technical/design choice; make it disposable.
* Use implementation only when success and proof are defined.
* After two failed changes against one acceptance check, switch to diagnosis.
* Record a decision when reopening it would cost more than reading a page.
* Remove experiments and unused abstractions once their evidence has been retained.

### Foundations before polish

* **Ambition check.** Before implementation, state the quality bar as observable comparisons with a reference, and for each foundation (simulation, assets, world, interface, engine) say why its current method can reach that bar. If it cannot, replace it or lower the bar with the user. Do not refine it.
* **Stalled bar rule.** After two passes that leave the same quality bar unmet, even if each passed its own checks, the next turn is `K1` (keep, replace or descope). A third pass with the same method is not allowed.
* **Sufficient change.** Choose the smallest change that can meet the bar. This may be replacing a subsystem. Do not choose a smaller change that cannot meet it.
* **Tests are not all requirements.** Label each threshold as sourced, user-agreed or characterisation. Characterisation thresholds only record current behaviour and may be replaced with the foundation they describe. Never reject a sourced correction only because they fail.
* **Reuse before building.** Look for licensed assets, data and libraries first. Record licence and provenance. Require original work only when the user asks for it.
* **The user judges quality.** Builds and agent screenshots prove that something runs, not that it is good. Show a side-by-side with the reference and record the user's verdict.


## Why modules exist

Fast action games need input response and encounter readability proof. Strategy games need information, AI and equilibrium proof. Narrative games need pacing, branch and comprehension proof. A generic workflow should not pretend one benchmark proves all of these. Modules add those tests without infecting every project with genre-specific architecture.

## Technology neutrality

Core files and genre modules define production questions and evidence, not a toolchain. They must
not require an engine, language, renderer, editor, CI provider or runtime dependency. When a
project needs a repeatable engine-specific build, editor inspection or capture process, use an
opt-in technology adapter that translates existing proof levels into that toolchain's commands.
See [Framework Architecture](ARCHITECTURE.md).

