---
name: ai-game-build-harness
description: Run a cost-controlled, evidence-driven workflow for building or changing any genre of game with coding agents. Use for game-development implementation, visual iteration, performance work, playtesting, or agent hand-offs when the repository contains .ai-game/.
---

# AI Game Build Harness

Use this workflow to maximise verified player-visible improvement per unit of agent cost. Treat `.ai-game/` as project memory; do not replace it with a long conversational summary. Treat any `.ai-game/modules/*/README.md` file as additive genre-specific guidance, not a reason to ignore the core rules.

## First action

Read, in this order:

1. `.ai-game/STATE.md`
2. `.ai-game/config.yaml`
3. `.ai-game/DECISIONS.md`
4. Any active `.ai-game/modules/*/README.md`
5. The active task’s named source paths only

If any of the first three files is absent, perform `R0` reconnaissance and propose the smallest setup task. Do not invent architecture or product requirements.

## Research routing

When the active uncertainty concerns genre, player behaviour, systems balance, game AI, or art direction, use the matching folder in `skills/` before implementation. Require a compact dossier in `.ai-game/research/` that identifies the decision, source quality, evidence, inference and next experiment. Research must narrow an implementation decision; it must not become a general reading exercise.

## Turn contract

Before editing, report:

* Task ID and turn type (`R0`, `R1`, `I1`, `V1`, or `D1`).
* One player-visible outcome or one decision/diagnosis outcome.
* Allowed files/systems and explicit exclusions.
* Required evidence level and exact command, route or input sequence.
* Budget and stop condition.

If one is missing, request it or use a read-only turn. Do not silently broaden the task.

## Implementation rules

* Implement only the active task.
* Prefer direct, concrete code and existing project conventions over generic frameworks or speculative abstractions.
* Keep simulation truth separate from render/UI/debug presentation.
* Do not add a dependency, new framework, major asset set, system rewrite or generic architecture without an accepted decision record.
* Never claim a visual, gameplay or performance result without the appropriate observed evidence.
* Do not begin the next task after finishing the current one.

## Verification and recovery

Use the proof ladder configured for the task. Store screenshots, recordings or measurements in `.ai-game/evidence/` and reference their path in the iteration log. Use the active module’s truth scenarios and rubrics when they exist; otherwise keep validation genre-agnostic.

If the same acceptance check fails after two bounded fixes, stop implementation. Create a `D1` diagnosis result containing reproduction, observations, likely root cause, confidence, and at most two next experiments. Do not guess a third fix.

## Handoff

Before ending a code-changing turn:

1. Update `STATE.md` with only verified facts and the next candidate task.
2. Add one line to `ITERATION_LOG.csv`.
3. Record a decision only if it prevents future rediscovery.
4. Report changed files, evidence, limitations and the stop point.

