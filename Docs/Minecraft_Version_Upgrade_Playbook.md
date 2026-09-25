# Minecraft Version Upgrade Playbook

Use this playbook whenever either mod is being updated for a new Minecraft release line, snapshot, pre-release, release candidate, or hotfix. It covers discovery through release readiness. It does **not** authorize publishing.

## AI agent operating protocol

When the user asks to upgrade Minecraft using this playbook, the AI agent must work through it in order.

1. Read this playbook, [broad_minecraft_family_policy.md](broad_minecraft_family_policy.md), the current version configuration, loader metadata, and affected mod code.
2. Investigate the target line using current Minecraft, Fabric, and NeoForge sources. Cite the evidence for material conclusions.
3. Present the investigation and a proposed target matrix before making changes:

   | Loader | Available runtime | Proposed compile pin | Proposed compatibility floor/range | Validation target |
   | --- | --- | --- | --- | --- |
   | Fabric |  |  |  |  |
   | NeoForge |  |  |  |  |

4. State the proposed `0.0.1` version bump for every affected mod. If functionality must change, explain why and obtain user approval before proposing a minor-version bump.
5. Ask only the questions needed to settle pins, compatibility floors, loader scope, mod versions, or functionality changes. Do not edit version configuration, code, metadata, or changelogs until the user approves the proposal.
6. Implement the approved update. Whenever a mod version is bumped, add its provisional changelog entry in the same change and clearly mark build and client validation as pending. If one loader has no usable runtime, upgrade only the available loader and preserve the unavailable loader's pin and metadata.
7. Give the user the exact build commands from this document and wait for their terminal results. Resolve reported failures before moving on.
8. Give the user the exact client smoke-test commands from this document and wait for their result. Do not claim validation passed without confirmation.
9. After successful tests, finalize the affected changelog entries by replacing provisional language with the confirmed test results. Then summarize publish readiness and ask the user what to do next. Never publish without an explicit decision from the user.

The agent must keep compile pins, player-facing compatibility ranges, and publishing metadata distinct. It must not assume that Fabric and NeoForge release compatible builds at the same time.

## Guiding rules

- Treat Fabric and NeoForge as independent targets. One loader may advance while the other waits for a compatible runtime.
- Keep compile pins, player-facing compatibility ranges, and publishing metadata as separate decisions.
- Do not claim broad compatibility without testing representative builds in the target family.
- Ask the user to run builds and client smoke tests in their terminal. Provide the exact commands.
- Treat each mod version bump and its provisional changelog entry as one operation. A provisional entry must state that validation is pending and must not claim compatibility has been confirmed.
- After the change is validated, review publishing readiness with the user; do not publish unless they explicitly decide to do so.

## 1. Investigate the target line

Before changing pins or metadata, collect evidence from all of these sources:

1. Minecraft's official release notes, covering every snapshot or pre-release since the current pin.
2. Fabric Loader and Fabric API releases compatible with the target Minecraft version.
3. NeoForge Maven metadata and NeoForge/ModDevGradle release information.
4. The mod code, especially mixins and any Minecraft classes, methods, fields, events, or data formats it targets.

For each relevant upstream change, record whether it is:

- no impact;
- a behavior change needing a smoke test; or
- a likely compatibility break requiring a code change.

Do not infer that NeoForge has a build because Minecraft or Fabric has moved. Confirm an actual `net.neoforged:neoforge` artifact exists before selecting a NeoForge pin.

## 2. Decide target pins and compatibility floors

Choose an exact, resolvable development pin for each available loader. Normally this is the newest suitable snapshot, pre-release, RC, or GA build.

Follow [broad_minecraft_family_policy.md](broad_minecraft_family_policy.md):

- **Fabric:** select the earliest tested build as the lower bound, using Fabric's normalized SemVer form for snapshot floors. Bound the range before the next Minecraft family when appropriate. For example, a 26.3 Snapshot 1 floor is `>=26.3-alpha.1 <26.4-`.
- **NeoForge:** use the broad Minecraft family range (`[26.3-,)`, for example) and a separate broad NeoForge runtime floor. Do not reuse the exact compile pin as the runtime floor.
- **Common:** remains loader-agnostic and has no loader metadata range.

If one loader is unavailable, update only the loader that has a usable runtime. Preserve the other loader's pin and metadata until it can be independently upgraded.

## 3. Decide mod versions

For a Minecraft compatibility/version-only bump, increment every affected mod version by **`0.0.1`**:

```text
1.0.0 -> 1.0.1
1.1.5 -> 1.1.6
```

This applies even when only one loader is currently upgraded. The mod version is shared by its Fabric and NeoForge artifacts, so a later rebuild of the other loader uses the same bumped version.

Create a provisional entry in that mod's `CHANGELOG.md` at the same time as the version bump. Describe the intended target and explicitly label build and client validation as pending. Do not use wording such as “works with,” “tested against,” or “supported” until validation is complete.

If the upgrade also changes mod functionality, configuration, or user-visible behavior, stop and obtain user approval before raising the minor (`1.x`) version level.

## 4. Update version configuration and metadata

Apply the selected per-loader development pins, compatibility ranges, and loader dependencies. Keep loader-specific values separate when the loaders target different Minecraft lines; do not use a shared property that could label or configure an unavailable loader incorrectly.

Use `fabric_minecraft_version` and `neoforge_minecraft_version` for loader-specific Minecraft pins. Propagate both from root `build.gradle`; every build, artifact-name, and publishing script must read the property for its own loader.

Update all affected mod versions in `mods/<mod_id>/gradle.properties` and add the matching provisional entries to `mods/<mod_id>/CHANGELOG.md` in the same change. Publication configuration requires an entry matching the current mod version, and keeping these changes together prevents ordinary builds from failing during project configuration.

Review these files for each affected loader:

- Fabric: `mods/<mod_id>/fabric/build.gradle` and `fabric/src/main/resources/fabric.mod.json`
- NeoForge: `mods/<mod_id>/neoforge/build.gradle` and `neoforge/src/main/resources/META-INF/neoforge.mods.toml`
- Root pins: `gradle.properties` and the property propagation in `build.gradle`

Do not change publishing configuration in this step unless the user explicitly includes it in scope.

## 5. Build in the user's terminal

Ask the user to run the explicit build command for every loader being upgraded. Do not substitute an aggregate build when another loader is intentionally held back.

```powershell
# Fabric
.\gradlew.bat :mods:xp_stream:fabric:build
.\gradlew.bat :mods:saturation_regen:fabric:build

# NeoForge (run only when NeoForge is part of this upgrade)
.\gradlew.bat :mods:xp_stream:neoforge:build
.\gradlew.bat :mods:saturation_regen:neoforge:build
```

Review the result with the user. Resolve dependency, mixin, or compile failures before proceeding.

## 6. Smoke-test in the user's terminal

Give the user explicit `just` commands for every loader being upgraded:

```powershell
# Fabric
just run-client xp_stream fabric
just run-client saturation_regen fabric

# NeoForge
just run-client xp_stream neoforge
just run-client saturation_regen neoforge
```

Ask the user to confirm the mod loads and its core behavior works:

- **XP Stream:** clustered XP orbs burst-collect correctly; XP and Mending behave normally.
- **Saturation Regen:** configured saturation-based healing occurs at the intended hunger threshold and cadence.

Repeat targeted tests for any behavior risks identified during investigation.

## 7. Finalize per-mod changelogs

The provisional entry was created with the version bump. Before validation, keep it simple, factual, and explicit about its status:

```markdown
## [<new-mod-version>] - <YYYY-MM-DD>

### Changed
- Prepared <mod name> to build against Minecraft `<target line>`.

### Compatibility (validation pending)
- **Fabric:** target Minecraft `<target>`; build and client validation pending
- **NeoForge:** target Minecraft `<target>`, NeoForge `<target>`; build and client validation pending
```

Include only loaders being updated. A provisional changelog entry is not publish-ready and must not be treated as compatibility evidence.

After builds and smoke tests pass, replace the provisional language with confirmed, user-facing notes:

```markdown
## [<new-mod-version>] - <YYYY-MM-DD>

### Changed
- Updated <mod name> for Minecraft `<target line>`.

### Compatibility
- **Fabric:** Minecraft `<tested target>`
- **NeoForge:** Minecraft `<tested target>`, NeoForge `<tested target>`
```

Include only loaders actually updated and tested. If one loader is deferred, do not imply that it supports the new Minecraft line.

## 8. Review readiness to publish

When all affected builds, smoke tests, and changelogs are complete, summarize:

- target pins and declared compatibility floors;
- mod versions and changelog entries;
- build and smoke-test evidence;
- deferred loader work or known risks.

Then ask the user whether to publish, prepare release metadata, defer publication, or take another next step. Publishing requires an explicit user decision.
