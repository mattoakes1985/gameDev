---
name: game-ai-research
description: Research or design player-facing game AI for NPCs, enemies, companions, navigation, encounters, directors, or simulations. Use when behaviour must be legible, performant, testable, and enjoyable; not for generic machine-learning integration.
---

# Game AI Research

## Outcome

Define one player-facing behaviour problem, select the least complex technique that solves it, and create an observable test. The measure of success is believable, readable challenge and reliable performance—not resemblance to human intelligence.

## Define the behaviour contract

State:

* Role and player-facing promise: pressure, support, patrol, teach, coordinate, populate or direct.
* Inputs/perception the agent may legitimately use.
* Decisions/actions available and their cooldown/resource limits.
* What the player should be able to predict, learn and counter.
* Failure policy: recovery, fallback and debug visibility.
* Update budget and number of concurrently active agents.

## Technique selection

Start simple. State machines fit clear modes; behaviour trees fit composable authored behaviours; utility scoring fits competing actions; planners fit explicit goal/action trade-offs; navigation queries fit spatial movement. A scripted sequence may be correct for a one-off teaching moment. Choose a technique because the decision shape demands it, not because it sounds advanced.

## Test scenario

Create a deterministic encounter/route with a seed, starting positions, stimuli and expected decision trace. Capture debug data: perceived targets, current goal, selected action, path state, cooldowns and reason for fallback. Test both player experience and worst-case update cost.

## Research sources

Prefer GDC/AI Summit talks, postmortems, engine navigation/behaviour documentation, peer-reviewed AI/game-AI work and implemented project evidence. Separate claims about technical correctness from claims about player enjoyment; the latter requires playtesting.

## Deliverable

Produce a dossier and a bounded task. Do not add a generic AI framework or machine-learning stack unless the current concrete behaviour cannot be delivered/tested without it and the decision record explicitly approves it.

