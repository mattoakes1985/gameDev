# AI Game Build Harness Instructions

This repository uses the checked-in `.ai-game/` harness. Read `.ai-game/STATE.md`, `.ai-game/config.yaml`, and `.ai-game/DECISIONS.md` before changing code.

When choosing the first milestone, read `.ai-game/PRODUCT_BRIEF.md`. If the creator's priorities are clear, use them. If two plausible answers would change what gets built first, describe the playable difference and ask which matters more. Use the chosen moment and its success signal for the first `.ai-game/ROADMAP.md` entry. Genre scenarios can be adapted to fit it.

Work only on the active task. Before edits, state task ID, turn type, outcome, scope, exclusions, required proof and stop condition. Use the smallest implementation that can satisfy the stated acceptance criteria.

Do not add dependencies, frameworks, broad refactors, generated asset sets, generic entity systems, or new feature work unless the active task explicitly authorises it or there is an accepted decision record.

Run the required checks and report observed evidence. A compile/build result alone does not prove visual, gameplay or performance success. Save required visual/performance proof to `.ai-game/evidence/`.

After two failed bounded fixes of the same issue, stop and use diagnosis rather than making a third blind change. At task end, update `.ai-game/STATE.md` and `.ai-game/ITERATION_LOG.csv`, then stop.

