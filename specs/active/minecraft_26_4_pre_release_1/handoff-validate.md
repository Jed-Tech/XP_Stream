# Handoff: validate - minecraft_26_4_pre_release_1

## Release
- Release folder: specs/active/minecraft_26_4_pre_release_1/
- Scope: xp_stream and saturation_regen, Fabric only
- Path: full upgrade

## Inputs read
- `handoff-apply.md`
- `Docs/release-and-upgrades-flow/checklists/03-validate.md`, `03-validate.md`

## Versions and pins
| Loader | Minecraft pin | Loader or runtime pin | Declared range | Mod | mod_version |
| --- | --- | --- | --- | --- | --- |
| fabric | 26.4-pre-1 | Loader 0.20.1, API 0.167.1+26.4 | >=26.4-alpha.10 <26.5- | xp_stream | 1.1.10 |
| fabric | 26.4-pre-1 | Loader 0.20.1, API 0.167.1+26.4 | >=26.4-alpha.10 <26.5- | saturation_regen | 1.0.5 |

Minecraft target for the tag: 26.4-pre-1

## Variants built
- `mods/xp_stream/fabric/build/libs/xp_stream-fabric-26.4-pre-1-1.1.10.jar`
- `mods/saturation_regen/fabric/build/libs/saturation_regen-fabric-26.4-pre-1-1.0.5.jar`

## Results
- Build: pass for both (Gradle `:fabric:build`).
- JAR metadata: pass for both (version, range).
- Smoke test `xp_stream` Fabric client (burst pickup, XP totals, Mending): PENDING Jeff
- Smoke test `saturation_regen` Fabric client (healing below full hunger, above threshold, gamerule respected): PENDING Jeff. Start only after the `xp_stream` result is recorded.
- Runtime acceptance of 26.4-pre-1 by the range: PENDING, confirmed by the client launch.

## Unverified or deferred
- NeoForge, both mods: deferred, not built, not run.
- Metadata-only: `>=26.4-alpha.10 <26.5-` acceptance of 26.4-pre-1 is metadata only until the client runs.

## Next phase
- Publish is not started. Smoke-test results are required first, then CurseForge catalog check, then an explicit publish approval.

## Approval
- Not applicable yet.
