> Archived release record using an older format. Do not reuse this workflow.

# Handoff: assess - minecraft_26_4_pre_release_1

## Release
- Release folder: specs/active/minecraft_26_4_pre_release_1/
- Scope: xp_stream and saturation_regen, Fabric and NeoForge (NeoForge deferred)
- Path: full upgrade

## Inputs read
- none (assess)
- `Docs/release-and-upgrades-flow/checklists/01-assess.md`, `01-assess-upgrade.md`, `reference/minecraft-compatibility.md`
- Mojang 26.4-pre-1 notes (73 bug fixes, none on XP, Mending, hunger, saturation, exhaustion, or natural regeneration)

## Versions and pins
| Loader | Minecraft pin | Loader or runtime pin | Declared range | Mod | mod_version |
| --- | --- | --- | --- | --- | --- |
| fabric | 26.4-pre-1 (was 26.4-snapshot-10) | Loader 0.20.1, API 0.167.1+26.4 (was 0.166.3+26.4) | >=26.4-alpha.10 <26.5- | xp_stream | 1.1.10 (was 1.1.9) |
| fabric | 26.4-pre-1 | same | >=26.4-alpha.10 <26.5- | saturation_regen | 1.0.5 (was 1.0.4) |
| neoforge | unchanged 26.3 | unchanged 26.3.0.16-beta | unchanged | xp_stream | unchanged in publish (1.1.9); shared property now reads 1.1.10 |
| neoforge | unchanged 26.3 | unchanged 26.3.0.16-beta | unchanged | saturation_regen | unchanged in publish (1.0.4); shared property now reads 1.0.5 |

Minecraft target for the tag: 26.4-pre-1 (Fabric only, so single target)

## Results
- Mojang notes reviewed: no listed fix touches the XP or food paths. Mixins still need smoke-testing.
- NeoForge runtime check: no `net.neoforged:neoforge` build for 26.4 pre-release 1 on the NeoForged Maven. Only `neoform-26.4-pre-1-1` exists. Deferred.
- Fabric Loader 0.20.1 and Fabric API 0.167.1+26.4 selected as the 26.4-pre-1 pair.

## Unverified or deferred
- NeoForge: deferred. No runtime exists for 26.4-pre-1.

## Next phase
- Apply: `Docs/release-and-upgrades-flow/checklists/02-apply.md`

## Approval
- Gate A approved by jedtech (Fabric-only version bumps, NeoForge deferred). Recorded in the spec's Decisions.
