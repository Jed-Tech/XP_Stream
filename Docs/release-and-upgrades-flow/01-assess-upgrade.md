# Assess a Minecraft upgrade

Checklist: [checklists/01-assess.md](checklists/01-assess.md)

This guide is for Minecraft upgrades only. A hotfix skips it when only `mod_version` and its matching `CHANGELOG.md` entry change, and the Minecraft target and loader pins are unchanged. A release that bumps `mod_version` and also changes any pin is an upgrade, and starts here.

## Inputs

- Requested Minecraft target and affected mods. The workspace contains `xp_stream` and `saturation_regen`.
- Current pins in root `gradle.properties` and `settings.gradle`, mod versions in `mods/<mod>/gradle.properties`, and the affected loader descriptors and mixins.
- [Minecraft compatibility and loader reference](reference/minecraft-compatibility.md).

## Actions

1. Review Mojang's release notes from the current pin through the requested target. Check Fabric and NeoForge independently for a resolvable runtime and compatible development tools. For NeoForge, verify an actual `net.neoforged:neoforge` artifact for the Minecraft target.
2. Identify upstream changes that affect the mods. Mark each as no impact, behavior to smoke-test, or a likely code change. Check XP orb pickup, Mending, hunger, saturation, exhaustion, natural regeneration, and the vanilla code targeted by the mixins.
3. Select the exact development pin and a separate player-facing version range for each loader. If one loader has no usable runtime, defer that loader and preserve its current pins and metadata.
4. Identify the affected mods and their next versions. A compatibility-only update gets a patch bump. Fabric and NeoForge share each mod's version.

## Stop conditions

If a lookup fails or sources disagree, diagnose the issue, make one safe correction within scope, and repeat the check once. If the target is still unverified, report that loader as deferred. Continue assessing any unaffected loader.

## Update the plan

In `plan.md`, record one row per loader with the current pin, available runtime, proposed Minecraft and loader pins, declared compatibility range, and validation target. Include each affected mod's proposed version, upstream sources, and any risks that need gameplay checks. Use these decisions in [Apply upgrade](02-apply-upgrade.md).
