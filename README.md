# AI Game Build Harness

A small, portable operating harness for building games with coding agents without paying for repeated discovery, vague rewrites, or unverified visual changes.

It is designed to travel between repositories. It is not a game engine, an agent framework, a task tracker, or a dependency. It is a few durable files that make each agent turn cheaper and easier to verify.

The harness has two layers:

* **Core:** genre-agnostic production discipline—task contracts, proof, project memory, cost controls, playtesting and performance evidence.
* **Modules:** small optional packs defining the genre’s player verbs, truth scenarios, acceptance rubrics and risks. Modules add no engine architecture by themselves.

Optional **technology adapters** live separately from both layers. They document how a particular
toolchain collects the core proof levels; they never make an engine, runtime dependency or editor
mandatory. See [Framework Architecture](docs/ARCHITECTURE.md) and [adapters](adapters/README.md).

## What it optimises

```text
verified player-visible improvement
──────────────────────────────────  → maximise this
credits + elapsed time + rework
```

An agent run is successful only if it produces one of:

1. A verified increment.
2. A durable recorded decision.
3. A bounded, reproducible diagnosis.

## Quick start

From a checked-out copy of this repository, initialise an existing game project:

```bash
# Core only
bash ./scripts/init-project.sh /absolute/path/to/your-game

# Core plus one optional genre module
bash ./scripts/init-project.sh /absolute/path/to/your-game --module flight-sim
```

The script adds `.ai-game/` and, only when absent, `AGENTS.md`. It never overwrites an existing file. Start with `.ai-game/PRODUCT_BRIEF.md`. Agree what the creator wants to experience in the first playable build and how they will judge it. Use that moment for the first roadmap entry, then complete `.ai-game/config.yaml` and the active task in `.ai-game/STATE.md`. Commit the completed records with the game project.

Before the first implementation task, run the technology-neutral setup check:

```bash
bash ./scripts/doctor.sh /absolute/path/to/your-game
```

For a manual setup, copy `templates/.ai-game/` into the project root and merge the useful parts of `templates/AGENTS.md` into the project’s existing agent instructions. To add a module manually, copy its `modules/<module-name>/README.md` to `.ai-game/modules/<module-name>/README.md`.

## Core and modules

Read [Core Framework](docs/CORE-FRAMEWORK.md) for the rules that apply to every game. Read [Genre Modules](docs/GENRE-MODULES.md) before creating or activating a module.

Use [Technology Selection](docs/TECHNOLOGY-SELECTION.md) to choose a stack through a bounded evidence spike instead of an engine popularity contest. Use [Art Production](docs/ART-PRODUCTION.md) to take an original visual family from a gameplay-reading need through provenance, validation and performance evidence.

Use [Product and Delivery Discipline](docs/PRODUCT-DELIVERY.md) to turn player intent into an outcome roadmap, milestone-level MoSCoW priorities, bounded AI delivery slices and evidence-led delivery reviews.

The included [flight-sim module](modules/flight-sim/README.md) is an example and an optional pack—not a hidden assumption of the harness.

## Research skill pack

The [research skills](skills/README.md) turn discovery into a reusable, evidence-bounded phase before implementation. They cover game type, player behaviour, systems/math, game AI, and art direction. Each produces a compact dossier linked to an implementation decision or experiment; none authorises copying protected content or launching a broad build.

## Daily use

1. Set one active task in `.ai-game/STATE.md`.
2. Choose the cheapest turn type that can reduce uncertainty.
3. Paste the matching prompt from `.ai-game/PROMPTS.md`.
4. Require the exact evidence defined on the task card.
5. Record the run in `.ai-game/ITERATION_LOG.csv`; then stop.

Do not issue “keep improving it” prompts. They have no cost boundary or definition of done.

## Turn types

| Type | Purpose | May edit code? |
| --- | --- | --- |
| `R0` | Read-only reconnaissance | No |
| `R1` | Tiny decision spike | Only disposable/explicitly allowed files |
| `I1` | One bounded implementation task | Yes, named scope only |
| `V1` | Verification / measurement | No, unless a failed check explicitly permits a tiny fix |
| `D1` | Root-cause diagnosis | No speculative fixes |

## Required project files

| File | Role |
| --- | --- |
| `.ai-game/config.yaml` | Product constraints, commands, truth scenarios and budgets. |
| `.ai-game/STATE.md` | Compact cross-session memory and one active task. |
| `.ai-game/DECISIONS.md` | Decisions that should not be rediscovered. |
| `.ai-game/PROMPTS.md` | Reusable bounded task prompts. |
| `.ai-game/PRODUCT_BRIEF.md` | Human-owned player promise, success signals, constraints and non-goals. |
| `.ai-game/ROADMAP.md` | Outcome roadmap and milestone-level MoSCoW boundaries. |
| `.ai-game/DELIVERY_REVIEW_TEMPLATE.md` | Evidence-led milestone or five-turn inspect-and-adapt review. |
| `.ai-game/ITERATION_LOG.csv` | Cost/evidence/rework data. |
| `.ai-game/evidence/` | Screenshots, recordings and measurement output referenced by the log. |
| `.ai-game/evidence/manifest.jsonl` | Structured metadata for each evidence item: scenario, build, environment and observation. |
| `AGENTS.md` | Persistent agent behaviour and repository instructions. |
| `.ai-game/research/` | Research log and decision-ready evidence dossiers. |

## The proof ladder

Use the cheapest sufficient proof. A successful build does not prove a successful visual or gameplay change.

```text
L0  static/type/asset validation
L1  build opens with no relevant console error
L2  deterministic input, simulation or automated check
L3  browser screenshot/recording at the real gameplay camera
L4  repeatable frame-time, draw-call, memory or load-time sample
L5  human playtest observation
```

## Cost controls

* An implementation turn must name outcome, scope, exclusions, evidence, budget and stop condition.
* After two failed fixes of the same symptom, the next turn is `D1` diagnosis—not a third blind rewrite.
* Visual work requires before/after evidence from the same camera, lighting and scene.
* Performance work requires a baseline and the same repeatable route/scene afterwards.
* New dependencies, frameworks, generic entity systems and broad refactors require a recorded decision.
* Every five implementation turns, review the log instead of starting another feature.
* The core remains technology-agnostic; place toolchain-specific process guidance in an opt-in adapter, never a core file or genre module.

## Evidence basis

This is an evidence-informed workflow, not a guarantee. Small batches, explicit verification, persistent context and phase hand-offs align with modern delivery and coding-agent practice. The exact budgets and stop-loss thresholds are intentionally adjustable local heuristics. Start with them, measure the first ten tasks, then tune or remove what does not reduce rework.

## Publishing

This folder is intentionally self-contained and has no runtime dependencies. Before publishing it as its own GitHub repository, choose and add a licence appropriate to how you want others to reuse it; no licence has been assumed on your behalf.

