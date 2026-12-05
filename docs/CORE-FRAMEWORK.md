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
* `PRODUCT_BRIEF.md`: human-owned player promise, success signals, constraints and non-goals.
* `ROADMAP.md`: a small Now / Next / Later outcome view, with milestone-level MoSCoW boundaries.
* `ITERATION_LOG.csv`: cost, outcome, evidence and rework cause.
* `evidence/`: only the files cited in the log.

The harness does not own a giant game-design document, an unbounded backlog or ceremonial reporting. A project may have deeper design material, but agents should read only the relevant section for the active task. See [Product and Delivery Discipline](PRODUCT-DELIVERY.md) for the human-owned roadmap and evidence-led review loop.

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

## Why modules exist

Fast action games need input response and encounter readability proof. Strategy games need information, AI and equilibrium proof. Narrative games need pacing, branch and comprehension proof. A generic workflow should not pretend one benchmark proves all of these. Modules add those tests without infecting every project with genre-specific architecture.

## Technology neutrality

Core files and genre modules define production questions and evidence, not a toolchain. They must
not require an engine, language, renderer, editor, CI provider or runtime dependency. When a
project needs a repeatable engine-specific build, editor inspection or capture process, use an
opt-in technology adapter that translates existing proof levels into that toolchain's commands.
See [Framework Architecture](ARCHITECTURE.md).

