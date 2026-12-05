# Evidence

Store only proof referenced by `ITERATION_LOG.csv`: screenshots, short recordings, command output or compact performance samples. Name files with the task ID and date, for example `P2.3-2026-11-29-chase-camera.png`.

Do not use this folder as an unbounded dump of builds, caches or source assets.

Record one JSON object per evidence item in `manifest.jsonl`. The manifest keeps task, scenario,
build and environment metadata beside the human-readable evidence. Replace its example line before
the first verification run.

For a player-visible visual change, copy `VISUAL_REVIEW_TEMPLATE.md` to a dated review file in this
folder, complete it against matched before/after captures, and reference both the review and the
captures in the iteration log.

