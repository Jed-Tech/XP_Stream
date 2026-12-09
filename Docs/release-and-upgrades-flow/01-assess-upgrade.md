# Assess a Minecraft upgrade

## Checklist

- [ ] Review upstream changes and check runtime availability for each loader.
- [ ] Identify compatibility risks and select pins, declared ranges, and mod versions.
- [ ] Check the project's required Java version. If it changes, plan to bump the JDK in `.cursor/environment.json` and its install script in the same PR.
- [ ] Record the proposed targets and any deferred loaders in `plan.md`.

## Assessment

Use the requested target, current pins in `gradle.properties` and `settings.gradle`, and affected mod properties, descriptors, and mixins. See the [compatibility and loader reference](reference/minecraft-compatibility.md) for upstream sources and version formats.

1. Review Mojang's release notes from the current pin through the requested target. Check Fabric and NeoForge independently for a resolvable runtime and compatible development tools. For NeoForge, verify an actual `net.neoforged:neoforge` artifact for the Minecraft target.
2. Identify upstream changes that affect the mods. Mark each as no impact, behavior to smoke-test, or a likely code change. Check XP orb pickup, Mending, hunger, saturation, exhaustion, natural regeneration, and the vanilla code targeted by the mixins.
3. Select the exact development pin and a separate player-facing version range for each loader. If one loader has no usable runtime, defer that loader and preserve its current pins and metadata.
4. Identify the affected mods and their next versions. A compatibility-only update gets a patch bump. Fabric and NeoForge share each mod's version.
5. Check the project's required Java version against the Cursor cloud environment. The environment is repo-managed in `.cursor/environment.json`. If the requirement changes, bump the JDK that file and `.cursor/install.sh` install, in the same PR as the toolchain change, so snapshot builds keep matching.

## Update the plan

In `plan.md`, record one row per loader with the current pin, available runtime, proposed Minecraft and loader pins, declared compatibility range, and validation target. Include each affected mod's proposed version, upstream sources, and any risks that need gameplay checks. Use these decisions in [Apply upgrade](02-apply-upgrade.md).
