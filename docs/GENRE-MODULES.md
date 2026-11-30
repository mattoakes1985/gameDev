# Genre Modules

## Purpose

A genre module is a short, optional addition to the core harness. It specifies the things that should be proven for one kind of game without prescribing an engine, programming language, entity model, UI framework or asset pipeline.

Install one primary module while proving a new game’s core loop. Add a secondary module only when a real feature makes it necessary—for example, a tactics game with online multiplayer—not because future scope sounds impressive.

## A module may own

* Player fantasy and the primary verbs/decisions.
* Genre-specific truth scenarios.
* Acceptance rubrics and player-observation questions.
* Relevant state invariants and common risk controls.
* Genre-specific phase refinements and performance measurements.
* A compact reference-reading list, clearly marked as research, practitioner guidance or local judgement.

## A module must not own

* A mandatory engine or rendering stack.
* A generic architecture, ECS, event bus, save framework or editor.
* A demand to copy a reference game’s content, art, assets, names or code.
* Unbounded feature lists masquerading as genre requirements.

## Module contract

Use this structure for every module:

```md
# Module: <genre or game type>

## Player promise
## Primary verbs and decisions
## Truth scenarios
## Evidence rubric
## State invariants
## Performance/technical risks
## Suggested phase gates
## Explicit non-requirements
## Reference notes and source quality
```

Each truth scenario needs a repeatable start, the precise player question, expected observation, evidence level and stop condition. Modules guide testing; they do not turn an AI loose to build every genre convention.

## Common module families

| Family | What the module should make testable | Typical truth scenario |
| --- | --- | --- |
| Real-time action / platformer | Input response, movement precision, camera, encounter readability, failure/retry cadence. | A 30–90 second obstacle/combat route. |
| Shooter / vehicle action | Target acquisition, aiming, damage feedback, movement/shooting trade-off, encounter performance. | One arena or route with a known enemy mix. |
| Strategy / tactics | Information legibility, decision quality, AI turn time, rules consistency, economy/balance curves. | A seeded mid-game turn or short deterministic match. |
| Simulation / management | System feedback, stability, time-scale behaviour, save/load, recovery from failure, UI density. | A seeded multi-day/month simulation run. |
| Puzzle | Rule teaching, solvability, ambiguity, undo/restart, difficulty progression. | A small puzzle sequence from first exposure to solution. |
| Narrative / exploration | Navigation, pacing, dialogue/choice comprehension, branch continuity, save/checkpoint behaviour. | One authored session containing discovery, choice and consequence. |
| Multiplayer / social | Latency/fairness, synchronization, abuse/failure handling, onboarding and social feedback. | A controlled multi-client match/session under defined network conditions. |
| Flight simulation | Handling, instrumentation, navigation, mission consequence and visual/performance readability. | A complete sortie or bounded training route. |

These are testing emphases, not feature checklists. A puzzle game may have real-time action; an RPG may need both narrative and tactical modules. Start with the loop that determines whether the game is worth building.

## Research standard for a module

Before adding a module, gather a small evidence packet:

1. Two or three reference games, analysed for player decisions rather than copied features.
2. At least one primary or practitioner source—postmortem, talk, developer blog, manual or technical documentation.
3. One explicit statement of what is inference/local judgement.
4. A list of legal/creative boundaries: no copied assets, text, branding, geometry or protected identifiers.

Broad game-development practice repeatedly treats prototypes and playtests as the way to assess the player experience that source code alone cannot settle. Practitioner accounts likewise show that a vertical slice is useful when it proves a representative workflow/quality target, not when it becomes a bloated fake final game.[^playtest][^vertical]

[^playtest]: [Game Developer — Design 101: Playtesting](https://www.gamedeveloper.com/design/design-101-playtesting), accessed 30 Nov 2026.
[^vertical]: [Greg Donovan / Volition — The Vertical Slice Challenge (GDC)](https://www.youtube.com/watch?v=1h4M7zDPg1Y), accessed 30 Nov 2026.

