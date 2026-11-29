# Publishing tools and task reference

## Plugins and API sources

Read root [`settings.gradle`](../../../settings.gradle) for the pinned versions. Review upstream release notes and author API docs when starting the [publish phase](../04-publish.md).

| Platform | Gradle plugin | Upstream sources |
| --- | --- | --- |
| Modrinth | `com.modrinth.minotaur` | [Plugin Portal](https://plugins.gradle.org/plugin/com.modrinth.minotaur), [release notes](https://github.com/modrinth/minotaur/releases), [API docs](https://docs.modrinth.com/api/) |
| CurseForge | `io.github.themrmilchmann.curseforge-publish` | [Plugin Portal](https://plugins.gradle.org/plugin/io.github.themrmilchmann.curseforge-publish), [release notes](https://github.com/TheMrMilchmann/gradle-curseforge-publish/releases), [Upload API](https://support.curseforge.com/support/solutions/articles/9000197321) |

Use environment variables for credentials. `MODRINTH_TOKEN` is a Modrinth personal access token with version-creation permission. `CURSEFORGE_TOKEN` is a CurseForge author upload token. Keep both out of the repository and logs.

## Publication wiring

- Platform project IDs live in `mods/<mod>/gradle.properties` as `modrinth_project_id` and `curseforge_project_id`.
- Uploads use the loader-built JAR and the matching version section from `mods/<mod>/CHANGELOG.md`. Modrinth gets one version with one JAR per mod and loader. CurseForge gets one file per mod and loader.
- Minotaur uses the exact Minecraft version and `server_only` for server-side functionality that also works in singleplayer.
- Fabric's CurseForge publications use the explicit `curseforge_fabric_game_version_type` and `curseforge_fabric_game_version_slug` in root `gradle.properties`. Resolve the pair from the live author catalog. Check Client and Server in the plugin's native environment metadata. The unobfuscated Fabric build supplies the regular `jar` task.
- XP Stream's NeoForge CurseForge publication uses ModDevGradle integration. Saturation Regen declares its NeoForge CurseForge publication separately. Both use the NeoForge Minecraft pin to determine their catalog mapping.

## Raw Gradle task paths

Prefer `just publish-check <mod> <loader> <platform>` and `just publish <mod> <loader> <platform>` for normal use. Use the exact task below for targeted troubleshooting or a Gradle dry run.

| Target | Gradle task |
| --- | --- |
| Fabric → Modrinth | `:mods:<mod>:publishFabric:modrinth` |
| NeoForge → Modrinth | `:mods:<mod>:publishNeoForge:modrinth` |
| Fabric → CurseForge | `:mods:<mod>:publishFabric:publishFabricPublicationToCurseForge` |
| XP Stream NeoForge → CurseForge | `:mods:xp_stream:neoforge:publishNeoForgePublicationToCurseForge` |
| Saturation Regen NeoForge → CurseForge | `:mods:saturation_regen:publishNeoForge:publishNeoforgePublicationToCurseForge` |
