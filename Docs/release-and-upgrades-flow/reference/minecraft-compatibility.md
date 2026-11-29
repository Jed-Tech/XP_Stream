# Minecraft compatibility and loader reference

Keep three values distinct: the exact development pin used to build the JAR, the runtime compatibility range declared in the JAR, and the game version tags shown on publishing platforms.

| Loader | Development pin | Minecraft runtime declaration |
| --- | --- | --- |
| Fabric | `fabric_minecraft_version` and `fabric_loader_version` in root `gradle.properties` | `depends.minecraft` in `mods/<mod>/fabric/src/main/resources/fabric.mod.json` |
| NeoForge | `neoforge_minecraft_version` and `neoforge_version` in root `gradle.properties` | Minecraft dependency in `mods/<mod>/neoforge/src/main/resources/META-INF/neoforge.mods.toml` |

- **Fabric:** Choose the earliest tested build as the floor. Use Fabric's normalized version boundary. For example, Minecraft `26.4-snapshot-10` is `26.4-alpha.10`, and `>=26.4-alpha.10 <26.5-` accepts later builds of the 26.4 family. `26.4-pre-1` was accepted by that same range, and the in-game load confirmed it. Verify the actual packaged declaration and distinguish accepted version strings from tested gameplay.
- **NeoForge:** Use an open-ended Minecraft family floor, such as `versionRange = "[26.3-,)"`. Use `versionRange = "[${neoforge_dependency_minimum},)"` for the separate NeoForge runtime dependency. Set `neoforge_dependency_minimum` to the intended runtime floor independently of the exact compile pin.
- **Common:** Keep loader compatibility metadata in the loader modules.

## Upstream checks

- [Mojang snapshot and release changelogs](https://feedback.minecraft.net/hc/en-us/sections/360002267532-Snapshot-Information-and-Changelogs) for game changes.
- [Fabric Loader releases](https://github.com/FabricMC/fabric-loader/releases), [Fabric API releases](https://github.com/FabricMC/fabric-api/releases), [Loom releases](https://github.com/FabricMC/fabric-loom/releases), and [Fabric loader metadata documentation](https://docs.fabricmc.net/develop/loader/fabric-mod-json) for version normalization and tooling.
- [NeoForge Maven artifacts](https://maven.neoforged.net/releases/net/neoforged/neoforge/) for an installable runtime. Confirm the artifact targets the intended Minecraft version and check the [ModDevGradle project](https://github.com/neoforged/ModDevGradle) for tooling requirements. NeoForm artifacts provide the Minecraft development configuration and sources, so check for a separate NeoForge runtime artifact before selecting a NeoForge pin.

When the stable game version is available, resolve the matching loader pair and repeat the [validation phase](../03-validate.md). If a supported build is rejected, inspect the loader's exact version string and adjust the range only as far as the evidence supports.
