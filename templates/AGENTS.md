# AI Game Build Harness Instructions

This repository uses the checked-in `.ai-game/` harness. Read `.ai-game/STATE.md`, `.ai-game/config.yaml`, and `.ai-game/DECISIONS.md` before changing code.

Work only on the active task. Before edits, state task ID, turn type, outcome, scope, exclusions, required proof and stop condition. Use the smallest change that can actually meet the quality bar, which may mean replacing a subsystem.

Dependencies, licensed assets and subsystem replacements are allowed when a decision record states why and records licence and provenance. Do not add unrelated features.

Run the required checks and report observed evidence. A compile/build result alone does not prove visual, gameplay or performance success. Save required visual/performance proof to `.ai-game/evidence/`.

After two failed bounded fixes of the same issue, stop and use diagnosis rather than making a third blind change. At task end, update `.ai-game/STATE.md` and `.ai-game/ITERATION_LOG.csv`, then stop.

## Foundations before polish

* **Ambition check.** Before implementation, state the quality bar as observable comparisons with a reference, and for each foundation (simulation, assets, world, interface, engine) say why its current method can reach that bar. If it cannot, replace it or lower the bar with the user. Do not refine it.
* **Stalled bar rule.** After two passes that leave the same quality bar unmet, even if each passed its own checks, the next turn is `K1` (keep, replace or descope). A third pass with the same method is not allowed.
* **Sufficient change.** Choose the smallest change that can meet the bar. This may be replacing a subsystem. Do not choose a smaller change that cannot meet it.
* **Tests are not all requirements.** Label each threshold as sourced, user-agreed or characterisation. Characterisation thresholds only record current behaviour and may be replaced with the foundation they describe. Never reject a sourced correction only because they fail.
* **Reuse before building.** Look for licensed assets, data and libraries first. Record licence and provenance. Require original work only when the user asks for it.
* **The user judges quality.** Builds and agent screenshots prove that something runs, not that it is good. Show a side-by-side with the reference and record the user's verdict.
