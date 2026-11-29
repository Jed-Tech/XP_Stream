# Phase handoff template

Copy this file to `specs/active/<release>/handoff-<phase>.md`, where `<release>` is the release folder name and `<phase>` is `assess`, `apply`, `validate`, `publish`, or `closeout`. Handoffs live only in that folder. They move to `specs/completed/` with the spec on retain.

```markdown
# Handoff: <phase> - <release>

## Release
- Release folder: specs/active/<release>/
- Scope: <mods and loaders in scope>
- Path: <full upgrade | hotfix>

## Inputs read
- <previous handoff path, or "none" for assess>
- <checklist and guide sections used>

## Versions and pins
| Loader | Minecraft pin | Loader or runtime pin | Declared range | Mod | mod_version |
| --- | --- | --- | --- | --- | --- |
| fabric | <pin> | <pin> | <range> | <mod> | <version> |
| neoforge | <pin> | <pin> | <range> | <mod> | <version> |

Minecraft target for the tag: <single target, or both joined with +>

## Results
- <checks run, with pass or fail>
- <smoke-test results as reported by Jeff, one line per client>
- <metadata-only checks, labeled as not run in game>

## Unverified or deferred
- <variant or check, with the reason>

## Next phase
- <next phase guide and checklist>

## Approval
Approved by <name>: <mod> <version> <loader> <platform> <game tag> <channel>
```

Notes:

- The `Approval` line is required before any publish command runs, and only the publish handoff uses it.
- For a hotfix, the `Inputs read` section names the previous release's handoff, and `Path` is `hotfix`.
- `Unverified or deferred` must list every variant that was not run in game, even if its metadata passed.
