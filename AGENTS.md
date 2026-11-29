<!-- spar-kit:start -->
- Be aware of tools in `.spar-kit/.local/tools.yaml` and commands in `justfile`/repo scripts. Use repo-defined tools and commands as the default approach.

SPAR workflow:
- SPAR work is tracked in `specs/` (`active/` and `completed/`).
- SPAR is the source of truth for planning, execution, and documentation.
- For completed specs, suggest running `spar-retain` as part of closeout before proposing the release commit and push.

Failure handling:
- If an approach fails and an ideal solution is unclear, do not switch to a less ideal approach. Stop, explain the issue, offer options and ask before proceeding.
<!-- spar-kit:end -->

## Project Scope
- Multi-mod Minecraft workspace
- Mods: `xp_stream`, `saturation_regen`
- Loaders: `fabric`, `neoforge`
- Release and upgrade tasks: use the guide for your assigned phase in [Docs/release-and-upgrades-flow](Docs/release-and-upgrades-flow/README.md).

## Constraints
- Do not publish unless explicitly requested
- Do not change publishing config unless it is your approved task.
- Get the user's explicit approval before changing the project guides, instructions, or workflows. If workflow changes are suggested, propose them to the user.
- Use the repo-configured Java toolchain
