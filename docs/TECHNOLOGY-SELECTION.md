# Technology selection

Choose technology to reduce the largest delivery risk in a specific game, not because an engine
won a generic comparison. This process produces a recorded, reversible decision before a project
accumulates content or architecture that makes changing course expensive.

## Start with a decision packet

Before naming a technology, record:

1. **Player experience:** the primary loop, camera, interaction density and the smallest representative scenario.
2. **Release constraints:** required platforms, browser/native delivery, offline/network needs, storefront or console requirements, accessibility and localisation obligations.
3. **Content shape:** 2D/3D mix, visual target, expected world size, authored versus generated content, animation and audio needs.
4. **Team and operations:** existing skills, collaborators, source-control/CI constraints, commercial terms and support horizon.
5. **Hard risks:** the one or two assumptions most likely to invalidate the project—target-device performance, input latency, build size, import workflow, multiplayer, save reliability, or an engine feature.

Do not select an engine until a project can state at least one hard risk and a way to test it.

## Candidate families

This table offers starting candidates, not defaults or rankings. Confirm each candidate's current licence, platform support and version-specific limits from its official documentation before a commitment.

| Project shape | Candidate family to investigate | First risk to prove in an R1 spike |
| --- | --- | --- |
| Browser-first 2D, UI-heavy or short-session game | Web 2D framework or rendering library (for example Phaser or PixiJS) | A real target-browser build with the intended input, audio and an asset batch at gameplay scale. |
| Browser-first 3D or simulation | Web 3D renderer/engine (for example Babylon.js or three.js) | Target-device frame time, load size and fallback behaviour in the representative camera route. |
| Small-team 2D/3D game with broad desktop/mobile/web evaluation | General-purpose engine (for example Godot) | Export and run the representative scenario on the two earliest shipping targets. |
| Content-heavy multi-platform 3D with existing C# and editor workflow experience | General-purpose commercial engine (for example Unity) | Repeatable target-platform build, import of one real asset family and a profiling capture. |
| High-end, rendering-intensive desktop/console 3D with substantial content tooling needs | High-end engine (for example Unreal Engine) | Editor/build hardware viability plus a representative scene's frame time and content iteration cost. |
| Systems-focused game with a Rust-capable team and willingness to own more integration | ECS/framework approach (for example Bevy) | Build, asset import, target-platform packaging and one complete core loop without creating bespoke infrastructure. |
| Lightweight 2D/native-first game where small runtime delivery is a dominant constraint | Focused cross-platform 2D engine (for example Defold) | Package size, device launch, input and asset workflow on the first shipping platform. |

The candidate examples are deliberately non-exclusive. A project can investigate two candidates; it should not migrate production content into either before the spike answers its named risk.

## R1 technology spike

Treat an engine evaluation as a disposable decision spike:

1. Use one original greybox interaction and one small, representative asset—not a tutorial clone.
2. Build or launch it on the intended target, with the project version pinned.
3. Capture the scenario at the real camera/input condition and measure the named risk.
4. Record setup cost, build/run friction, missing capability and source/asset pipeline observations.
5. Keep only the decision record and evidence; delete or isolate the spike unless it is explicitly promoted to the chosen project.

The spike succeeds when it rules in or out a candidate. A polished demo that does not test the actual risk is not evidence.

## Decision rule

Use [`TECHNOLOGY_DECISION_TEMPLATE.md`](../templates/.ai-game/research/TECHNOLOGY_DECISION_TEMPLATE.md) to select one technology for the current phase. A decision should name the selected technology and pinned version, evidence that addressed the hard risk, alternatives rejected for this phase, which proof level needs an adapter, and a measurable revisit trigger.

Only after this record is accepted should an adapter be added under `adapters/<technology>/`. The adapter documents commands and capture procedure; it does not justify the technology choice.

## Source notes

Official documents change with engine releases, so use them to validate a project-specific spike, not as a permanent ranking. Examples consulted for this process: Godot's [exporting documentation](https://docs.godotengine.org/en/stable/tutorials/export/exporting_projects.html), Unity's [build-target documentation](https://docs.unity3d.com/6000.0/Documentation/ScriptReference/BuildTarget.html), Epic's [current Unreal hardware requirements](https://dev.epicgames.com/documentation/en-us/unreal-engine/hardware-and-software-specifications-for-unreal-engine), and Phaser's [renderer documentation](https://docs.phaser.io/api-documentation/function/core).
