# Art production process

Art production begins with a gameplay-reading problem and ends with evidence in the running game. It is not a prompt queue, a collection of mood-board images or an engine-import recipe. Engine- and tool-specific import steps belong in optional technology adapters.

## The process

1. **Define the visual job.** State what the player must recognise, navigate, prioritise or feel at a named camera distance, resolution, lighting condition and motion state.
2. **Set the technical envelope.** Record target platforms, world scale, asset type, runtime format, texture/geometry/material/draw-call budget, animation needs, collision role and LOD expectation. A budget may start as a measurement target rather than an invented limit.
3. **Describe an original visual system.** Use observable shape language, silhouette, value, palette roles, material response, lighting, edge treatment and detail density. Do not substitute a living artist's or a reference game's name for this description.
4. **Create one representative target.** Produce a small hero asset, material, UI state or lighting/greybox pass in the real scenario before commissioning a family of assets.
5. **Approve and batch.** Once the target reads in context, produce related assets as a family; preserve the approved constraints rather than restarting the direction for each asset.
6. **Normalise and import.** Check names, dimensions, pivots, alpha, colour space, topology, UVs, materials, collision and LODs. The selected technology adapter owns exact importer settings.
7. **Validate and record.** Inspect assets at gameplay scale, in motion and in the representative performance scenario. Record provenance, technical checks and the resulting evidence.

## Required records

Use [`ART_PRODUCTION_BRIEF_TEMPLATE.md`](../templates/.ai-game/research/ART_PRODUCTION_BRIEF_TEMPLATE.md) for each new visual family. When a project begins retaining production assets, initialise the optional [`ASSET_MANIFEST.csv`](../templates/.ai-game/assets/ASSET_MANIFEST.csv). Every shipped asset must have a source/creation record and rights status; generated media still requires both.

## Acceptance gates

| Gate | Evidence |
| --- | --- |
| Gameplay read | Matched gameplay-camera capture or recording shows the required silhouette, state and priority. |
| Technical fit | Asset-specific checks verify dimensions, pivot/anchor, transparency, colour space, topology/UVs/materials, collision and LODs as applicable. |
| Cost | The representative scenario records the relevant frame-time, memory, draw-call, transfer-size or authoring-cost observation. |
| Cohesion | A small contact sheet or in-game review shows that the family shares the approved visual system. |
| Rights/provenance | The manifest records origin, licence/generation note, modifications and restrictions. |

For a player-visible review, copy `VISUAL_REVIEW_TEMPLATE.md` from `.ai-game/evidence/` and link the review and its captures in the iteration log.

## Technology boundary

The process is intentionally independent of any DCC, renderer or engine. An adapter may add exact import, compression, build or capture commands after the project has selected its technology. It must not replace the visual job, original-direction constraints or in-context validation above.

## Source notes

This process synthesises the portable asset workflow in [Create Game Assets](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/blob/main/skills/disciplines/create-game-assets/SKILL.md) with official engine guidance that treats LOD as a runtime performance trade-off rather than a cosmetic export step—for example Unity's [LOD documentation](https://docs.unity3d.com/Manual/LevelOfDetail.html) and Unreal's [static-mesh LOD documentation](https://dev.epicgames.com/documentation/en-us/unreal-engine/static-mesh-automatic-lod-generation-in-unreal-engine).
