---
name: game-systems-research
description: Research and model game systems involving probability, balance, progression, economy, simulation, game theory, or numerical tuning. Use when a design claim should be expressed as assumptions, equations, simulation, or a measurable invariant.
---

# Game Systems, Math and Game-Theory Research

## Outcome

Turn a systems question into an explicit model, a set of assumptions and a repeatable test. “Balanced” is not an outcome until the desired player trade-off is stated.

## Begin with the decision

Name the choice players should face and the undesirable degenerate strategy to avoid. Examples: “Does the risky route offer a meaningful expected-value trade-off?” or “Can a dominant build eliminate tactical choice?”

## Modelling protocol

1. Define variables, units, ranges, update timing and sources of randomness.
2. Write assumptions and exclusions before calculating results.
3. Use exact analysis for simple cases; use deterministic simulation for interacting/long-run systems.
4. Inspect distributions, tails, breakpoints and exploit cases—not just averages.
5. Convert results into a player-facing hypothesis and a test scenario.

Keep tuning constants in data where possible. Do not build a general economy/ability/editor framework merely to answer the first modelled question.

## Game-theory lens

Use only when it clarifies player incentives: strategy set, information available, payoff/consequence, equilibrium or dominant strategy, and counterplay. Real players may value novelty, role-play and imperfect information, so treat formal equilibrium as one diagnostic, not the definition of fun.

## Evidence and validation

Prefer primary rules/data from the project, official technical references and reproducible calculations. Preserve formulas, seeds, input tables and simulation code/output with the dossier. Validate the model against playtests or telemetry once playable; a mathematically stable system can still be confusing or dull.

## Deliverable

Create a dossier with variables, assumptions, model/result, sensitivity or edge-case analysis, and a next task that proves the model in-game. State what would cause the model to be revised.

