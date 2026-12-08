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
- Smoke test `xp_stream` Fabric client on 26.4-pre-1: PASS, reported by jedtech. Covers load, burst pickup, XP totals, and Mending. Run with `just xp-stream-fabric-client`.
- Runtime acceptance of 26.4-pre-1 by the `>=26.4-alpha.10 <26.5-` range: confirmed by the `xp_stream` client load.
- Smoke test `saturation_regen` Fabric client on 26.4-pre-1: PASS, reported by jedtech. Test: eat when hungry and confirm healing still occurs. Run with `just saturation-regen-fabric-client`. Only this eat-when-hungry healing check was reported; the threshold and gamerule checks were not reported as run.

## Unverified or deferred
- NeoForge, both mods: deferred, not built, not run.
- CurseForge Fabric type and slug: public pages inconclusive. Simple Voice Chat's 26.4-pre-1 Fabric file lists `26.4-snapshot`, consistent with the current slug. Fabric API's 26.4-pre-1 file lists `26.1-snapshot`. jedtech to confirm on the dashboard before publish. Not a gate for the smoke tests.

## Next phase
- Local smoke tests complete for both Fabric mods. Next: CurseForge Fabric catalog check, then an explicit publish approval from jedtech. Publish is not started.

## Approval
- Not applicable yet.
