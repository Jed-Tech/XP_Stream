# Checklist: 1. Assess (upgrade only)

Full guide: [Assess a Minecraft upgrade](../01-assess-upgrade.md)

Skip this phase for a hotfix. A hotfix only bumps `mod_version` and its `CHANGELOG.md` entry, and both Minecraft and loader pins are unchanged. Use `Path: hotfix` in the handoff.

Gates:
- [ ] Mojang notes reviewed from the current pin to the target
- [ ] Each loader checked independently for a real runtime (Fabric and NeoForge)
- [ ] Each affected mod marked: no impact, smoke-test, or code change
- [ ] Unusable loader deferred, its pins and metadata untouched

Commands: none required. Read-only research.

Handoff fields (`reference/handoff-template.md`):
- Versions and pins table, one row per loader
- Declared range and validation target per loader
- Per-mod proposed version and risks
- Unverified or deferred loaders

Next: [2. Apply](02-apply.md)
