# Research — Minecraft 26.4.1 assess (2026-12-19)

Assess snapshot for Gate 1. Sources checked independently per loader. Do not treat NeoForm alone as a NeoForge runtime.

## Baseline (shipped `minecraft_26_4`)

| Pin | Value |
| --- | --- |
| `fabric_minecraft_version` | `26.4` |
| `fabric_loader_version` | `0.20.1` |
| `fabric_api_version` | `0.169.2+26.4` |
| Loom (`settings.gradle`) | `1.19.7` |
| `neoforge_minecraft_version` | `26.4` |
| `neoforge_version` | `26.4.0.0-beta` |
| `neoforge_dependency_minimum` | `26.4.0.0-beta` |
| `moddevgradle_version` | `2.0.147` |
| `mods/xp_stream` `mod_version` | `1.1.13` |
| `mods/saturation_regen` `mod_version` | `1.0.8` |
| Fabric `depends.minecraft` | `>=26.4-alpha.10 <26.5-` |
| NeoForge Minecraft `versionRange` | `[26.4-,)` |
| CurseForge Fabric catalog | `minecraft-26-4` / `26-4` |
| Required Java | 25 (`.cursor/install.sh` Temurin 25; cloud JDK `25.0.5.1`) |

## Mojang 26.4.1 (from `26.4`)

- Release: **2026-12-17**. Official notes: [Minecraft: Java Edition 26.4.1](https://www.minecraft.net/en-us/article/minecraft-java-edition-26-4-1). Wiki: [Java Edition 26.4.1](https://minecraft.wiki/w/Java_Edition_26.4.1).
- Hotfix for Deep Freeze. No new blocks/items/mobs.
- Changes: graphics-device crashes; Realms worlds >5GB upload; Realms world reset; FOV after effects capped at 135.
- Fixes: MC-313856 (cave rain in updated worlds), MC-313891 (invisible entities), MC-313903 (Soul Speed suffocation overlay), MC-313913 (hostile mobs in old chunks), MC-313926 (flickering geometry), MC-314020 (gray maps for old terrain).
- Pack formats unchanged vs 26.4: resource pack **104.0**, data pack **129.0**.
- Protocol **779** (26.4 was **778**); data version **5141** (26.4 was **5136**). Clients and servers must match patch for multiplayer.
- Minimum Java: **Java SE 25** (unchanged). No `.cursor/environment.json` / `.cursor/install.sh` JDK bump.

### Mixin / gameplay impact

| Area | Finding |
| --- | --- |
| XP orb pickup (`ExperienceOrb.playerTouch`) | Not mentioned. **Smoke-test.** |
| Mending / XP award path | Not mentioned. **Smoke-test.** |
| Hunger / saturation / exhaustion | Not mentioned. **Smoke-test.** |
| Natural regeneration / `FoodData.tick` | Not mentioned. **Smoke-test.** |
| Mixin targets (`ExperienceOrb`, `FoodData`) | No listed rename or regen-threshold change. Treat as **no known impact**; confirm at compile + smoke. |

## Fabric gate — **available**

- Fabric meta game list includes `"version": "26.4.1", "stable": true` ([meta.fabricmc.net/v2/versions/game](https://meta.fabricmc.net/v2/versions/game)).
- Loader for `26.4.1`: first / stable entry **`0.20.1`** ([loader/26.4.1](https://meta.fabricmc.net/v2/versions/loader/26.4.1)).
- Fabric API: **`0.170.0+26.4.1`** (GitHub release 2026-12-18; Maven POM resolves HTTP 200). Mods do not compile against Fabric API; pin for toolchain/player alignment.
- Loom: keep **`1.19.7`** unless apply setup fails.

## NeoForge gate — **available**

- Maven `net.neoforged:neoforge` has `26.4.1.0-beta` … **`26.4.1.3-beta`** ([maven-metadata](https://maven.neoforged.net/releases/net/neoforged/neoforge/maven-metadata.xml)). Latest release in metadata: `26.4.1.3-beta`.
- POM for `26.4.1.3-beta` depends on NeoForm **`26.4.1-1`** (runtime is NeoForge, not NeoForm alone). Artifact resolves HTTP 200.
- ModDevGradle: latest **`2.0.151`** changelog: “Update generated Minecraft versions list to v26.4.1”. Prefer bump from `2.0.147` for this pin.

## CurseForge / Modrinth catalog notes

- Modrinth lists game version **`26.4.1`** (`version_type: release`, `major: true`).
- CurseForge browse/files for other mods already show **`26.4.1`** as a game version.
- Fabric publish properties today: `curseforge_fabric_game_version_type=minecraft-26-4`, `curseforge_fabric_game_version_slug=26-4`.
- NeoForge CurseForge derivation (`deriveCurseForgeMinecraftVersion`): pin `26.4.1` → type `minecraft-26-4`, slug **`26-4-1`**. Confirm both Fabric and NeoForge catalog pairs at publish preflight; changing Fabric type/slug needs Gate 1 / publish approval if preflight requires it.

## Approved pins (Gate 1 — `jedtech` 2026-12-19)

| Loader | Start pin | Runtime available | Approved pin | Declared range | Validation target |
| --- | --- | --- | --- | --- | --- |
| fabric | `26.4`, loader `0.20.1`, API `0.169.2+26.4` | Yes: meta `26.4.1` stable; API `0.170.0+26.4.1` | `26.4.1`; loader `0.20.1`; API `0.170.0+26.4.1`; Loom `1.19.7` | keep `>=26.4-alpha.10 <26.5-`; `fabricloader` `>=0.18.4` | Fabric client on `26.4.1` |
| neoforge | `26.4` / `26.4.0.0-beta` | Yes: `26.4.1.3-beta` | `26.4.1` / `26.4.1.3-beta`; **min `26.4.0.0-beta`** (Gate 1: do not raise); MDG `2.0.151` | keep `[26.4-,)`; `loaderVersion` `[1,)` | NeoForge client on `26.4.1` |

| Mod | From | To (both loaders) |
| --- | --- | --- |
| xp_stream | 1.1.13 | **1.1.14** |
| saturation_regen | 1.0.8 | **1.0.9** |

No loader deferred. Java remains 25. Gate 1 change vs assess proposal: keep `neoforge_dependency_minimum=26.4.0.0-beta` for compatibility with all NeoForge editions of 26.4.
