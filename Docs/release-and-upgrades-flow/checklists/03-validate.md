# Checklist: 3. Validate (local)

Full guide: [Validate builds and gameplay](../03-validate.md)

Gates:
- [ ] Build each variant in scope (`:mods:<mod>:<loader>:build`)
- [ ] JAR filename, version, descriptor, and range checked against the matrix
- [ ] Clients launched one at a time. Next launch waits for Jeff's recorded result
- [ ] Smoke test per mod recorded (below)
- [ ] Metadata-only versions labeled as not run in game

Commands:
- `just build <mod>` or `just build-all`
- `just run-client <mod> <loader>` (Jeff runs or watches; agent launches one at a time)

Smoke tests:
- XP Stream (routine): burst pickup, XP totals, Mending. Measured results: [`Docs/XPCollectionTest.md`](../../XPCollectionTest.md).
- Saturation Regen (routine): eat when hungry and confirm healing still occurs. Record each check separately.

Handoff fields (`reference/handoff-template.md`):
- Exact JAR paths, mod versions, tested Minecraft and loader
- Build and smoke-test results, one line per client
- Unverified or deferred variants

Next: [4. Publish](04-publish.md)
