# Framework architecture

The harness is deliberately technology-agnostic. It standardises how a project is planned,
proved and handed off; it does not standardise the game engine, language, renderer, editor or
CI service.

## Layers

| Layer | Owns | Must not own |
| --- | --- | --- |
| Core | Task contracts, proof levels, evidence, project memory, budgets, research boundaries and stop conditions. | Engine APIs, build commands, runtime dependencies or genre mechanics. |
| Genre modules | Player promise, genre verbs, truth scenarios, acceptance rubrics and genre-specific risks. | Mandatory technology choices or generic engine architecture. |
| Technology adapters | Optional translations from core proof requirements to a particular toolchain's commands, editor checks and capture workflow. | New player requirements, a change to core proof levels or implicit installation. |

The core and any genre module must remain usable when no technology adapter is installed.

## Technology adapters

Place an adapter under `adapters/<adapter-id>/`. It is opt-in and must be selected explicitly by
the project or task; project fingerprints may suggest an adapter but must never make it mandatory.

Each adapter must contain a `README.md` with:

1. Supported engine/tool version and the evidence it can help collect.
2. Required external tools and permissions.
3. Command mappings for L0–L4 proof only; it must not change what those levels mean.
4. Capture/measurement procedure, including the context metadata to record.
5. Known limitations and a clean fallback when the tool is unavailable.

Adapters must not add runtime dependencies, rewrite a project's architecture, or run a command
that is outside the active task contract. Keep commands in project configuration; an adapter
documents how to use them rather than hard-coding a universal build system.

## Contribution check

Before adding a file, ask:

1. Does it describe a universal production concern? Put it in core.
2. Does it define a player-facing test for one game family? Put it in a genre module.
3. Does it translate existing proof into one technology's workflow? Put it in an adapter.
4. Does it need a particular dependency, engine or editor to be useful? It cannot be core.

If the answer is unclear, add a small research or decision task first rather than embedding a
technology assumption in the harness.
